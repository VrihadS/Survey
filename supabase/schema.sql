-- Run once in Supabase: SQL Editor > New query > Run.
create table if not exists public.responses (
  id            uuid primary key default gen_random_uuid(),
  rid           text unique not null,
  status        text not null,
  submitted_at  timestamptz,
  duration_sec  integer,
  answers       jsonb not null default '{}'::jsonb,
  created_at    timestamptz not null default now()
);

alter table public.responses enable row level security;

-- Anyone (the public survey) may insert, with basic sanity limits.
drop policy if exists "public can submit" on public.responses;
create policy "public can submit" on public.responses
  for insert to anon, authenticated
  with check (
    status in ('complete','screenout_age')
    and length(rid) <= 64
    and pg_column_size(answers) < 50000
  );

-- Only the admin account can read. CHANGE THE EMAIL if needed.
drop policy if exists "admin can read" on public.responses;
create policy "admin can read" on public.responses
  for select to authenticated
  using ((auth.jwt() ->> 'email') = 'vrihadanand.iitkgp@gmail.com');

-- Visitors get insert only; no select/update/delete.
revoke all on public.responses from anon, authenticated;
grant insert on public.responses to anon, authenticated;
grant select on public.responses to authenticated;
