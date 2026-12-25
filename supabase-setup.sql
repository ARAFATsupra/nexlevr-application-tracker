-- Replace admin@example.com with your admin email (in both places)
create table applications (
  id uuid primary key default gen_random_uuid(),
  name text not null, email text not null, domain text not null,
  link text, why text not null,
  status text not null default 'New' check (status in ('New','Shortlisted','Rejected')),
  created_at timestamptz not null default now()
);
alter table applications enable row level security;
grant insert on applications to anon, authenticated;
grant select, update on applications to authenticated;
create policy "anyone can apply" on applications for insert to anon, authenticated with check (status = 'New');
create policy "admin reads" on applications for select to authenticated using (auth.jwt()->>'email' = 'admin@example.com');
create policy "admin updates" on applications for update to authenticated using (auth.jwt()->>'email' = 'admin@example.com');
