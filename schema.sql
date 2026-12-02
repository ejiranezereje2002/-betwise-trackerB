-- Run once in Supabase: SQL Editor > New query > paste > Run
create table if not exists betwise_state (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  bets jsonb not null default '[]',
  unit double precision not null default 100,
  updated_at timestamptz default now());
alter table betwise_state enable row level security;
drop policy if exists "own state" on betwise_state;
create policy "own state" on betwise_state for all using (user_id = auth.uid()) with check (user_id = auth.uid());
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.betwise_state to authenticated;
