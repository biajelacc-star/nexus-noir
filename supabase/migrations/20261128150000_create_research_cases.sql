create extension if not exists pgcrypto;

create table if not exists public.research_cases (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  profile_handle text not null,
  profile_url text,
  research_goal text not null,
  source_type text not null default 'manual_observation'
    check (source_type in ('manual_observation', 'shared_public_content', 'official_api', 'authorized_export')),
  input_payload jsonb not null default '{}'::jsonb,
  analysis jsonb not null,
  model text not null,
  created_at timestamptz not null default now(),
  constraint research_cases_handle_format
    check (profile_handle ~ '^@[a-zA-Z0-9._]{1,30}$'),
  constraint research_cases_goal_length
    check (char_length(research_goal) between 10 and 500),
  constraint research_cases_profile_url
    check (
      profile_url is null
      or (
        profile_url ~ '^https://([a-zA-Z0-9-]+\.)*instagram\.com/'
      )
    )
);

create index if not exists research_cases_user_created_idx
  on public.research_cases (user_id, created_at desc);

alter table public.research_cases enable row level security;

drop policy if exists "Users can read their own research cases" on public.research_cases;
create policy "Users can read their own research cases"
  on public.research_cases for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can create their own research cases" on public.research_cases;
create policy "Users can create their own research cases"
  on public.research_cases for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update their own research cases" on public.research_cases;
create policy "Users can update their own research cases"
  on public.research_cases for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can delete their own research cases" on public.research_cases;
create policy "Users can delete their own research cases"
  on public.research_cases for delete
  to authenticated
  using ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.research_cases to authenticated;

comment on table public.research_cases is
  'User-owned profile research cases. Stores only submitted observations and evidence; it is not an Instagram scraper.';


create table if not exists public.research_rate_limits (
  user_id uuid primary key references auth.users(id) on delete cascade,
  window_started_at timestamptz not null default now(),
  request_count integer not null default 0 check (request_count >= 0)
);

alter table public.research_rate_limits enable row level security;
revoke all on public.research_rate_limits from anon, authenticated;

create or replace function public.consume_research_rate_limit()
returns integer
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_user_id uuid := auth.uid();
  v_request_count integer;
begin
  if v_user_id is null then
    raise exception 'not_authenticated';
  end if;

  insert into public.research_rate_limits (user_id, window_started_at, request_count)
  values (v_user_id, now(), 1)
  on conflict (user_id) do update
    set request_count = case
      when public.research_rate_limits.window_started_at <= now() - interval '1 hour' then 1
      else public.research_rate_limits.request_count + 1
    end,
    window_started_at = case
      when public.research_rate_limits.window_started_at <= now() - interval '1 hour' then now()
      else public.research_rate_limits.window_started_at
    end
  returning request_count into v_request_count;

  return v_request_count;
end;
$function$;

revoke all on function public.consume_research_rate_limit() from public, anon;
grant execute on function public.consume_research_rate_limit() to authenticated;
