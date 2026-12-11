-- Run this once in the Supabase SQL Editor for your project.
create table if not exists public.all3d_state (
  user_id uuid primary key references auth.users (id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.all3d_state enable row level security;

grant select, insert, update on public.all3d_state to authenticated;

drop policy if exists "Users can read own ALL3D state" on public.all3d_state;
create policy "Users can read own ALL3D state"
  on public.all3d_state for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can insert own ALL3D state" on public.all3d_state;
create policy "Users can insert own ALL3D state"
  on public.all3d_state for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can update own ALL3D state" on public.all3d_state;
create policy "Users can update own ALL3D state"
  on public.all3d_state for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'all3d_state'
  ) then
    execute 'alter publication supabase_realtime add table public.all3d_state';
  end if;
end
$$;
