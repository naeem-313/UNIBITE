-- Supabase projects may have hardened default privileges. RLS policies do not
-- replace SQL table privileges, so grant only the operations used by Moments.
grant select on table public.moments to anon, authenticated;
grant insert, delete on table public.moments to authenticated;

grant select on table public.moment_likes to anon, authenticated;
grant insert, delete on table public.moment_likes to authenticated;
