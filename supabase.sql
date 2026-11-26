-- CODEXIA MVP: exécute ce script dans Supabase > SQL Editor.
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  title text not null check (char_length(title) between 1 and 80),
  description text not null default '',
  visibility text not null default 'private' check (visibility in ('private','public')),
  files jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.projects enable row level security;

drop policy if exists "Public projects are readable" on public.projects;
create policy "Public projects are readable"
on public.projects for select
using (visibility = 'public' or auth.uid() = owner_id);

drop policy if exists "Users create own projects" on public.projects;
create policy "Users create own projects"
on public.projects for insert
with check (auth.uid() = owner_id);

drop policy if exists "Users update own projects" on public.projects;
create policy "Users update own projects"
on public.projects for update
using (auth.uid() = owner_id)
with check (auth.uid() = owner_id);

drop policy if exists "Users delete own projects" on public.projects;
create policy "Users delete own projects"
on public.projects for delete
using (auth.uid() = owner_id);

create index if not exists projects_owner_created_idx
on public.projects(owner_id, created_at desc);

create index if not exists projects_public_created_idx
on public.projects(visibility, created_at desc);
