-- Member Template database (Supabase free tier)
-- Run in Supabase SQL Editor once per project.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  name text,
  email text,
  status text not null default 'pending' check (status in ('pending','approved','removed')),
  created_at timestamptz default now()
);

create table if not exists public.answers (
  id bigint generated always as identity primary key,
  user_id uuid references auth.users(id) on delete cascade,
  email text,
  q1 text, q2 text, q3 text,
  choices text,
  created_at timestamptz default now()
);

alter table public.profiles enable row level security;
alter table public.answers enable row level security;

-- Users can read/insert their own profile; host manages status in Table Editor (service role)
create policy "own profile read" on public.profiles for select using (auth.uid() = id);
create policy "own profile insert" on public.profiles for insert with check (auth.uid() = id);

-- Approved members can save answers; users read their own answers
create policy "approved insert answers" on public.answers for insert
  with check (auth.uid() = user_id and exists (
    select 1 from public.profiles p where p.id = auth.uid() and p.status = 'approved'));
create policy "own answers read" on public.answers for select using (auth.uid() = user_id);

-- Auto-create pending profile on sign up
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer as $$
begin
  insert into public.profiles (id, name, email, status)
  values (new.id, new.raw_user_meta_data->>'name', new.email, 'pending')
  on conflict (id) do nothing;
  return new;
end $$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();
