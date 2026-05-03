import 'package:flutter/material.dart';

class DetailKosPage extends StatelessWidget {
  final Map<String, dynamic> kos;

  const DetailKosPage({super.key, required this.kos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImageGallery(),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBadges(),
                      const SizedBox(height: 12),
                      Text(
                        kos['nama_kos'] ?? "Premium Suites",
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              kos['alamat'] ?? "Location unknown",
                              style: TextStyle(color: Colors.grey[600], fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      _buildSectionTitle("Prime Amenities"),
                      _buildAmenitiesGrid(),
                      const SizedBox(height: 30),
                      _buildSectionTitle("Description"),
                      _buildDescription(),
                      const SizedBox(height: 30),
                      _buildSectionTitle("Location"),
                      _buildMapPlaceholder(),
                      const SizedBox(height: 30),
                      _buildPricingCard(),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _buildFloatingTopBar(context),
          _buildStickyBottomBar(),
        ],
      ),
    );
  }

  Widget _buildImageGallery() {
    return SizedBox(
      height: 350,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(bottomRight: Radius.circular(30)),
                image: DecorationImage(
                  image: NetworkImage(kos['foto_utama'] ?? 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30)),
                      image: DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1502672260266-1c1ef2d93688'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          image: const DecorationImage(
                            image: NetworkImage('https://images.unsplash.com/photo-1554995207-c18c203602cb'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          "SEE ALL\nPHOTOS",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingTopBar(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            const Row(
              children: [
                CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.favorite_border, color: Colors.black)),
                SizedBox(width: 10),
                CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.share, color: Colors.black)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadges() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: Colors.orange[100], borderRadius: BorderRadius.circular(20)),
          child: const Text("PREMIUM SELECTION", style: TextStyle(color: Colors.orange, fontSize: 10, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 10),
        const Icon(Icons.star, color: Colors.orange, size: 14),
        const Text(" 4.9 (124 reviews)", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildAmenitiesGrid() {
    final amenities = [
      {'icon': Icons.wifi, 'label': 'High-speed Wi-Fi'},
      {'icon': Icons.ac_unit, 'label': 'Central AC'},
      {'icon': Icons.local_parking, 'label': 'Secure Parking'},
      {'icon': Icons.local_laundry_service, 'label': 'Laundry Service'},
      {'icon': Icons.flash_on, 'label': 'Included Utilities'},
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: amenities.map((item) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: const Color(0xFFE9F0F7), borderRadius: BorderRadius.circular(20)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(item['icon'] as IconData, size: 16, color: const Color(0xFF004AAD)),
              const SizedBox(width: 8),
              Text(item['label'] as String, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDescription() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            kos['deskripsi'] ?? "Designed with the modern professional in mind...",
            style: TextStyle(color: Colors.grey[700], height: 1.5),
          ),
          const SizedBox(height: 8),
          const Text("Read more", style: TextStyle(color: Color(0xFF004AAD), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage('https://miro.medium.com/v2/resize:fit:1400/1*qV3u7_vCpfAn_m49p8PvxQ.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Icon(Icons.location_on, color: Colors.red[700], size: 50),
      ),
    );
  }

  Widget _buildPricingCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20)],
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text("STARTING PRICE", style: TextStyle(color: Colors.grey[400], fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          Row(
            children: [
              Text("IDR ${kos['harga_per_bulan'] ?? '0'}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF004AAD))),
              const Text(" /mo", style: TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 20),
          _buildManagerTile(),
          const SizedBox(height: 20),
          _buildInfoRow(Icons.check_circle_outline, "Refundable deposit within 24h"),
          _buildInfoRow(Icons.calendar_today_outlined, "Instant confirmation"),
          _buildInfoRow(Icons.smoke_free, "Smoke-free environment"),
          const SizedBox(height: 25),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D6EFD), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
              child: const Text("Book Your Stay", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.chat_bubble_outline, color: Colors.black),
              label: const Text("Chat Owner", style: TextStyle(color: Colors.black)),
              style: OutlinedButton.styleFrom(side: BorderSide(color: Colors.grey[300]!), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildManagerTile() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15)),
      child: const Row(
        children: [
          CircleAvatar(backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=a042581f4e29026704d')),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Managed by Adri", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Verified Partner • 2y", style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 16, color: const Color(0xFF004AAD)),
          const SizedBox(width: 10),
          Text(text, style: TextStyle(color: Colors.grey[800], fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildStickyBottomBar() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("TOTAL PRICE", style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                Text("IDR ${kos['harga_per_bulan'] ?? '0'}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF004AAD))),
              ],
            ),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.chat_bubble_outline),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D6EFD),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Book Now", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}