-- UNIbite: profiles + avatar storage (idempotent)

-- ---------------------------------------------------------------------------
-- Profiles (one row per auth user)
-- ---------------------------------------------------------------------------
create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  first_name text not null default '',
  last_name text not null default '',
  phone text not null default '',
  avatar_url text,
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

drop policy if exists "Users read own profile" on public.profiles;
create policy "Users read own profile"
  on public.profiles for select
  using (auth.uid() = id);

drop policy if exists "Users insert own profile" on public.profiles;
create policy "Users insert own profile"
  on public.profiles for insert
  with check (auth.uid() = id);

drop policy if exists "Users update own profile" on public.profiles;
create policy "Users update own profile"
  on public.profiles for update
  using (auth.uid() = id);

-- Auto-create profile row when a user signs up
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id, first_name, last_name)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'first_name', ''),
    coalesce(new.raw_user_meta_data ->> 'last_name', '')
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- The trigger runs as the function owner; clients must not call it via the REST RPC.
revoke execute on function public.handle_new_user() from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- Avatar storage bucket (public read; users upload only to their folder)
-- ---------------------------------------------------------------------------
insert into storage.buckets (id, name, public)
values ('avatars', 'avatars', true)
on conflict (id) do nothing;

drop policy if exists "Avatar images are publicly accessible" on storage.objects;
create policy "Avatar images are publicly accessible"
  on storage.objects for select
  using (bucket_id = 'avatars');

drop policy if exists "Users can upload own avatar" on storage.objects;
create policy "Users can upload own avatar"
  on storage.objects for insert
  with check (
    bucket_id = 'avatars'
    and auth.uid()::text = (storage.foldername(name))[1]
  );

drop policy if exists "Users can update own avatar" on storage.objects;
create policy "Users can update own avatar"
  on storage.objects for update
  using (
    bucket_id = 'avatars'
    and auth.uid()::text = (storage.foldername(name))[1]
  );

drop policy if exists "Users can delete own avatar" on storage.objects;
create policy "Users can delete own avatar"
  on storage.objects for delete
  using (
    bucket_id = 'avatars'
    and auth.uid()::text = (storage.foldername(name))[1]
  );


-- Complete UNIbite discovery data and per-user preferences.
-- Food records seed the current bundled catalog; image_asset paths still resolve from Flutter assets.

