-- Статусы подтверждения по ролям.
select role::text as role, approval_status as status, count(*)::text as n
from public.profiles group by 1, 2 order by 1, 2;
