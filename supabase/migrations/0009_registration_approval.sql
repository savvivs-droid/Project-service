-- =============================================================================
-- Миграция: регистрация клиента с подтверждением администратором.
--
-- Новый клиент после регистрации видит экран "Регистрация ждёт
-- подтверждения" и попадает в личный кабинет только после того, как
-- администратор нажмёт "Подтвердить" (вкладка "Клиенты").
-- Применяется автоматически (workflow "DB apply"). Повторный запуск безопасен.
-- =============================================================================

-- 1. Статус подтверждения. Уже существующие пользователи — approved
--    (заполняется значением по умолчанию при добавлении колонки), новые
--    клиенты — pending (см. handle_new_user).
alter table public.profiles
  add column if not exists approval_status text not null default 'approved'
    check (approval_status in ('pending', 'approved', 'rejected'));
alter table public.profiles alter column approval_status set default 'pending';

-- 2. Новый клиент — pending, приглашённый администратор — approved.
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
    insert into public.profiles (id, full_name, phone, role, approval_status)
    values (
      new.id,
      coalesce(v_admin.full_name, new.raw_user_meta_data ->> 'full_name', split_part(new.email, '@', 1)),
      new.raw_user_meta_data ->> 'phone',
      'admin',
      'approved'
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

  -- Новый клиент ждёт подтверждения администратора (approval_status).
  insert into public.profiles (id, full_name, phone, role, establishment_id, approval_status)
  values (
    new.id,
    new.raw_user_meta_data ->> 'full_name',
    new.raw_user_meta_data ->> 'phone',
    'client',
    v_establishment_id,
    'pending'
  );

  insert into public.establishment_members (profile_id, establishment_id)
  values (new.id, v_establishment_id);

  return new;
end;
$$;

-- 3. Пользователь не может сам себе поменять роль, заведение или статус
--    подтверждения (только администратор; SQL/сервисные вызовы — тоже).
create or replace function public.protect_profile_privileges()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if (new.role is distinct from old.role
      or new.establishment_id is distinct from old.establishment_id
      or new.approval_status is distinct from old.approval_status)
     and auth.uid() is not null
     and not public.is_staff() then
    raise exception 'Изменение роли, заведения или статуса недоступно';
  end if;
  return new;
end;
$$;

-- 4. Подтверждён ли текущий пользователь.
create or replace function public.is_approved()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select coalesce(
    (select approval_status = 'approved' from public.profiles where id = auth.uid()),
    false
  );
$$;

-- 5. Неподтверждённый клиент ничего не может создавать — даже если обойдёт
--    экран ожидания. Restrictive-политики добавляются к существующим
--    (условие "И"), сами существующие политики не меняются.
drop policy if exists "Только подтверждённые создают заявки" on public.service_requests;
create policy "Только подтверждённые создают заявки"
  on public.service_requests as restrictive for insert to authenticated
  with check (public.is_approved());

drop policy if exists "Только подтверждённые пишут в чат" on public.request_messages;
create policy "Только подтверждённые пишут в чат"
  on public.request_messages as restrictive for insert to authenticated
  with check (public.is_approved());

drop policy if exists "Только подтверждённые добавляют оборудование" on public.equipment;
create policy "Только подтверждённые добавляют оборудование"
  on public.equipment as restrictive for insert to authenticated
  with check (public.is_approved());

drop policy if exists "Только подтверждённые добавляют заведения" on public.establishments;
create policy "Только подтверждённые добавляют заведения"
  on public.establishments as restrictive for insert to authenticated
  with check (public.is_approved());

-- 6. Для администратора: список регистраций, ждущих подтверждения
--    (с email из auth.users, который иначе приложению недоступен).
create or replace function public.pending_registrations()
returns table (
  id uuid,
  full_name text,
  phone text,
  email text,
  created_at timestamptz,
  establishment_name text,
  establishment_address text,
  establishment_ico text,
  establishment_phone text
)
language sql
stable
security definer
set search_path = public
as $$
  select p.id, p.full_name, p.phone, u.email::text, p.created_at,
         e.name, e.address, e.ico, e.contact_phone
  from public.profiles p
  join auth.users u on u.id = p.id
  left join public.establishments e on e.id = p.establishment_id
  where p.role = 'client'
    and p.approval_status = 'pending'
    and public.is_staff()
  order by p.created_at;
$$;

-- 7. Подтвердить / отклонить регистрацию (только администратор).
create or replace function public.set_registration_status(p_profile_id uuid, p_status text)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if not public.is_staff() then
    raise exception 'Только администратор';
  end if;
  if p_status not in ('approved', 'rejected') then
    raise exception 'Неверный статус';
  end if;
  update public.profiles set approval_status = p_status where id = p_profile_id;
end;
$$;

grant execute on function public.pending_registrations() to authenticated;
grant execute on function public.set_registration_status(uuid, text) to authenticated;
grant execute on function public.is_approved() to authenticated;
