create table if not exists public.seasonal_promotions (
  id integer primary key default 1 check (id = 1),
  title text not null,
  current_price text not null,
  previous_price text,
  vehicle text not null,
  features text[] not null default '{}',
  is_active boolean not null default true,
  ends_at timestamptz
);

alter table public.seasonal_promotions enable row level security;

grant select on public.seasonal_promotions to anon, authenticated;
grant insert, update, delete on public.seasonal_promotions to authenticated;

drop policy if exists "Anyone can view seasonal promotion" on public.seasonal_promotions;
create policy "Anyone can view seasonal promotion"
  on public.seasonal_promotions
  for select
  to anon, authenticated
  using (true);

drop policy if exists "Admin can insert seasonal promotion" on public.seasonal_promotions;
create policy "Admin can insert seasonal promotion"
  on public.seasonal_promotions
  for insert
  to authenticated
  with check (lower(auth.jwt() ->> 'email') = 'gasper@gasperautodetailing.com');

drop policy if exists "Admin can update seasonal promotion" on public.seasonal_promotions;
create policy "Admin can update seasonal promotion"
  on public.seasonal_promotions
  for update
  to authenticated
  using (lower(auth.jwt() ->> 'email') = 'gasper@gasperautodetailing.com')
  with check (lower(auth.jwt() ->> 'email') = 'gasper@gasperautodetailing.com');

drop policy if exists "Admin can delete seasonal promotion" on public.seasonal_promotions;
create policy "Admin can delete seasonal promotion"
  on public.seasonal_promotions
  for delete
  to authenticated
  using (lower(auth.jwt() ->> 'email') = 'gasper@gasperautodetailing.com');

insert into public.seasonal_promotions (
  id,
  title,
  current_price,
  previous_price,
  vehicle,
  features,
  is_active
)
values (
  1,
  'Complete Detail',
  '$180',
  '$230',
  'Sedan only',
  array[
    'Deep vacuuming',
    'Dashboard and panels cleaning',
    'Exterior wash',
    'Tires, rims, and fender wells cleaning',
    'FREE anti-fog glass treatment'
  ],
  true
)
on conflict (id) do nothing;
