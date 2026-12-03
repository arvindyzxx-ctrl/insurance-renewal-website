-- Run this in Supabase SQL Editor.
create table if not exists public.policies (
  id uuid primary key default gen_random_uuid(),
  created_by uuid not null references auth.users(id) on delete cascade,
  customer_name text,
  mobile_number text,
  vehicle_number text,
  vehicle_type text,
  policy_number text,
  insurance_company text,
  policy_start_date date,
  expiry_date date,
  premium numeric(12,2),
  remarks text,
  created_at timestamptz not null default now()
);
alter table public.policies enable row level security;
drop policy if exists "Users can read own policies" on public.policies;
create policy "Users can read own policies" on public.policies for select using (auth.uid() = created_by);
drop policy if exists "Users can insert own policies" on public.policies;
create policy "Users can insert own policies" on public.policies for insert with check (auth.uid() = created_by);
drop policy if exists "Users can update own policies" on public.policies;
create policy "Users can update own policies" on public.policies for update using (auth.uid() = created_by) with check (auth.uid() = created_by);
drop policy if exists "Users can delete own policies" on public.policies;
create policy "Users can delete own policies" on public.policies for delete using (auth.uid() = created_by);
create index if not exists policies_created_by_expiry_idx on public.policies(created_by, expiry_date);
