-- Текущее определение handle_new_user и есть ли уже пользователь info@.
select 'def' as k, pg_get_functiondef('public.handle_new_user'::regproc) as v
union all
select 'user', coalesce((select u.id::text || ' / profile: ' || coalesce(p.role::text, 'none')
  from auth.users u left join public.profiles p on p.id = u.id
  where lower(u.email) = 'info@fixmygastro.cz'), 'not found');
