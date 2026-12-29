-- UNIbite: seed test login users (idempotent). Dev/demo only — do not run in production.
-- Creates auth users with bcrypt-hashed passwords, matching identities, and profiles.
-- Empty-string token columns are required so GoTrue's password login does not 500
-- on NULL -> string scans.
create extension if not exists pgcrypto;

do $$
declare
  u record;
  uid uuid;
begin
  for u in
    select * from (values
      ('a1111111-1111-1111-1111-111111111111'::uuid, 'naeem@gmail.com',     'naeem123',   'Naeem'),
      ('a2222222-2222-2222-2222-222222222222'::uuid, 'student@unibite.com', 'student123', 'Student'),
      ('a3333333-3333-3333-3333-333333333333'::uuid, 'test@unibite.com',    'test123',    'Test')
    ) as t(id, email, password, first_name)
  loop
    uid := u.id;

    insert into auth.users (
      instance_id, id, aud, role, email, encrypted_password,
      email_confirmed_at, raw_app_meta_data, raw_user_meta_data,
      created_at, updated_at,
      confirmation_token, recovery_token, email_change_token_new,
      email_change_token_current, phone_change_token, reauthentication_token,
      email_change, phone_change
    ) values (
      '00000000-0000-0000-0000-000000000000', uid, 'authenticated', 'authenticated',
      u.email, crypt(u.password, gen_salt('bf')),
      now(), '{"provider":"email","providers":["email"]}'::jsonb,
      jsonb_build_object('first_name', u.first_name, 'last_name', ''),
      now(), now(),
      '', '', '', '', '', '', '', ''
    )
    on conflict (id) do update set
      encrypted_password = excluded.encrypted_password,
      email_confirmed_at = excluded.email_confirmed_at,
      confirmation_token = '', recovery_token = '', email_change_token_new = '',
      email_change_token_current = '', phone_change_token = '',
      reauthentication_token = '', email_change = '';

    insert into auth.identities (
      provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at
    ) values (
      uid::text, uid,
      jsonb_build_object('sub', uid::text, 'email', u.email, 'email_verified', true, 'phone_verified', false),
      'email', now(), now(), now()
    )
    on conflict (provider_id, provider) do update set identity_data = excluded.identity_data;

    insert into public.profiles (id, first_name, last_name)
    values (uid, u.first_name, '')
    on conflict (id) do update set first_name = excluded.first_name;
  end loop;
end $$;
