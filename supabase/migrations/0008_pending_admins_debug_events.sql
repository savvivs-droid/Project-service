-- =============================================================================
-- Миграция: новые администраторы по списку email + журнал отладки.
--
-- Применяется автоматически (GitHub Actions, workflow "DB apply") при
-- пуше нового файла в supabase/migrations/. Вручную: SQL Editor -> Run.
-- Повторный запуск безопасен.
-- =============================================================================

-- 1. Администраторы по приглашению. Чтобы сделать кого-то администратором:
--    добавить его email сюда, затем создать пользователя в Supabase
--    Dashboard -> Authentication -> Users -> Add user (email + пароль,
--    Auto Confirm). Профиль администратора создастся автоматически, а
--    строка отсюда удалится. Политик нет: таблица недоступна из
--    приложения, только из SQL и из триггера ниже.
create table if not exists public.pending_admins (
  email text primary key,
  full_name text,
  created_at timestamptz not null default now()
);
alter table public.pending_admins enable row level security;

insert into public.pending_admins (email, full_name)
values ('info@fixmygastro.cz', 'FixMyGastro')
on conflict (email) do nothing;

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_establishment_id uuid;
  v_establishment_name text;
  v_ico text;
  v_admin public.pending_admins%rowtype;
begin
  -- Приглашённый администратор (см. pending_admins).
  select * into v_admin
  from public.pending_admins
  where lower(email) = lower(new.email);

  if found then
    insert into public.profiles (id, full_name, phone, role)
    values (
      new.id,
      coalesce(v_admin.full_name, new.raw_user_meta_data ->> 'full_name', split_part(new.email, '@', 1)),
      new.raw_user_meta_data ->> 'phone',
      'admin'
    );
    delete from public.pending_admins where lower(email) = lower(new.email);
    return new;
  end if;

  v_establishment_name := new.raw_user_meta_data ->> 'new_establishment_name';

  if v_establishment_name is null then
    raise exception 'Отсутствуют данные заведения для регистрации клиента';
  end if;

  v_ico := nullif(new.raw_user_meta_data ->> 'new_establishment_ico', '');

  if v_ico is not null
     and exists (select 1 from public.establishments where ico = v_ico)
  then
    raise exception 'Заведение с таким IČO уже зарегистрировано в системе';
  end if;

  insert into public.establishments (name, address, contact_phone, ico)
  values (
    v_establishment_name,
    new.raw_user_meta_data ->> 'new_establishment_address',
    new.raw_user_meta_data ->> 'new_establishment_contact_phone',
    v_ico
  )
  returning id into v_establishment_id;

  insert into public.profiles (id, full_name, phone, role, establishment_id)
  values (
    new.id,
    new.raw_user_meta_data ->> 'full_name',
    new.raw_user_meta_data ->> 'phone',
    'client',
    v_establishment_id
  );

  insert into public.establishment_members (profile_id, establishment_id)
  values (new.id, v_establishment_id);

  return new;
end;
$$;

-- 2. Журнал отладки: приложение пишет сюда шаги, которые иначе не
--    увидеть (например, что происходит при нажатии на push на iPhone).
--    Записывать может только сам пользователь про себя; читать из
--    приложения нельзя (только SQL / Management API).
create table if not exists public.debug_events (
  id bigserial primary key,
  created_at timestamptz not null default now(),
  profile_id uuid default auth.uid() references public.profiles (id) on delete cascade,
  event text not null,
  details text
);
alter table public.debug_events enable row level security;

drop policy if exists "Пользователь пишет свои события" on public.debug_events;
create policy "Пользователь пишет свои события"
  on public.debug_events for insert
  to authenticated
  with check (profile_id = auth.uid());

grant insert on public.debug_events to authenticated;
grant usage, select on sequence public.debug_events_id_seq to authenticated;
