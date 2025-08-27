import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home:  MyApp(), debugShowCheckedModeBanner: false));
}

class  MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          SizedBox(height: 16),
          // Card profile + quick icons
          Card(
            margin: EdgeInsets.symmetric(horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: Colors.pink[100],
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.pink[300],
                        backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTm47qAv2R-_zgbE4K-V9DI3G-pMqRXwhw1XQ&s"),
                        child: Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Sarah Aulia",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "ssaraaaulia@gmail.com",
                            style: TextStyle(color: Colors.grey[800]),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  // Row ikon cepat
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildQuickIcon(Icons.shopping_bag, "Pesanan"),
                      _buildQuickIcon(Icons.favorite, "Favorit"),
                      _buildQuickIcon(Icons.settings, "Pengaturan"),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 40),
          // Menu vertikal
          Expanded(
            child: ListView(
              children: [
                _buildMenuItem(Icons.person, "Akun Saya"),
                _buildMenuItem(Icons.location_on, "Alamat"),
                _buildMenuItem(Icons.payment, "Pembayaran"),
                _buildMenuItem(Icons.history, "Riwayat Pesanan"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickIcon(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          
          backgroundColor: Colors.pink[300],
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 4),
        Text(label),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.pink[200],
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
