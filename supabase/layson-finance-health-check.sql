-- Run ONCE in Supabase SQL Editor for Layson-Finance (TOKYO):
-- https://supabase.com/dashboard/project/gntlfuxliqxlsnynjzqt/sql
-- No data tables are modified.
CREATE OR REPLACE FUNCTION public.layson_health_check()
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY INVOKER
SET search_path = ''
AS $$
  SELECT jsonb_build_object(
    'ok', TRUE,
    'database_time', CURRENT_TIMESTAMP
  );
$$;

-- The function returns only a constant and server time: no account/finance data.
REVOKE ALL ON FUNCTION public.layson_health_check() FROM PUBLIC;
REVOKE ALL ON FUNCTION public.layson_health_check() FROM authenticated;
GRANT EXECUTE ON FUNCTION public.layson_health_check() TO anon;

COMMENT ON FUNCTION public.layson_health_check() IS
  'Read-only external monitoring endpoint for Layson Finance; returns no private data.';
