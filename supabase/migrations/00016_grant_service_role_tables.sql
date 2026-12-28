-- Grant the backend (service_role, used via SUPABASE_SECRET_KEY) access to app tables.
--
-- Older Supabase projects granted API roles access to new public tables through
-- default privileges. Newer projects no longer do, so on a fresh project the
-- backend gets "permission denied" (42501) on every table. Auth is Clerk and all
-- data access goes through the backend's service client, so only service_role
-- is granted; anon and authenticated stay without table access.

GRANT USAGE ON SCHEMA public TO service_role;

GRANT SELECT, INSERT, UPDATE, DELETE
  ON public.profiles, public.brands, public.brand_kits, public.provider_keys, public.generations
  TO service_role;

-- Tables created by future migrations get the same access.
ALTER DEFAULT PRIVILEGES IN SCHEMA public
  GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO service_role;
