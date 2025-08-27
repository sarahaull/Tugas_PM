import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "",
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bagian Atas
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu, size: 28),
                  CircleAvatar(
                    backgroundColor: Colors.grey[300],
                    child: const Icon(Icons.person, color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Kotak Pencarian
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.grey),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Cari Produk",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                "Menu",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              // Kategori scroll horizontal
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryChip("Semua", false),
                    const SizedBox(width: 8),
                    _buildCategoryChip("Makanan Manis", true),
                    const SizedBox(width: 8),
                    _buildCategoryChip("Minuman", false),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Grid produk (kotaknya agak kecil)
              GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.80, // <- ubah ukuran kotak
                children: [
                  _buildProductCard(
                    "Macarons",
                    "\Rp 70.000 / kg",
                    Colors.pink[100]!,
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZVNbWnjepchFjDolc8ftVc3tXmRE1qho8Pg&s",
                  ),
                  _buildProductCard(
                    "Cheesecake",
                    "\Rp 70.000 / pcs",
                    Colors.yellow[100]!,
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRc8PhjeuJaxebmCBmh5mZrO4vEYOz9wGBweA&s",
                  ),
                  _buildProductCard(
                    "Cupcake",
                    "\Rp 70.000 / pcs",
                    Colors.grey[300]!,
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTq1S1PJ23pteBoMXfSW8uYNsFm2E-Zf1aIFA&s",
                  ),
                  _buildProductCard(
                    "Cookies",
                    "\Rp 70.000/ kg",
                    Colors.brown[100]!,
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTc-noyFHG4_GxKMmYVwk151xHSpLYaF_yUAw&s",
                  ),
                  _buildProductCard(
                    "Brownie",
                    "\Rp 70.000 / pcs",
                    Colors.brown[300]!,
                    "https://beyondfrosting.com/wp-content/uploads/2022/07/Cocoa-Powder-Brownies-3960.jpg",
                  ),
                  _buildProductCard(
                    "Waffle",
                    "\Rp 70.000/ pcs",
                    Colors.amber[100]!,
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7iPnpFBrVzp8w_K__ns10eGFmwPOIpsULCA&s",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildCategoryChip(String label, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? Colors.pink : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  static Widget _buildProductCard(
    String name,
    String price,
    Color bgColor,
    String imageUrl,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Icon(Icons.favorite_border, color: Colors.black),
          ),
          Expanded(
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  12,
                ), // <-- border radius foto
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 50),
                ),
              ),
            ),
          ),
          Text(
            name,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3),
          Text(
            price,
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
          const SizedBox(height: 5),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(5),
              child: const Icon(Icons.add, color: Colors.pink, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
