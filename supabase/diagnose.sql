-- Журнал отладки нажатий на уведомления (последние события).
select to_char(d.created_at at time zone 'Europe/Prague', 'HH24:MI:SS') as t,
  coalesce(p.role::text, '?') as who, d.event, coalesce(d.details, '') as details
from public.debug_events d left join public.profiles p on p.id = d.profile_id
where d.created_at > now() - interval '20 minutes'
order by d.id desc
limit 25;
-- run 1796418451
-- run 1796419165