create table if not exists public.vendors (
  id text primary key,
  name text not null,
  address text,
  phone text,
  latitude double precision not null check (latitude between -90 and 90),
  longitude double precision not null check (longitude between -180 and 180),
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.food_items (
  id text primary key,
  vendor_id text not null references public.vendors(id) on delete restrict,
  name text not null,
  price numeric(8,2) not null check (price >= 0),
  image_asset text not null,
  description text,
  tags text[] not null default '{}',
  rating numeric(2,1) not null default 4.5 check (rating between 0 and 5),
  is_active boolean not null default true,
  price_band text generated always as (
    case when price < 10 then 'rm1_10' when price < 20 then 'rm10_20' else 'rm20_30' end
  ) stored,
  category text generated always as (
    case
      when tags && array['drinks','coffee']::text[] then 'drinks'
      when tags && array['western','pasta']::text[] then 'western'
      when tags && array['bread','dessert','pretzel']::text[] then 'bread_dessert'
      when tags && array['malaysian','indonesian','indian']::text[] then 'local'
      else null
    end
  ) stored,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.favorites (
  user_id uuid not null references auth.users(id) on delete cascade,
  food_item_id text not null references public.food_items(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, food_item_id)
);

create table if not exists public.user_preferences (
  user_id uuid primary key references auth.users(id) on delete cascade,
  minimum_budget numeric(8,2) not null default 1 check (minimum_budget >= 0),
  maximum_budget numeric(8,2) not null default 30 check (maximum_budget >= minimum_budget),
  max_distance_km numeric(6,2) not null default 5 check (max_distance_km > 0 and max_distance_km <= 100),
  preferred_tags text[] not null default '{}',
  updated_at timestamptz not null default now()
);

create index if not exists food_items_vendor_idx on public.food_items(vendor_id);
create index if not exists food_items_price_idx on public.food_items(price);
create index if not exists food_items_category_idx on public.food_items(category);
create index if not exists food_items_tags_idx on public.food_items using gin(tags);
create index if not exists favorites_user_created_idx on public.favorites(user_id, created_at desc);

alter table public.vendors enable row level security;
alter table public.food_items enable row level security;
alter table public.favorites enable row level security;
alter table public.user_preferences enable row level security;

drop policy if exists "Anyone can read active vendors" on public.vendors;
create policy "Anyone can read active vendors" on public.vendors
  for select to anon, authenticated using (is_active);
drop policy if exists "Anyone can read active food items" on public.food_items;
create policy "Anyone can read active food items" on public.food_items
  for select to anon, authenticated using (is_active);

drop policy if exists "Users read own favorites" on public.favorites;
create policy "Users read own favorites" on public.favorites
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users add own favorites" on public.favorites;
create policy "Users add own favorites" on public.favorites
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users remove own favorites" on public.favorites;
create policy "Users remove own favorites" on public.favorites
  for delete to authenticated using (auth.uid() = user_id);

drop policy if exists "Users manage own preferences" on public.user_preferences;
create policy "Users manage own preferences" on public.user_preferences
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

grant select on public.vendors, public.food_items to anon, authenticated;
grant select, insert, delete on public.favorites to authenticated;
grant select, insert, update, delete on public.user_preferences to authenticated;

-- Seed the current local catalog into the remote-ready tables.
insert into public.vendors (id, name, latitude, longitude) values
  ('arab_bites', 'Arab Bites', 3.1695000, 101.6975000),
  ('auntie_annes', 'Auntie Annes', 3.1695000, 101.6985000),
  ('chicken_rice_shop', 'Chicken Rice Shop', 3.1695000, 101.6965000),
  ('hungry_western', 'Hungry Western', 3.1715000, 101.6948000),
  ('laman_baginda', 'Laman Baginda', 3.1708000, 101.6952000),
  ('mak_leha_stall', 'Mak Leha Stall', 3.1685000, 101.6963000),
  ('mamak_corner', 'Mamak Corner', 3.1700000, 101.6970000),
  ('mixue', 'Mixue', 3.1688000, 101.6972000),
  ('muiz_hot_chicken', 'Muiz Hot Chicken', 3.1678000, 101.6960000),
  ('nasi_ayam_penyet_kg_baru', 'Nasi Ayam Penyet Kg Baru', 3.1710000, 101.6955000),
  ('nasi_kandar_lc', 'Nasi Kandar LC', 3.1702000, 101.6962000),
  ('nasi_kukus', 'Nasi Kukus', 3.1690000, 101.6970000),
  ('pekan_station', 'Pekan Station', 3.1735000, 101.6920000),
  ('rembayung', 'Rembayung', 3.1685000, 101.6963000),
  ('shawarma_lama_baginda', 'Shawarma Lama Baginda', 3.1695000, 101.6975000),
  ('warung_che_senah', 'Warung Che Senah', 3.1690000, 101.6970000),
  ('warung_pak_azad', 'Warung Pak Azad', 3.1695000, 101.6965000),
  ('warung_pak_syeh', 'Warung Pak Syeh', 3.1685000, 101.6963000),
  ('white_butter', 'White Butter', 3.1702000, 101.6962000),
  ('zus_coffee', 'ZUS Coffee', 3.1690000, 101.6980000)
on conflict (id) do update set name=excluded.name, latitude=excluded.latitude, longitude=excluded.longitude, is_active=true, updated_at=now();

insert into public.food_items (id, vendor_id, name, price, image_asset, description, tags, rating) values
  ('nasi_lemak', 'warung_pak_azad', 'Nasi Lemak', 3.00, 'assets/food/rm1_10/nasi_lemak.jpeg', 'Nasi lemak is Malaysia''s national dish made with rice cooked in coconut milk and pandan leaves, giving it a rich and fragrant aroma.', array['malaysian','rice']::text[], 4.5),
  ('roti_canai', 'warung_pak_azad', 'Roti Canai', 1.50, 'assets/food/rm1_10/roti_canai.jpeg', 'Roti canai is a popular Malaysian flatbread that is crispy on the outside and soft on the inside, usually served at mamak stalls.', array['bread','indian','breakfast']::text[], 4.5),
  ('mee_goreng_mamak', 'mamak_corner', 'Mee Goreng Mamak', 7.00, 'assets/food/rm1_10/mee_goreng_mamak.jpeg', 'Mee goreng mamak is a classic Malaysian stir-fried noodle dish made with yellow noodles, tofu, potatoes, bean sprouts, and a savory-sweet peanut-infused sauce.', array['noodles','spicy','malaysian']::text[], 4.5),
  ('ayam_penyet', 'nasi_ayam_penyet_kg_baru', 'Nasi Ayam Penyet', 8.00, 'assets/food/rm1_10/ayam_penyet.jpeg', 'Ayam penyet with rice is a popular dish made of smashed fried chicken served with rice, sambal, and side dishes.', array['malaysian','rice','chicken']::text[], 4.5),
  ('zus_americano', 'zus_coffee', 'ZUS Americano', 8.50, 'assets/food/rm1_10/zus_coffee_-_americano.jpeg', 'ZUS Americano is a bold and rich espresso-based coffee drink made with premium freshly brewed espresso shots and hot water.', array['coffee','drinks']::text[], 4.5),
  ('aglio_olio', 'hungry_western', 'Aglio Olio', 13.00, 'assets/food/rm10_20/aglio_olio.jpeg', 'Aglio e olio is a simple Italian pasta dish made with garlic, olive oil, and chili flakes.', array['western','pasta']::text[], 4.5),
  ('chicken_chop', 'hungry_western', 'Chicken Chop', 12.90, 'assets/food/rm10_20/chicken_chop.jpeg', 'Chicken chop is a popular Western-style dish often found in Malaysia and Southeast Asia, made with a fried or grilled chicken cutlet served with sauce and sides.', array['western','chicken']::text[], 4.5),
  ('nasi_kandar', 'nasi_kandar_lc', 'Nasi Kandar', 13.50, 'assets/food/rm10_20/nasi_kandar.jpeg', 'Nasi kandar with chicken is a famous Malaysian northern-style dish that originated from Penang, usually served with steamed rice and a variety of rich, spicy curries.', array['malaysian','rice']::text[], 4.5),
  ('shawarma', 'shawarma_lama_baginda', 'Shawarma Beef & Chicken', 10.50, 'assets/food/rm10_20/shawarma.jpeg', 'Shawarma is a popular Middle Eastern wrap made with seasoned meat that is slow-roasted on a vertical spit, then sliced and served in bread.', array['malaysian','middle-eastern']::text[], 4.5),
  ('chicken_chop_fried_rice', 'white_butter', 'Fried Rice Chicken Chop', 15.60, 'assets/food/rm10_20/chicken_chop_fried_rice.jpeg', 'Nasi goreng with chicken chop is a fusion-style plate where fried rice is served together with crispy chicken cutlet.', array['western','rice','chicken']::text[], 4.5),
  ('chicken_butter_milk', 'white_butter', 'Chicken Buttermilk with Rice', 15.90, 'assets/food/rm10_20/chicken_butter_milk.jpeg', 'Butter chicken with rice (often called “chicken butter milk rice”) is a creamy, rich dish where tender chicken is cooked in a buttery tomato-based gravy and served with rice.', array['malaysian','rice','chicken']::text[], 4.5),
  ('sizzling_mee', 'laman_baginda', 'Claypot Sizzling Mee', 12.50, 'assets/food/rm10_20/sizzling_mee.jpeg', 'Sizzling yee mee (often called “sizzling mee”) is a noodle dish served on a hot iron plate that makes it sizzle when the gravy is poured in.', array['malaysian','noodles']::text[], 4.5),
  ('lamb_chop', 'hungry_western', 'Lamb Chop & Grill', 20.50, 'assets/food/rm20_30/lamb_chop.jpeg', 'Lamb chop and grilled lamb is a Western-style dish made from lamb meat that is seasoned and cooked on a grill or pan until tender and juicy.', array['western','premium']::text[], 4.5),
  ('lauk_pauk', 'rembayung', 'Lauk-Pauk', 25.00, 'assets/food/rm20_30/lauk_lauk_rembayung.webp', 'Lauk-pauk refers to the variety of side dishes served with rice in a Malay meal.', array['malaysian','rice']::text[], 4.5),
  ('nasi_arab', 'arab_bites', 'Nasi Arab', 22.00, 'assets/food/rm20_30/nasi_arab.jpeg', 'Nasi Arab is a flavorful Middle Eastern rice dish made with basmati rice, aromatic spices, and tender chicken or lamb.', array['middle-eastern','rice']::text[], 4.5),
  ('shellout', 'pekan_station', 'Shellout', 27.50, 'assets/food/rm20_30/shellout.jpeg', 'Shell out is a seafood-style dining concept where food is served in a big plastic sheet or tray instead of plates, and everyone eats together by hand.', array['seafood','premium']::text[], 4.5),
  ('ayam_gepuk', 'laman_baginda', 'Ayam Gepuk', 12.50, 'assets/food/rm10_20/ayam_gepuk.jpeg', 'Ayam gepuk is an Indonesian spicy fried chicken dish where the chicken is smashed (“geprek”) and mixed with sambal chili.', array['indonesian','malaysian','rice','chicken']::text[], 4.5),
  ('kuih_muih', 'warung_pak_syeh', 'Kuih Muih', 1.50, 'assets/food/rm1_10/kuih_muih.jpeg', 'Kuih-muih refers to a variety of traditional Malay bite-sized snacks or desserts.They are usually Sweet or slightly savoury, made from rice flour, coconut milk, gula melaka, pandan, colourful and soft or chewy in texture', array['malaysian']::text[], 4.5),
  ('mixue_sundae', 'mixue', 'Mixue Sundae', 6.50, 'assets/food/rm1_10/vanilla_red_beans_mixue.jpeg', 'Mixue Sundae is a creamy, smooth vanilla soft-serve ice cream served with sweet toppings like red bean or chocolate syrup.', array['dessert']::text[], 4.5),
  ('zus_spanish_latte', 'zus_coffee', 'Spanish Latte', 12.90, 'assets/food/rm10_20/zus_coffee_-_spanish_latte.jpeg', 'ZUS Coffee Spanish Latte is a sweet and creamy coffee drink made with espresso, milk, and sweetened condensed milk.', array['coffee','drinks']::text[], 4.5),
  ('zuss_bread', 'zus_coffee', 'Zuss Bread', 8.00, 'assets/food/rm10_20/zuss_bread.jpeg', 'ZUS Coffee freshly baked artisan buns and bread rolls, perfect as a snack or light meal paired with your favorite coffee.', array['bread','dessert']::text[], 4.5),
  ('burger_set', 'hungry_western', 'Set Burger and Fries', 22.30, 'assets/food/rm20_30/burger_set.jpeg', 'Burger set with fries is a classic fast-food meal that includes a burger paired with French fries and usually a drink.', array['western']::text[], 4.5),
  ('nasi_lemak_ayam', 'warung_pak_syeh', 'Nasi Lemak Ayam', 7.50, 'assets/food/rm1_10/nasi_lemak_ayam.png', 'Nasi lemak with chicken is a popular variation of Malaysia’s national dish, served with fragrant coconut rice and chicken as the main protein.', array['malaysian','rice']::text[], 4.5),
  ('nasi_berlauk', 'mak_leha_stall', 'Nasi Berlauk Campur', 8.00, 'assets/food/rm1_10/nasi_berlauk.jpg', 'Nasi campur with chicken and vegetables is a simple mixed rice meal commonly found in Malaysia.', array['malaysian','rice']::text[], 4.5),
  ('muiz_hot_chicken', 'muiz_hot_chicken', 'Ayam Goreng Crispy', 3.00, 'assets/food/rm1_10/muiz_hot_chicken.jpeg', 'Ayam goreng crispy is crispy fried chicken that is coated with seasoned flour or batter and deep-fried until golden brown.', array['malaysian','chicken']::text[], 4.5),
  ('pink_lemonade_zuss', 'zus_coffee', 'Pink Lemonade', 9.20, 'assets/food/rm1_10/pink_lemonade_zuss.jpeg', 'ZUS Coffee Pink Lemonade is a refreshing sweet-and-sour drink with a vibrant pink color. It combines the zesty taste of lemon with a light fruity sweetness, making it perfect for hot weather or a refreshing break.', array['drinks']::text[], 4.5),
  ('lemonade_mixue', 'mixue', 'Mixue Lemonade', 4.00, 'assets/food/rm1_10/lemonade_mixue.jpeg', 'Mixue Lemonade is a refreshing and zesty iced drink made with freshly squeezed lemon juice and a touch of sweetness.', array['drinks']::text[], 4.5),
  ('mixue_vanilla_boba', 'mixue', 'Vanilla Ice Cream Boba', 5.50, 'assets/food/rm1_10/mixue_vanilla_boba.jpeg', 'Mixue Vanilla Ice Cream Boba is a dessert drink that combines creamy vanilla soft-serve ice cream with chewy boba pearls and caramel.', array['drinks','dessert']::text[], 4.5),
  ('roti_sarang_burung', 'warung_pak_syeh', 'Roti Sarang Burung', 6.00, 'assets/food/rm1_10/roti_sarang_burung.jpeg', 'Roti Sarang Burung Roti Sarang Burung is a crispy and unique Malaysian-style roti made by shaping the dough into a “bird’s nest” pattern with an egg placed in the center. It is usually fried until golden brown and served hot.', array['indian','breakfast','malaysian']::text[], 4.5),
  ('combo_set_crispy', 'muiz_hot_chicken', 'Combo Set Chicken Crispy', 22.00, 'assets/food/rm20_30/set_combo_muiz_hot_chicken.jpg', 'Lamb chop and grilled lamb is a Western-style dish made from lamb meat that is seasoned and cooked on a grill or pan until tender and juicy.', array['malaysian','chicken','premium']::text[], 4.5),
  ('spaghetti_bolognese', 'hungry_western', 'Spaghetti Bolognese', 14.20, 'assets/food/rm10_20/spaghetti_bolognese.jpeg', 'Spaghetti Bolognese is a classic Italian pasta dish made with spaghetti noodles and a rich meat-based tomato sauce.', array['western','pasta']::text[], 4.5),
  ('cupcake_bread', 'zus_coffee', 'Cupcake and Bread', 5.00, 'assets/food/rm10_20/zuss_bread.jpeg', 'At ZUS Coffee, the cupcakes and desserts are usually part of their cakes, pastries, and healthy snacks menu.', array['bread','dessert']::text[], 4.5),
  ('iced_buttercream_latte', 'zus_coffee', 'Buttercream Latte', 12.90, 'assets/food/rm10_20/iced_buttercream_latte.jpeg', 'ZUS Coffee Buttercream Latte is a creamy coffee drink that blends espresso with milk and a rich buttercream-style sweetness.', array['drinks','coffee']::text[], 4.5),
  ('coffee_latte_zus', 'zus_coffee', 'Coffee Latte', 9.20, 'assets/food/rm1_10/coffee_latte_zus.jpeg', 'ZUS Coffee Café Latte is a coffee drink made with espresso and steamed milk, topped with a light milk foam.', array['drinks','coffee']::text[], 4.5),
  ('naan_cheese', 'nasi_kandar_lc', 'Naan Cheese', 8.00, 'assets/food/rm1_10/naan_cheese.jpeg', 'Cheese Naan Cheese naan is a soft and fluffy Indian flatbread filled with melted cheese inside. It is usually baked in a tandoor oven, giving it a slightly crispy outside and a warm, cheesy center.', array['bread','indian','malaysian']::text[], 4.5),
  ('pretzel', 'auntie_annes', 'Soft Pretzel', 10.50, 'assets/food/rm10_20/auntie_anne_s_soft_pretzel.jpeg', 'Soft pretzel is a warm, doughy snack that is twisted into a knot shape and baked until golden brown, often sprinkled with coarse salt.', array['bread','dessert']::text[], 4.5),
  ('nasi_kukus', 'nasi_kukus', 'Nasi Kukus Ayam Berempah', 9.00, 'assets/food/rm1_10/nasi_kukus.jpeg', 'Nasi kukus ayam berempah is a popular Malaysian dish made with steamed rice and spicy fried chicken coated in aromatic spices.', array['malaysian','rice','chicken']::text[], 4.5),
  ('nasi_ayam', 'chicken_rice_shop', 'Nasi Ayam', 12.90, 'assets/food/rm1_10/nasi_berlauk.jpg', 'Nasi ayam is a popular Malaysian dish made of steamed or fragrant rice served with chicken.', array['malaysian','rice','chicken']::text[], 4.5),
  ('nasi_kandar_ayam', 'nasi_kandar_lc', 'Nasi Kandar Ayam', 7.90, 'assets/food/rm10_20/nasi_kandar.jpeg', 'Nasi kandar with chicken is a famous Malaysian northern-style dish that originated from Penang, usually served with steamed rice and a variety of rich, spicy curries.', array['malaysian','rice']::text[], 4.5),
  ('char_kuey_teow', 'warung_che_senah', 'Char Kway Teow', 10.50, 'assets/food/rm10_20/char_kuey_teow.jpeg', 'Char kway teow is a popular stir-fried noodle dish made with flat rice noodles cooked over high heat in a wok.', array['malaysian','noodles']::text[], 4.5)
on conflict (id) do update set vendor_id=excluded.vendor_id, name=excluded.name, price=excluded.price, image_asset=excluded.image_asset, description=excluded.description, tags=excluded.tags, rating=excluded.rating, is_active=true, updated_at=now();
