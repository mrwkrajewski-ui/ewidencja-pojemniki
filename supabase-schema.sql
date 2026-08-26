-- Ewidencja opakowań E2 / H1 — wspólna baza dla zalogowanych użytkowników
create extension if not exists pgcrypto;

create table if not exists public.companies (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  initial_date date,
  initial_e2 integer not null default 0,
  initial_h1 integer not null default 0,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.deliveries (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  delivery_date date not null,
  document_no text not null,
  e2_in integer not null default 0 check (e2_in >= 0),
  e2_out integer not null default 0 check (e2_out >= 0),
  h1_in integer not null default 0 check (h1_in >= 0),
  h1_out integer not null default 0 check (h1_out >= 0),
  notes text,
  created_at timestamptz not null default now()
);
create index if not exists deliveries_company_date_idx on public.deliveries(company_id, delivery_date);
create index if not exists deliveries_document_idx on public.deliveries(document_no);

create table if not exists public.warehouse_stock (
  id integer primary key check (id = 1),
  e2 integer not null default 0 check (e2 >= 0),
  h1 integer not null default 0 check (h1 >= 0),
  stock_date date not null default current_date,
  updated_at timestamptz not null default now()
);
insert into public.warehouse_stock(id,e2,h1,stock_date) values(1,0,0,current_date) on conflict(id) do nothing;

alter table public.companies enable row level security;
alter table public.deliveries enable row level security;
alter table public.warehouse_stock enable row level security;

revoke all on table public.companies, public.deliveries, public.warehouse_stock from anon;
grant select, insert, update, delete on table public.companies, public.deliveries, public.warehouse_stock to authenticated;

-- Wspólna baza: każdy zalogowany użytkownik aplikacji ma dostęp do tych samych danych.
drop policy if exists "companies_select_authenticated" on public.companies;
drop policy if exists "companies_insert_authenticated" on public.companies;
drop policy if exists "companies_update_authenticated" on public.companies;
drop policy if exists "companies_delete_authenticated" on public.companies;
create policy "companies_select_authenticated" on public.companies for select to authenticated using (true);
create policy "companies_insert_authenticated" on public.companies for insert to authenticated with check (true);
create policy "companies_update_authenticated" on public.companies for update to authenticated using (true) with check (true);
create policy "companies_delete_authenticated" on public.companies for delete to authenticated using (true);

drop policy if exists "deliveries_select_authenticated" on public.deliveries;
drop policy if exists "deliveries_insert_authenticated" on public.deliveries;
drop policy if exists "deliveries_update_authenticated" on public.deliveries;
drop policy if exists "deliveries_delete_authenticated" on public.deliveries;
create policy "deliveries_select_authenticated" on public.deliveries for select to authenticated using (true);
create policy "deliveries_insert_authenticated" on public.deliveries for insert to authenticated with check (true);
create policy "deliveries_update_authenticated" on public.deliveries for update to authenticated using (true) with check (true);
create policy "deliveries_delete_authenticated" on public.deliveries for delete to authenticated using (true);

drop policy if exists "stock_select_authenticated" on public.warehouse_stock;
drop policy if exists "stock_insert_authenticated" on public.warehouse_stock;
drop policy if exists "stock_update_authenticated" on public.warehouse_stock;
drop policy if exists "stock_delete_authenticated" on public.warehouse_stock;
create policy "stock_select_authenticated" on public.warehouse_stock for select to authenticated using (true);
create policy "stock_insert_authenticated" on public.warehouse_stock for insert to authenticated with check (id=1);
create policy "stock_update_authenticated" on public.warehouse_stock for update to authenticated using (id=1) with check (id=1);
create policy "stock_delete_authenticated" on public.warehouse_stock for delete to authenticated using (false);
