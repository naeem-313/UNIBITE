create table if not exists public.moments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  author_name text not null default 'UNIbite student',
  caption text not null default '',
  image_path text not null,
  is_public boolean not null default true,
  created_at timestamptz not null default now(),
  constraint moments_caption_length check (char_length(caption) <= 500),
  constraint moments_image_path_not_empty check (length(trim(image_path)) > 0)
);

create index if not exists moments_public_created_at_idx
  on public.moments (created_at desc)
  where is_public = true;

alter table public.moments enable row level security;

drop policy if exists "Public moments are readable" on public.moments;
create policy "Public moments are readable"
  on public.moments for select
  using (is_public = true);

drop policy if exists "Users can publish their own moments" on public.moments;
create policy "Users can publish their own moments"
  on public.moments for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own moments" on public.moments;
create policy "Users can delete their own moments"
  on public.moments for delete
  to authenticated
  using (auth.uid() = user_id);

create table if not exists public.moment_likes (
  moment_id uuid not null references public.moments(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (moment_id, user_id)
);

create index if not exists moment_likes_user_id_idx
  on public.moment_likes (user_id);

alter table public.moment_likes enable row level security;

drop policy if exists "Moment likes are publicly readable" on public.moment_likes;
create policy "Moment likes are publicly readable"
  on public.moment_likes for select
  using (true);

drop policy if exists "Users can like moments as themselves" on public.moment_likes;
create policy "Users can like moments as themselves"
  on public.moment_likes for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can remove their own moment likes" on public.moment_likes;
create policy "Users can remove their own moment likes"
  on public.moment_likes for delete
  to authenticated
  using (auth.uid() = user_id);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'moments',
  'moments',
  true,
  10485760,
  array['image/jpeg', 'image/png', 'image/webp']
)
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Public moment photos are readable" on storage.objects;
create policy "Public moment photos are readable"
  on storage.objects for select
  using (bucket_id = 'moments');

drop policy if exists "Users can upload their moment photos" on storage.objects;
create policy "Users can upload their moment photos"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'moments'
    and auth.uid()::text = (storage.foldername(name))[1]
  );

drop policy if exists "Users can delete their moment photos" on storage.objects;
create policy "Users can delete their moment photos"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'moments'
    and auth.uid()::text = (storage.foldername(name))[1]
  );
