import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class DataDummy {
  // --- ASET GAMBAR (Placeholder Unsplash) ---
  static const String imgBatik =
      "https://images.unsplash.com/photo-1596464716127-f2a82984de30?auto=format&fit=crop&w=800&q=80";
  static const String imgKuliner =
      "https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?auto=format&fit=crop&w=800&q=80";
  static const String imgAgro =
      "https://images.unsplash.com/photo-1464226184884-fa280b87c399?auto=format&fit=crop&w=800&q=80";
  static const String imgKriya =
      "https://images.unsplash.com/photo-1590874103328-eac38a683ce7?auto=format&fit=crop&w=800&q=80";
  static const String imgFashion =
      "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=800&q=80";
  static const String imgJasa =
      "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=800&q=80";
  static const String imgElektronik =
      "https://images.unsplash.com/photo-1510557880182-3a935d5f1d2f?auto=format&fit=crop&w=800&q=80";
  // --- BANNER CAROUSEL ---
  static final List<Map<String, String>> banners = [
    {
      "title": "Pekan Batik Pace",
      "subtitle": "Diskon 50% Produk Fashion",
      "image": imgBatik,
    },
    {
      "title": "Festival Kuliner",
      "subtitle": "Cicipi Sale Pisang Terbaik",
      "image": imgKuliner,
    },
    {"title": "Panen Raya", "subtitle": "Kopi Asli Nawangan", "image": imgAgro},
    {
      "title": "Festival Kriya",
      "subtitle": "Kerajinan Tangan Lokal",
      "image": imgKriya,
    },
  ];

  // --- KATEGORI ---
  static final List<Map<String, dynamic>> categories = [
    {"label": "Kuliner", "icon": Icons.restaurant_menu},
    {"label": "Fashion", "icon": Icons.checkroom},
    {"label": "Kriya", "icon": Icons.brush},
    {"label": "Agro", "icon": Icons.agriculture},
    {"label": "Jasa", "icon": Icons.handyman},
    {"label": "Wisata", "icon": Icons.map},
    {"label": "Elektronik", "icon": Icons.electrical_services},
    {"label": "Kesehatan", "icon": Icons.health_and_safety},
    {"label": "Otomotif", "icon": Icons.directions_car},
    {"label": "Hiburan", "icon": Icons.movie},
    {"label": "Edukasi", "icon": Icons.school},
    {"label": "Properti", "icon": Icons.home},
    {"label": "Olahraga", "icon": Icons.sports_soccer},
    {"label": "Teknologi", "icon": Icons.computer},
    {"label": "Pertanian", "icon": Icons.grass},
    {"label": "Perikanan", "icon": Icons.iso},
    {"label": "Transportasi", "icon": Icons.directions_bus},
    {"label": "Event Organizer", "icon": Icons.event},
    {"label": "Fotografi", "icon": Icons.camera_alt},
    {"label": "Konsultasi", "icon": Icons.support_agent},
    {"label": "Lainnya", "icon": Icons.more_horiz},
  ];

  // --- TIPS HARIAN (Splash Screen) ---
  static const List<String> tips = [
    "Tips: Foto produk yang terang meningkatkan penjualan 40%.",
    "Info: NIB adalah langkah awal usaha Anda diakui negara.",
    "Tips: Balas chat pelanggan dengan ramah untuk rating bintang 5.",
    "Info: Manfaatkan media sosial untuk promosi gratis.",
    "Tips: Gunakan kemasan ramah lingkungan untuk menarik pelanggan.",
    "Info: Ikuti pelatihan UKM untuk tingkatkan skill bisnis Anda.",
    "Tips: Tampilkan testimoni pelanggan di toko online Anda.",
    "Info: Pantau tren pasar untuk inovasi produk baru.",
    "Tips: Jaga kualitas produk untuk pelanggan yang loyal.",
  ];

  // --- DATA PRODUK LENGKAP (Detail Product Screen) ---
  static final List<Map<String, dynamic>> products = [
    {
      "id": "1",
      "name": "Sale Pisang Manis Bu Susi",
      "shop": "Toko Oleh-oleh Bu Susi",
      "price": "Rp 15.000",
      "image": imgKuliner,
      "category": "Kuliner",
      "rating": 4.8,
      "reviews": "1.2k",
      "desc":
          "Sale pisang khas Pacitan yang dibuat dari pisang awak pilihan. Manis alami tanpa pemanis buatan. Digoreng dengan tepung beras renyah.",
      "location": "Jl. Punung-Goa Gong No. 12, Donorojo",
      "distance": "3.2 km",
      "openHours": "08:00 - 21:00",
      "isOpen": true,
      "stock": "Tersedia",
      "gallery": [
        "https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?auto=format&fit=crop&w=800&q=80",
        "https://images.unsplash.com/photo-1528751012705-46a4e8a63398?auto=format&fit=crop&w=800&q=80",
        "https://images.unsplash.com/photo-1623341214823-6746231c5906?auto=format&fit=crop&w=800&q=80",
      ],
      "socials": {
        "wa": "08123456789",
        "ig": "@salesusipacitan",
        "web": "www.salesusi.com",
      },
    },
    {
      "id": "2",
      "name": "Kopi Asli Nawangan",
      "shop": "Kopi Prigel",
      "price": "Rp 45.000",
      "image": imgAgro,
      "category": "Agro",
      "rating": 4.9,
      "reviews": "850",
      "desc":
          "Biji kopi robusta pilihan dari dataran tinggi Nawangan. Di-roast dengan tingkat medium dark menghasilkan aroma coklat yang kuat.",
      "location": "Desa Tokawi, Kec. Nawangan",
      "distance": "15 km",
      "openHours": "09:00 - 17:00",
      "isOpen": false,
      "stock": "Terbatas",
      "gallery": [
        "https://images.unsplash.com/photo-1497935586351-b67a49e012bf?auto=format&fit=crop&w=800&q=80",
        "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=800&q=80",
      ],
      "socials": {"wa": "08567891234", "ig": "@kopinawangan", "web": ""},
    },
    {
      "id": "3",
      "name": "Batik Tulis Motif Pace",
      "shop": "Batik Arum Pacitan",
      "price": "Rp 150.000",
      "image": imgBatik,
      "category": "Fashion",
      "rating": 4.7,
      "reviews": "500+",
      "desc":
          "Kain batik tulis asli dengan motif Pace (Mengkudu) khas Pacitan. Bahan katun primisima yang adem dan warna tidak mudah luntur.",
      "location": "Jl. Ahmad Yani No. 45, Pacitan Kota",
      "distance": "1.5 km",
      "openHours": "08:00 - 20:00",
      "isOpen": true,
      "stock": "Pre-Order",
      "gallery": [
        "https://images.unsplash.com/photo-1596464716127-f2a82984de30?auto=format&fit=crop&w=800&q=80",
        "https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=800&q=80",
      ],
      "socials": {
        "wa": "081122334455",
        "ig": "@batikarum",
        "web": "www.batikarum.com",
      },
    },
    {
      "id": "4",
      "name": "Tas Anyam Pandan Laut",
      "shop": "Kriya Mandiri",
      "price": "Rp 75.000",
      "image": imgKriya,
      "category": "Kriya",
      "rating": 4.5,
      "reviews": "230",
      "desc":
          "Tas ramah lingkungan dari anyaman daun pandan laut. Kuat, modis, dan cocok untuk belanja atau jalan-jalan.",
      "location": "Kec. Pringkuku",
      "distance": "8 km",
      "openHours": "08:00 - 16:00",
      "isOpen": true,
      "stock": "Tersedia",
      "gallery": [
        "https://images.unsplash.com/photo-1590874103328-eac38a683ce7?auto=format&fit=crop&w=800&q=80",
        "https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=800&q=80",
      ],
      "socials": {"wa": "089988776655", "ig": "@kriyamandiri", "web": ""},
    },
    {
      "id": "5",
      "name": "Pakaian Anak Batik Pacitan",
      "shop": "Fashion Anak Ceria",
      "price": "Rp 60.000-220.000",
      "image": imgFashion,
      "category": "Fashion",
      "rating": 4.6,
      "reviews": "400",
      "desc":
          "Pakaian anak dengan motif batik Pacitan yang lucu dan nyaman dipakai. Bahan katun lembut cocok untuk kulit sensitif anak.",
      "location": "Jl. Raya Pacitan-No. 78, Pacitan",
      "distance": "2 km",
      "openHours": "09:00 - 18:00",
      "isOpen": false,
      "stock": "Tersedia",
      "gallery": [
        "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=800&q=80",
        "https://images.unsplash.com/photo-1520975691911-7f3b8f3f4b2f?auto=format&fit=crop&w=800&q=80",
      ],
      "socials": {
        "wa": "082233445566",
        "ig": "@fashionanakceria",
        "web": "www.fashionanakceria.com",
      },
    },
    {
      "id": "6",
      "name": "Kue Kering Khas Pacitan",
      "shop": "Kue Kering Jaya",
      "price": "Rp 25.000",
      "image": imgKuliner,
      "category": "Kuliner",
      "rating": 4.8,
      "reviews": "1200+",
      "desc":
          "Kue kering tradisional Pacitan dengan resep turun-temurun. Cocok untuk camilan atau hadiah.",
      "location": "Jl. Raya Pacitan-No. 78, Pacitan",
      "distance": "2 km",
      "openHours": "08:00 - 17:00",
      "isOpen": true,
      "stock": "Tersedia",
      "gallery": [imgKuliner, imgKuliner],
      "socials": {"wa": "+6281234567890", "ig": "@kuekeringjaya", "web": ""},
    },
    {
      "id": "7",
      "name": "Kerajinan Gerabah Seni",
      "shop": "Gerabah Seni Pacitan",
      "price": "Rp 30.000 - 200.000",
      "image": imgKriya,
      "category": "Kriya",
      "rating": 4.4,
      "reviews": "300",
      "desc":
          "Kerajinan gerabah unik dari tanah liat pilihan. Cocok untuk dekorasi rumah atau hadiah spesial.",
      "location": "Desa Tanjungsari, Pacitan",
      "distance": "12 km",
      "openHours": "09:00 - 16:00",
      "isOpen": true,
      "stock": "Tersedia",
      "gallery": [imgKriya, imgKriya],
      "socials": {
        "wa": "+6289876543210",
        "ig": "@gerabahsenipacitan",
        "web": "",
      },
    },
    {
      "id": "7",
      "name": "Kerajinan Gerabah Seni",
      "shop": "Gerabah Seni Pacitan",
      "price": "Rp 30.000 - 200.000",
      "image": imgKriya,
      "category": "Kriya",
      "rating": 4.4,
      "reviews": "300",
      "desc":
          "Kerajinan gerabah unik dari tanah liat pilihan. Cocok untuk dekorasi rumah atau hadiah spesial.",
      "location": "Desa Tanjungsari, Pacitan",
      "distance": "12 km",
      "openHours": "09:00 - 16:00",
      "isOpen": true,
      "stock": "Tersedia",
      "gallery": [imgKriya, imgKriya],
      "socials": {
        "wa": "+6289876543210",
        "ig": "@gerabahsenipacitan",
        "web": "",
      },
    },
    {
      "id": "8",
      "name": "Jasa Desain Grafis",
      "shop": "Desain Kreatif",
      "price": "Rp 100.000 - 500.000",
      "image": imgJasa,
      "category": "Jasa",
      "rating": 4.7,
      "reviews": "250",
      "desc":
          "Layanan desain grafis profesional untuk branding, poster, dan media digital.",
      "location": "Kota Pacitan",
      "distance": "<1 km",
      "openHours": "10:00 - 18:00",
      "isOpen": true,
      "stock": "Tersedia",
      "gallery": [imgJasa, imgJasa],
      "socials": {"wa": "+6287654321987", "ig": "@desainkreatif", "web": ""},
    },
  ];

  // --- NOTIFIKASI DUMMY ---
  static final List<Map<String, String>> notifications = [
    {
      "title": "Pesanan Diterima",
      "body": "Pesanan Anda sedang diproses.",
      "time": "Baru saja",
      "type": "order",
    },
    {
      "title": "Promo Spesial!",
      "body": "Diskon 20% untuk semua produk fashion.",
      "time": "1 jam lalu",
      "type": "promo",
    },
    {
      "title": "Info Penting",
      "body": "NIB kini bisa diajukan secara online.",
      "time": "Kemarin",
      "type": "info",
    },
  ];

  // --- DIREKTORI UMKM (List Lengkap dengan Lokasi AREA KOTA Pacitan, Jawa Timur) ---
  static final List<Map<String, dynamic>> umkmDirectory = [
    {
      "name": "Batik Tulis Arum",
      "owner": "Ibu Hartini",
      "category": "Fashion",
      "address": "Jl. Ahmad Yani No. 45, Pacitan",
      "contact": "0812-3456-7890",
      "rating": 4.8,
      "products": ["Kain Batik", "Kemeja", "Selendang"],
      "image": imgBatik,
      "verified": true,
      "locationCoords": const LatLng(
        -8.205777,
        111.097005,
      ), // Koordinat Pacitan
    },
    {
      "name": "Sari Rasa Pacitan",
      "owner": "Pak Budi",
      "category": "Kuliner",
      "address": "Jl. Gatot Subroto, Baleharjo",
      "contact": "0812-9876-5432",
      "rating": 4.6,
      "products": ["Tahu Tuna", "Otak-otak", "Bakso Ikan"],
      "image":
          "https://images.unsplash.com/photo-1596910547037-846b1980329f?auto=format&fit=crop&w=800&q=80",
      "verified": true,
      "locationCoords": const LatLng(-8.199000, 111.105000),
    },
    {
      "name": "Mebel Jati Berkah",
      "owner": "Pak Slamet",
      "category": "Kriya",
      "address": "Desa Sirnoboyo, Pacitan",
      "contact": "0856-7890-1234",
      "rating": 4.9,
      "products": ["Lemari Jati", "Meja Ukir", "Pintu Gebyok"],
      "image":
          "https://images.unsplash.com/photo-1611486212557-88be5ff6f941?auto=format&fit=crop&w=800&q=80",
      "verified": true,
      "locationCoords": const LatLng(-8.190000, 111.090000),
    },
    {
      "name": "Gula Jawa Organik",
      "owner": "Bu Yati",
      "category": "Agro",
      "address": "Kec. Nawangan",
      "contact": "0813-4567-8901",
      "rating": 4.7,
      "products": ["Gula Semut", "Gula Batok", "Sirup Nira"],
      "image": imgAgro,
      "verified": true,
      "locationCoords": const LatLng(-8.150000, 111.150000), // Nawangan
    },
    {
      "name": "Kopi Prigel",
      "owner": "Pak Agus",
      "category": "Agro",
      "address": "Desa Tokawi, Kec. Nawangan",
      "contact": "0857-1234-5678",
      "rating": 4.9,
      "products": ["Kopi Robusta", "Kopi Luwak", "Kopi Bubuk"],
      "image":
          "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=800&q=80",
      "verified": true,
      "locationCoords": const LatLng(-8.145000, 111.155000),
    },
    {
      "name": "Oleh-oleh Bu Susi",
      "owner": "Ibu Susi",
      "category": "Kuliner",
      "address": "Jl. Punung-Goa Gong No. 12, Donorojo",
      "contact": "0812-2345-6789",
      "rating": 4.8,
      "products": ["Sale Pisang", "Kue Kering", "Keripik Tempe"],
      "image":
          "https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?auto=format&fit=crop&w=800&q=80",
      "verified": true,
      "locationCoords": const LatLng(-8.250000, 111.200000), // Donorojo
    },
    {
      "name": "Kriya Mandiri",
      "owner": "Bu Lina",
      "category": "Kriya",
      "address": "Kec. Pringkuku",
      "contact": "0821-3456-7890",
      "rating": 4.5,
      "products": ["Tas Anyam", "Topi Pandan", "Dekorasi Rumah"],
      "image": imgKriya,
      "verified": true,
      "locationCoords": const LatLng(-8.300000, 111.050000),
    },
  ];

  // --- GALERI KREATIF (Creative Gallery) ---
  static final List<Map<String, dynamic>> creativeGallery = [
    {
      "type": "Foto",
      "title": "Pembuatan Kerajinan Anyaman",
      "creator": "Kriya Mandiri",
      "image":
          "https://images.unsplash.com/photo-1590874103328-eac38a683ce7?auto=format&fit=crop&w=800&q=80",
      "likes": "980",
      "social": "@kriyamandiri",
    },
    {
      "type": "Foto",
      "title": "Proses Mencanting Batik",
      "creator": "Batik Arum",
      "image":
          "https://images.unsplash.com/photo-1628151016020-6d3b45151523?auto=format&fit=crop&w=800&q=80",
      "likes": "1.2k",
      "social": "@batikarum",
    },
    {
      "type": "Video",
      "title": "Panen Raya Kopi Nawangan",
      "creator": "Kopi Prigel",
      "image":
          "https://images.unsplash.com/photo-1447933601403-0c6688de566e?auto=format&fit=crop&w=800&q=80",
      "likes": "850",
      "social": "@kopinawangan",
    },
    {
      "type": "Portofolio",
      "title": "Koleksi Tas Anyam 2025",
      "creator": "Kriya Mandiri",
      "image": imgKriya,
      "likes": "2.1k",
      "social": "@kriyamandiri",
    },
    {
      "type": "Foto",
      "title": "Golden Hour di Sentra Gerabah",
      "creator": "Gerabah Seni",
      "image":
          "https://images.unsplash.com/photo-1493106641515-6b5631de4bb9?auto=format&fit=crop&w=800&q=80",
      "likes": "560",
      "social": "@gerabahpacitan",
    },
    {
      "type": "Video",
      "title": "Filosofi Sale Pisang",
      "creator": "Bu Susi",
      "image": imgKuliner,
      "likes": "3.4k",
      "social": "@salesusi",
    },
    {
      "type": "Portofolio",
      "title": "Desain Motif Batik Modern",
      "creator": "Dewi Sartika",
      "image":
          "https://images.unsplash.com/photo-1504198453319-5ce911bafcde?auto=format&fit=crop&w=800&q=80",
      "likes": "1.8k",
      "social": "@dewisartika",
    },
    {
      "type": "Foto",
      "title": "Workshop Anyaman Pandan Laut",
      "creator": "Kriya Mandiri",
      "image":
          "https://images.unsplash.com/photo-1580910051073-6f6f5f6f5f6f?auto=format&fit=crop&w=800&q=80",
      "likes": "720",
      "social": "@kriyamandiri",
    },
    {
      "type": "Video",
      "title": "Proses Pengolahan Kopi",
      "creator": "Kopi Prigel",
      "image":
          "https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=800&q=80",
      "likes": "1.1k",
      "social": "@kopinawangan",
    },
  ];
}
