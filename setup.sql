-- Supabase > SQL Editor me poora paste karke "Run" karein.
-- Pehle neeche OWNER-EMAIL ko apne email se badlein (small letters).

create table if not exists public.allowed_users (
  email text primary key check (email = lower(email)),
  role  text not null default 'staff' check (role in ('owner','staff'))
);

create table if not exists public.bills (
  bill_no    text primary key check (bill_no <> ''),
  data       jsonb not null check (data->>'billNo' = bill_no),
  created_at timestamptz not null default now()
);
create unique index if not exists bills_no_ci on public.bills (lower(bill_no));

-- role of the logged in person (null = no access)
create or replace function public.my_role() returns text
language sql stable security definer set search_path = '' as $$
  select role from public.allowed_users where email = lower(auth.jwt() ->> 'email')
$$;

alter table public.allowed_users enable row level security;
alter table public.bills enable row level security;

revoke all on public.allowed_users, public.bills from anon, authenticated;
grant select on public.allowed_users to authenticated;
grant select, insert, update, delete on public.bills to authenticated;

drop policy if exists "own entry" on public.allowed_users;
create policy "own entry" on public.allowed_users for select to authenticated
  using (email = lower(auth.jwt() ->> 'email'));

drop policy if exists "read bills" on public.bills;
drop policy if exists "add bills" on public.bills;
drop policy if exists "edit bills" on public.bills;
drop policy if exists "owner deletes" on public.bills;
create policy "read bills" on public.bills for select to authenticated using (public.my_role() is not null);
create policy "add bills"  on public.bills for insert to authenticated with check (public.my_role() is not null);
create policy "edit bills" on public.bills for update to authenticated
  using (public.my_role() is not null) with check (public.my_role() is not null);
create policy "owner deletes" on public.bills for delete to authenticated using (public.my_role() = 'owner');

insert into public.allowed_users (email, role) values ('sahilrohra78@gmail.com', 'owner')
on conflict (email) do update set role = 'owner';

-- Staff jodna:   insert into public.allowed_users (email) values ('staff@example.com');
-- Staff hatana:  delete from public.allowed_users where email = 'staff@example.com';
