create table public.daily_usage (day date primary key, count int not null default 0);
alter table public.daily_usage enable row level security;
create function public.use_check(max_checks int) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  insert into daily_usage values (current_date, 0) on conflict do nothing;
  update daily_usage set count = count + 1 where day = current_date and count < max_checks;
  return found;
end $$;
revoke execute on function public.use_check(int) from public, anon, authenticated;
grant execute on function public.use_check(int) to service_role;
