-- Run in Supabase Dashboard -> SQL Editor.
create table if not exists public.collection_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  display_name text not null default '',
  updated_at timestamptz not null default now()
);
alter table public.collection_progress enable row level security;
drop policy if exists "Players can read their own collection" on public.collection_progress;
create policy "Players can read their own collection" on public.collection_progress
 for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Players can create their own collection" on public.collection_progress;
create policy "Players can create their own collection" on public.collection_progress
 for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Players can update their own collection" on public.collection_progress;
create policy "Players can update their own collection" on public.collection_progress
 for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create or replace function public.set_collection_progress_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end;
$$;
drop trigger if exists collection_progress_updated_at on public.collection_progress;
create trigger collection_progress_updated_at before update on public.collection_progress
for each row execute procedure public.set_collection_progress_updated_at();
