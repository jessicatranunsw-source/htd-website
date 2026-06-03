-- ============================================
-- HTD WEBSITE — SUPABASE SETUP
-- Run this entire script in Supabase SQL Editor
-- ============================================

-- 1. PROJECTS TABLE
create table if not exists projects (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  location text,
  year integer,
  service_used text,
  description text,
  image_url text,
  published boolean default true,
  sort_order bigint default extract(epoch from now()),
  created_at timestamptz default now()
);

-- 2. SERVICES TABLE
create table if not exists services (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  description text,
  sort_order integer default 99,
  created_at timestamptz default now()
);

-- 3. CLIENTS TABLE
create table if not exists clients (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  industry text,
  logo_url text,
  sort_order integer default 99,
  created_at timestamptz default now()
);

-- 4. CERTIFICATIONS TABLE
create table if not exists certifications (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  issuer text,
  year integer,
  pdf_url text,
  sort_order bigint default extract(epoch from now()),
  created_at timestamptz default now()
);

-- ============================================
-- ROW LEVEL SECURITY (allow public read)
-- ============================================
alter table projects enable row level security;
alter table services enable row level security;
alter table clients enable row level security;
alter table certifications enable row level security;

-- Public can READ all published content
create policy "Public can read projects" on projects for select using (published = true);
create policy "Public can read services" on services for select using (true);
create policy "Public can read clients" on clients for select using (true);
create policy "Public can read certs" on certifications for select using (true);

-- Anon key can INSERT/UPDATE/DELETE (admin panel uses anon key + password in JS)
create policy "Anon can insert projects" on projects for insert with check (true);
create policy "Anon can update projects" on projects for update using (true);
create policy "Anon can delete projects" on projects for delete using (true);

create policy "Anon can insert services" on services for insert with check (true);
create policy "Anon can update services" on services for update using (true);
create policy "Anon can delete services" on services for delete using (true);

create policy "Anon can insert clients" on clients for insert with check (true);
create policy "Anon can update clients" on clients for update using (true);
create policy "Anon can delete clients" on clients for delete using (true);

create policy "Anon can insert certs" on certifications for insert with check (true);
create policy "Anon can update certs" on certifications for update using (true);
create policy "Anon can delete certs" on certifications for delete using (true);

-- ============================================
-- SEED DATA — Default services (HTD's 8 services)
-- ============================================
insert into services (name, sort_order) values
  ('Hệ Thống Nền Chống Axit', 1),
  ('Hệ Thống Ống Thải Rác & Đồ Dơ', 2),
  ('Tấm Ốp Kim Loại Panel', 3),
  ('Khe Co Giãn', 4),
  ('Lam Nhôm Thông Gió Ngăn Mưa Bão', 5),
  ('Thảm Âm Sàn Lối Ra Vào', 6),
  ('Hệ Thống Mương & Phễu Thoát Nước', 7),
  ('Hệ Thống Thoát Nước Mái Siphonic', 8)
on conflict do nothing;

-- ============================================
-- STORAGE BUCKET SETUP
-- Run separately in Supabase Dashboard >
-- Storage > New Bucket > name: "htd-media"
-- Set to PUBLIC
-- ============================================
