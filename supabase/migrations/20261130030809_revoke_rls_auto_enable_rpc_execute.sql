-- Keep the schema-level auto-RLS event trigger, but prevent direct RPC
-- execution by API roles. PostgreSQL event triggers continue to invoke this
-- function as the trigger owner; clients do not need EXECUTE on it.
REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM PUBLIC, anon, authenticated;
