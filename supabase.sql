-- Run once in Supabase SQL editor. Create two auth users, then insert their membership rows using their UUIDs.
create table public.members (user_id uuid primary key references auth.users(id) on delete cascade, couple_id uuid not null, name text not null check(name in ('Ayush','Revati')), unique(couple_id,name));
alter table public.members enable row level security;
create policy own_membership on public.members for select to authenticated using(user_id=auth.uid());
create table public.daily_records (user_id uuid references auth.users(id) on delete cascade, day date not null, payload jsonb not null default '{}', primary key(user_id,day));
alter table public.daily_records enable row level security;
create function public.is_partner(other_id uuid) returns boolean language sql stable security definer set search_path=public as $$ select exists(select 1 from public.members a join public.members b on a.couple_id=b.couple_id where a.user_id=auth.uid() and b.user_id=other_id) $$;
revoke all on function public.is_partner(uuid) from public;
grant execute on function public.is_partner(uuid) to authenticated;
create policy read_couple on public.daily_records for select to authenticated using(user_id=auth.uid() or public.is_partner(user_id));
create policy insert_own on public.daily_records for insert to authenticated with check(user_id=auth.uid());
create policy update_own on public.daily_records for update to authenticated using(user_id=auth.uid()) with check(user_id=auth.uid());
create policy delete_own on public.daily_records for delete to authenticated using(user_id=auth.uid());
insert into storage.buckets(id,name,public) values ('fitness-photos','fitness-photos',false) on conflict do nothing;
create policy photo_insert on storage.objects for insert to authenticated with check(bucket_id='fitness-photos' and (storage.foldername(name))[1]=auth.uid()::text);
create policy photo_read on storage.objects for select to authenticated using(bucket_id='fitness-photos' and (storage.foldername(name))[1]=auth.uid()::text);
create policy photo_delete on storage.objects for delete to authenticated using(bucket_id='fitness-photos' and (storage.foldername(name))[1]=auth.uid()::text);
-- Replace UUIDs below, then uncomment:
-- insert into public.members values ('AYUSH_AUTH_UUID','11111111-1111-4111-8111-111111111111','Ayush'),('REVATI_AUTH_UUID','11111111-1111-4111-8111-111111111111','Revati');
