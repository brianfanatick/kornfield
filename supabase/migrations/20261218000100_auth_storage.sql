-- New sign-ups get a profile with the customer role. Staff, members and vendors
-- are promoted by the owner in the admin (never self-assigned).
create function handle_new_user() returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into profiles (id, full_name, role)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'full_name', new.email), 'customer');
  return new;
end $$;

create trigger on_auth_user_created after insert on auth.users
  for each row execute function handle_new_user();

-- Users can edit their own name, never their role or account links.
create policy profiles_update_self on profiles for update
  using (id = auth.uid())
  with check (id = auth.uid() and role = (select role from profiles where id = auth.uid())
              and account_id is not distinct from (select account_id from profiles where id = auth.uid()));

-- Keep jobs.updated_at current.
create function touch_updated_at() returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end $$;
create trigger jobs_touch before update on jobs for each row execute function touch_updated_at();

-- Private bucket for artwork and proofs: path is <job id>/<file name>.
insert into storage.buckets (id, name, public, file_size_limit)
values ('job-files', 'job-files', false, 5368709120) -- 5 GB per file
on conflict (id) do nothing;

create policy job_files_read on storage.objects for select using (
  bucket_id = 'job-files' and exists (
    select 1 from jobs j where j.id::text = (storage.foldername(name))[1]
      and (is_staff() or j.account_id = my_account())));

create policy job_files_write on storage.objects for insert with check (
  bucket_id = 'job-files' and exists (
    select 1 from jobs j where j.id::text = (storage.foldername(name))[1]
      and (is_staff() or j.account_id = my_account())));
