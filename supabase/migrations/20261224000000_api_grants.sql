-- Newer Supabase projects no longer expose public tables to the Data API automatically.
-- Grant access explicitly. Row-level security (enabled on every table) still decides
-- which rows each person can read or change; service_role is used only by the import script.
grant usage on schema public to anon, authenticated, service_role;
grant select, insert, update, delete on all tables in schema public to anon, authenticated;
grant all on all tables in schema public to service_role;
grant usage, select on all sequences in schema public to authenticated, service_role;
alter default privileges in schema public grant select, insert, update, delete on tables to anon, authenticated;
alter default privileges in schema public grant all on tables to service_role;
alter default privileges in schema public grant usage, select on sequences to authenticated, service_role;
