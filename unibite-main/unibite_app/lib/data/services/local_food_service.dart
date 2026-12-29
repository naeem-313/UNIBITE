import '../models/food_item_api.dart';

/// Returns the bundled seed catalog. Swap for an HTTP-backed service later.
class LocalFoodService {
  Future<List<FoodItemApi>> fetchCatalog() async => _seed;

  static const List<FoodItemApi> _seed = <FoodItemApi>[
    FoodItemApi(
      id: 'nasi_lemak',
      name: 'Nasi Lemak',
      price: 3.0,
      imageAsset: 'assets/food/rm1_10/nasi_lemak.jpeg',
      vendorName: 'Warung Pak Azad',
      lat: 3.1695,
      lng: 101.6965,
      tags: ['malaysian', 'rice'],
      description:
          'Nasi lemak is Malaysia\'s national dish made with rice cooked in '
          'coconut milk and pandan leaves, giving it a rich and fragrant aroma.',
      rating: 4.5,
      distanceMeters: 600,
    ),
    FoodItemApi(
      id: 'roti_canai',
      name: 'Roti Canai',
      price: 1.5,
      imageAsset: 'assets/food/rm1_10/roti_canai.jpeg',
      vendorName: 'Warung Pak Azad',
      lat: 3.1695,
      lng: 101.6965,
      tags: ['bread', 'indian', 'breakfast'],
      description:
          'Roti canai is a popular Malaysian flatbread that is crispy on the '
          'outside and soft on the inside, usually served at mamak stalls.',
      rating: 4.5,
      distanceMeters: 600,
    ),
    FoodItemApi(
      id: 'mee_goreng_mamak',
      name: 'Mee Goreng Mamak',
      price: 7.0,
      imageAsset: 'assets/food/rm1_10/mee_goreng_mamak.jpeg',
      vendorName: 'Mamak Corner',
      lat: 3.1700,
      lng: 101.6970,
      tags: ['noodles', 'spicy', 'malaysian'],
      description:
          'Mee goreng mamak is a classic Malaysian stir-fried noodle dish made '
          'with yellow noodles, tofu, potatoes, bean sprouts, and a savory-sweet '
          'peanut-infused sauce.',
      rating: 4.5,
      distanceMeters: 500,
    ),
    FoodItemApi(
      id: 'ayam_penyet',
      name: 'Nasi Ayam Penyet',
      price: 8.0,
      imageAsset: 'assets/food/rm1_10/ayam_penyet.jpeg',
      vendorName: 'Nasi Ayam Penyet Kg Baru',
      lat: 3.1710,
      lng: 101.6955,
      tags: ['malaysian', 'rice', 'chicken'],
      description:
          'Ayam penyet with rice is a popular dish made of smashed fried chicken '
          'served with rice, sambal, and side dishes.',
      rating: 4.5,
      distanceMeters: 1000,
    ),
    FoodItemApi(
      id: 'zus_americano',
      name: 'ZUS Americano',
      price: 8.5,
      imageAsset: 'assets/food/rm1_10/zus_coffee_-_americano.jpeg',
      vendorName: 'ZUS Coffee',
      lat: 3.1690,
      lng: 101.6980,
      tags: ['coffee', 'drinks'],
      description:
          'ZUS Americano is a bold and rich espresso-based coffee drink made '
          'with premium freshly brewed espresso shots and hot water.',
      rating: 4.5,
      distanceMeters: 500,
    ),
    FoodItemApi(
      id: 'aglio_olio',
      name: 'Aglio Olio',
      price: 13.0,
      imageAsset: 'assets/food/rm10_20/aglio_olio.jpeg',
      vendorName: 'Hungry Western',
      lat: 3.1715,
      lng: 101.6948,
      tags: ['western', 'pasta'],
      description:
          'Aglio e olio is a simple Italian pasta dish made with garlic, olive oil, '
          'and chili flakes.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'chicken_chop',
      name: 'Chicken Chop',
      price: 12.9,
      imageAsset: 'assets/food/rm10_20/chicken_chop.jpeg',
      vendorName: 'Hungry Western',
      lat: 3.1715,
      lng: 101.6948,
      tags: ['western', 'chicken'],
      description:
          'Chicken chop is a popular Western-style dish often found in Malaysia and '
          'Southeast Asia, made with a fried or grilled chicken cutlet served with '
          'sauce and sides.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'nasi_kandar',
      name: 'Nasi Kandar',
      price: 13.5,
      imageAsset: 'assets/food/rm10_20/nasi_kandar.jpeg',
      vendorName: 'Nasi Kandar LC',
      lat: 3.1702,
      lng: 101.6962,
      tags: ['malaysian', 'rice'],
      description:
          'Nasi kandar with chicken is a famous Malaysian northern-style dish that '
          'originated from Penang, usually served with steamed rice and a variety '
          'of rich, spicy curries.',
      rating: 4.5,
      distanceMeters: 1500,
    ),
    FoodItemApi(
      id: 'shawarma',
      name: 'Shawarma Beef & Chicken',
      price: 10.5,
      imageAsset: 'assets/food/rm10_20/shawarma.jpeg',
      vendorName: 'Shawarma Lama Baginda',
      lat: 3.1695,
      lng: 101.6975,
      tags: ['malaysian', 'middle-eastern'],
      description:
          'Shawarma is a popular Middle Eastern wrap made with seasoned meat that '
          'is slow-roasted on a vertical spit, then sliced and served in bread.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'chicken_chop_fried_rice',
      name: 'Fried Rice Chicken Chop',
      price: 15.6,
      imageAsset: 'assets/food/rm10_20/chicken_chop_fried_rice.jpeg',
      vendorName: 'White Butter',
      lat: 3.1702,
      lng: 101.6962,
      tags: ['western', 'rice', 'chicken'],
      description:
          'Nasi goreng with chicken chop is a fusion-style plate where fried rice '
          'is served together with crispy chicken cutlet.',
      rating: 4.5,
      distanceMeters: 1500,
    ),
    FoodItemApi(
      id: 'chicken_butter_milk',
      name: 'Chicken Buttermilk with Rice',
      price: 15.9,
      imageAsset: 'assets/food/rm10_20/chicken_butter_milk.jpeg',
      vendorName: 'White Butter',
      lat: 3.1702,
      lng: 101.6962,
      tags: ['malaysian', 'rice', 'chicken'],
      description:
          'Butter chicken with rice (often called “chicken butter milk rice”) is a '
          'creamy, rich dish where tender chicken is cooked in a buttery tomato-based '
          'gravy and served with rice.',
      rating: 4.5,
      distanceMeters: 1500,
    ),
    FoodItemApi(
      id: 'sizzling_mee',
      name: 'Claypot Sizzling Mee',
      price: 12.5,
      imageAsset: 'assets/food/rm10_20/sizzling_mee.jpeg',
      vendorName: 'Laman Baginda',
      lat: 3.1708,
      lng: 101.6952,
      tags: ['malaysian', 'noodles'],
      description:
          'Sizzling yee mee (often called “sizzling mee”) is a noodle dish served '
          'on a hot iron plate that makes it sizzle when the gravy is poured in.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'lamb_chop',
      name: 'Lamb Chop & Grill',
      price: 20.5,
      imageAsset: 'assets/food/rm20_30/lamb_chop.jpeg',
      vendorName: 'Hungry Western',
      lat: 3.1715,
      lng: 101.6948,
      tags: ['western', 'premium'],
      description:
          'Lamb chop and grilled lamb is a Western-style dish made from lamb meat '
          'that is seasoned and cooked on a grill or pan until tender and juicy.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'lauk_pauk',
      name: 'Lauk-Pauk',
      price: 25.0,
      imageAsset: 'assets/food/rm20_30/lauk_lauk_rembayung.webp',
      vendorName: 'Rembayung',
      lat: 3.1685,
      lng: 101.6963,
      tags: ['malaysian', 'rice'],
      description:
          'Lauk-pauk refers to the variety of side dishes served with rice in a '
          'Malay meal.',
      rating: 4.5,
      distanceMeters: 1900,
    ),
    FoodItemApi(
      id: 'nasi_arab',
      name: 'Nasi Arab',
      price: 22.0,
      imageAsset: 'assets/food/rm20_30/nasi_arab.jpeg',
      vendorName: 'Arab Bites',
      lat: 3.1695,
      lng: 101.6975,
      tags: ['middle-eastern', 'rice'],
      description:
          'Nasi Arab is a flavorful Middle Eastern rice dish made with basmati rice, '
          'aromatic spices, and tender chicken or lamb.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'shellout',
      name: 'Shellout',
      price: 27.5,
      imageAsset: 'assets/food/rm20_30/shellout.jpeg',
      vendorName: 'Pekan Station',
      lat: 3.1735,
      lng: 101.6920,
      tags: ['seafood', 'premium'],
      description:
          'Shell out is a seafood-style dining concept where food is served in a big '
          'plastic sheet or tray instead of plates, and everyone eats together by hand.',
      rating: 4.5,
      distanceMeters: 1000,
    ),
    FoodItemApi(
      id: 'ayam_gepuk',
      name: 'Ayam Gepuk',
      price: 12.5,
      imageAsset: 'assets/food/rm10_20/ayam_gepuk.jpeg',
      vendorName: 'Laman Baginda',
      lat: 3.1708,
      lng: 101.6952,
      tags: ['indonesian', 'malaysian', 'rice', 'chicken'],
      description:
          'Ayam gepuk is an Indonesian spicy fried chicken dish where the chicken '
          'is smashed (“geprek”) and mixed with sambal chili.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'kuih_muih',
      name: 'Kuih Muih',
      price: 1.5,
      imageAsset: 'assets/food/rm1_10/kuih_muih.jpeg',
      vendorName: 'Warung Pak Syeh',
      lat: 3.1685,
      lng: 101.6963,
      tags: ['malaysian'],
      description:
          'Kuih-muih refers to a variety of traditional Malay bite-sized snacks or '
          'desserts.They are usually Sweet or slightly savoury, made from rice flour, '
          'coconut milk, gula melaka, pandan, colourful and soft or chewy in texture',
      rating: 4.5,
      distanceMeters: 600,
    ),
    FoodItemApi(
      id: 'mixue_sundae',
      name: 'Mixue Sundae',
      price: 6.5,
      imageAsset: 'assets/food/rm1_10/vanilla_red_beans_mixue.jpeg',
      vendorName: 'Mixue',
      lat: 3.1688,
      lng: 101.6972,
      tags: ['dessert'],
      description:
          'Mixue Sundae is a creamy, smooth vanilla soft-serve ice cream '
          'served with sweet toppings like red bean or chocolate syrup.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'zus_spanish_latte',
      name: 'Spanish Latte',
      price: 12.9,
      imageAsset: 'assets/food/rm10_20/zus_coffee_-_spanish_latte.jpeg',
      vendorName: 'ZUS Coffee',
      lat: 3.1690,
      lng: 101.6980,
      tags: ['coffee', 'drinks'],
      description:
          'ZUS Coffee Spanish Latte is a sweet and creamy coffee drink made with '
          'espresso, milk, and sweetened condensed milk.',
      rating: 4.5,
      distanceMeters: 500,
    ),
    FoodItemApi(
      id: 'zuss_bread',
      name: 'Zuss Bread',
      price: 8.0,
      imageAsset: 'assets/food/rm10_20/zuss_bread.jpeg',
      vendorName: 'ZUS Coffee',
      lat: 3.1690,
      lng: 101.6980,
      tags: ['bread', 'dessert'],
      description:
          'ZUS Coffee freshly baked artisan buns and bread rolls, perfect '
          'as a snack or light meal paired with your favorite coffee.',
      rating: 4.5,
      distanceMeters: 500,
    ),
    FoodItemApi(
      id: 'burger_set',
      name: 'Set Burger and Fries',
      price: 22.3,
      imageAsset: 'assets/food/rm20_30/burger_set.jpeg',
      vendorName: 'Hungry Western',
      lat: 3.1715,
      lng: 101.6948,
      tags: ['western'],
      description:
          'Burger set with fries is a classic fast-food meal that includes a burger '
          'paired with French fries and usually a drink.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'nasi_lemak_ayam',
      name: 'Nasi Lemak Ayam',
      price: 7.5,
      imageAsset: 'assets/food/rm1_10/nasi_lemak_ayam.png',
      vendorName: 'Warung Pak Syeh',
      lat: 3.1685,
      lng: 101.6963,
      tags: ['malaysian', 'rice'],
      description:
          'Nasi lemak with chicken is a popular variation of Malaysia’s national '
          'dish, served with fragrant coconut rice and chicken as the main protein.',
      rating: 4.5,
      distanceMeters: 600,
    ),
    FoodItemApi(
      id: 'nasi_berlauk',
      name: 'Nasi Berlauk Campur',
      price: 8.0,
      imageAsset: 'assets/food/rm1_10/nasi_berlauk.jpg',
      vendorName: 'Mak Leha Stall',
      lat: 3.1685,
      lng: 101.6963,
      tags: ['malaysian', 'rice'],
      description:
          'Nasi campur with chicken and vegetables is a simple mixed rice '
          'meal commonly found in Malaysia.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'muiz_hot_chicken',
      name: 'Ayam Goreng Crispy',
      price: 3.0,
      imageAsset: 'assets/food/rm1_10/muiz_hot_chicken.jpeg',
      vendorName: 'Muiz Hot Chicken',
      lat: 3.1678,
      lng: 101.6960,
      tags: ['malaysian', 'chicken'],
      description:
          'Ayam goreng crispy is crispy fried chicken that is coated with seasoned '
          'flour or batter and deep-fried until golden brown.',
      rating: 4.5,
      distanceMeters: 100,
    ),
    FoodItemApi(
      id: 'pink_lemonade_zuss',
      name: 'Pink Lemonade',
      price: 9.2,
      imageAsset: 'assets/food/rm1_10/pink_lemonade_zuss.jpeg',
      vendorName: 'ZUS Coffee',
      lat: 3.1690,
      lng: 101.6980,
      tags: ['drinks'],
      description:
          'ZUS Coffee Pink Lemonade is a refreshing sweet-and-sour drink with a '
          'vibrant pink color. It combines the zesty taste of lemon with a light '
          'fruity sweetness, making it perfect for hot weather or a refreshing break.',
      rating: 4.5,
      distanceMeters: 500,
    ),
    FoodItemApi(
      id: 'lemonade_mixue',
      name: 'Mixue Lemonade',
      price: 4.0,
      imageAsset: 'assets/food/rm1_10/lemonade_mixue.jpeg',
      vendorName: 'Mixue',
      lat: 3.1688,
      lng: 101.6972,
      tags: ['drinks'],
      description:
          'Mixue Lemonade is a refreshing and zesty iced drink made with '
          'freshly squeezed lemon juice and a touch of sweetness.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'mixue_vanilla_boba',
      name: 'Vanilla Ice Cream Boba',
      price: 5.5,
      imageAsset: 'assets/food/rm1_10/mixue_vanilla_boba.jpeg',
      vendorName: 'Mixue',
      lat: 3.1688,
      lng: 101.6972,
      tags: ['drinks', 'dessert'],
      description:
          'Mixue Vanilla Ice Cream Boba is a dessert drink that combines creamy '
          'vanilla soft-serve ice cream with chewy boba pearls and caramel.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'roti_sarang_burung',
      name: 'Roti Sarang Burung',
      price: 6.0,
      imageAsset: 'assets/food/rm1_10/roti_sarang_burung.jpeg',
      vendorName: 'Warung Pak Syeh',
      lat: 3.1685,
      lng: 101.6963,
      tags: ['indian', 'breakfast', 'malaysian'],
      description:
          'Roti Sarang Burung Roti Sarang Burung is a crispy and unique '
          'Malaysian-style roti made by shaping the dough into a “bird’s nest” '
          'pattern with an egg placed in the center. It is usually fried until '
          'golden brown and served hot.',
      rating: 4.5,
      distanceMeters: 600,
    ),
    FoodItemApi(
      id: 'combo_set_crispy',
      name: 'Combo Set Chicken Crispy',
      price: 22.0,
      imageAsset: 'assets/food/rm20_30/set_combo_muiz_hot_chicken.jpg',
      vendorName: 'Muiz Hot Chicken',
      lat: 3.1678,
      lng: 101.6960,
      tags: ['malaysian', 'chicken', 'premium'],
      description:
          'Lamb chop and grilled lamb is a Western-style dish made from lamb meat '
          'that is seasoned and cooked on a grill or pan until tender and juicy.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'spaghetti_bolognese',
      name: 'Spaghetti Bolognese',
      price: 14.2,
      imageAsset: 'assets/food/rm10_20/spaghetti_bolognese.jpeg',
      vendorName: 'Hungry Western',
      lat: 3.1715,
      lng: 101.6948,
      tags: ['western', 'pasta'],
      description:
          'Spaghetti Bolognese is a classic Italian pasta dish made with spaghetti '
          'noodles and a rich meat-based tomato sauce.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'cupcake_bread',
      name: 'Cupcake and Bread',
      price: 5.0,
      imageAsset: 'assets/food/rm10_20/zuss_bread.jpeg',
      vendorName: 'ZUS Coffee',
      lat: 3.1690,
      lng: 101.6980,
      tags: ['bread', 'dessert'],
      description:
          'At ZUS Coffee, the cupcakes and desserts are usually part of their '
          'cakes, pastries, and healthy snacks menu.',
      rating: 4.5,
      distanceMeters: 500,
    ),
    FoodItemApi(
      id: 'iced_buttercream_latte',
      name: 'Buttercream Latte',
      price: 12.9,
      imageAsset: 'assets/food/rm10_20/iced_buttercream_latte.jpeg',
      vendorName: 'ZUS Coffee',
      lat: 3.1690,
      lng: 101.6980,
      tags: ['drinks', 'coffee'],
      description:
          'ZUS Coffee Buttercream Latte is a creamy coffee drink that blends '
          'espresso with milk and a rich buttercream-style sweetness.',
      rating: 4.5,
      distanceMeters: 500,
    ),
    FoodItemApi(
      id: 'coffee_latte_zus',
      name: 'Coffee Latte',
      price: 9.2,
      imageAsset: 'assets/food/rm1_10/coffee_latte_zus.jpeg',
      vendorName: 'ZUS Coffee',
      lat: 3.1690,
      lng: 101.6980,
      tags: ['drinks', 'coffee'],
      description:
          'ZUS Coffee Café Latte is a coffee drink made with espresso and '
          'steamed milk, topped with a light milk foam.',
      rating: 4.5,
      distanceMeters: 500,
    ),
    FoodItemApi(
      id: 'naan_cheese',
      name: 'Naan Cheese',
      price: 8.0,
      imageAsset: 'assets/food/rm1_10/naan_cheese.jpeg',
      vendorName: 'Nasi Kandar LC',
      lat: 3.1702,
      lng: 101.6962,
      tags: ['bread', 'indian', 'malaysian'],
      description:
          'Cheese Naan Cheese naan is a soft and fluffy Indian flatbread filled '
          'with melted cheese inside. It is usually baked in a tandoor oven, '
          'giving it a slightly crispy outside and a warm, cheesy center.',
      rating: 4.5,
      distanceMeters: 1500,
    ),
    FoodItemApi(
      id: 'pretzel',
      name: 'Soft Pretzel',
      price: 10.5,
      imageAsset: 'assets/food/rm10_20/auntie_anne_s_soft_pretzel.jpeg',
      vendorName: 'Auntie Annes',
      lat: 3.1695,
      lng: 101.6985,
      tags: ['bread', 'dessert'],
      description:
          'Soft pretzel is a warm, doughy snack that is twisted into a knot shape '
          'and baked until golden brown, often sprinkled with coarse salt.',
      rating: 4.5,
      distanceMeters: 300,
    ),
    FoodItemApi(
      id: 'nasi_kukus',
      name: 'Nasi Kukus Ayam Berempah',
      price: 9.0,
      imageAsset: 'assets/food/rm1_10/nasi_kukus.jpeg',
      vendorName: 'Nasi Kukus',
      lat: 3.1690,
      lng: 101.6970,
      tags: ['malaysian', 'rice', 'chicken'],
      description:
          'Nasi kukus ayam berempah is a popular Malaysian dish made with steamed '
          'rice and spicy fried chicken coated in aromatic spices.',
      rating: 4.5,
      distanceMeters: 1000,
    ),
    FoodItemApi(
      id: 'nasi_ayam',
      name: 'Nasi Ayam',
      price: 12.9,
      imageAsset: 'assets/food/rm1_10/nasi_berlauk.jpg',
      vendorName: 'Chicken Rice Shop',
      lat: 3.1695,
      lng: 101.6965,
      tags: ['malaysian', 'rice', 'chicken'],
      description:
          'Nasi ayam is a popular Malaysian dish made of steamed or fragrant rice '
          'served with chicken.',
      rating: 4.5,
      distanceMeters: 2500,
    ),
    FoodItemApi(
      id: 'nasi_kandar_ayam',
      name: 'Nasi Kandar Ayam',
      price: 7.9,
      imageAsset: 'assets/food/rm10_20/nasi_kandar.jpeg',
      vendorName: 'Nasi Kandar LC',
      lat: 3.1702,
      lng: 101.6962,
      tags: ['malaysian', 'rice'],
      description:
          'Nasi kandar with chicken is a famous Malaysian northern-style dish that '
          'originated from Penang, usually served with steamed rice and a variety '
          'of rich, spicy curries.',
      rating: 4.5,
      distanceMeters: 1500,
    ),
    FoodItemApi(
      id: 'char_kuey_teow',
      name: 'Char Kway Teow',
      price: 10.5,
      imageAsset: 'assets/food/rm10_20/char_kuey_teow.jpeg',
      vendorName: 'Warung Che Senah',
      lat: 3.1690,
      lng: 101.6970,
      tags: ['malaysian', 'noodles'],
      description:
          'Char kway teow is a popular stir-fried noodle dish made with flat rice '
          'noodles cooked over high heat in a wok.',
      rating: 4.5,
      distanceMeters: 800,
    ),
  ];
}
