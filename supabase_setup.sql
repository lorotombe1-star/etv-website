-- e TV Supabase setup. Run in Supabase > SQL Editor.
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 is_admin boolean not null default false,
 created_at timestamptz not null default now()
);
create table if not exists public.channels (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 category text not null default 'General',
 stream_url text not null,
 logo_url text,
 is_active boolean not null default true,
 created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.channels enable row level security;
drop policy if exists "Read own profile" on public.profiles;
create policy "Read own profile" on public.profiles for select to authenticated using (id=auth.uid());
drop policy if exists "Public read active channels" on public.channels;
create policy "Public read active channels" on public.channels for select to anon,authenticated using (is_active=true);
drop policy if exists "Admin insert channels" on public.channels;
create policy "Admin insert channels" on public.channels for insert to authenticated with check (exists(select 1 from public.profiles where id=auth.uid() and is_admin=true));
drop policy if exists "Admin update channels" on public.channels;
create policy "Admin update channels" on public.channels for update to authenticated using (exists(select 1 from public.profiles where id=auth.uid() and is_admin=true)) with check (exists(select 1 from public.profiles where id=auth.uid() and is_admin=true));
drop policy if exists "Admin delete channels" on public.channels;
create policy "Admin delete channels" on public.channels for delete to authenticated using (exists(select 1 from public.profiles where id=auth.uid() and is_admin=true));
-- Create an admin user in Authentication > Users, copy its UUID, then run:
-- insert into public.profiles(id,is_admin) values('YOUR_AUTH_USER_UUID',true)
-- on conflict(id) do update set is_admin=true;
