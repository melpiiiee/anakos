import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'detail_kos_page.dart'; // Pastikan import file detail yang baru dibuat

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final supabase = Supabase.instance.client;
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _allKos = [];
  List<dynamic> _filteredKos = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchKosData();
  }

  Future<void> _fetchKosData() async {
    try {
      // Mengambil data dari tabel 'kos'
      final data = await supabase.from('kos').select();
      if (mounted) {
        setState(() {
          _allKos = data;
          _filteredKos = data;
          _isLoading = false;
        });
      }
    } catch (e) {
      log("Error fetching data: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _searchKos(String query) {
    setState(() {
      _filteredKos = _allKos
          .where((kos) =>
      kos['nama_kos'].toString().toLowerCase().contains(query.toLowerCase()) ||
          kos['alamat'].toString().toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _fetchKosData, // Swipe down untuk refresh data
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),
                _buildHeader(),
                const SizedBox(height: 25),
                _buildSearchBar(),
                const SizedBox(height: 20),
                _buildCategories(),
                const SizedBox(height: 25),
                _buildSectionTitle("Featured Sanctuaries", true),
                _buildFeaturedList(),
                const SizedBox(height: 25),
                _buildSectionTitle("Available Near You", false),
                _isLoading
                    ? const Padding(
                  padding: EdgeInsets.all(50.0),
                  child: Center(child: CircularProgressIndicator()),
                )
                    : _buildVerticalList(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.brown[800],
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- Widget Helper ---

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome back,", style: TextStyle(color: Colors.grey, fontSize: 12)),
            Text("Kos Sanctuary", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        GestureDetector(
          onTap: () {
            // Bisa tambahkan navigasi ke Profile
          },
          child: const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage('https://ui-avatars.com/api/?name=User&background=random'),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Find your perfect\narchitectural sanctuary.",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.2),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
            ],
          ),
          child: TextField(
            controller: _searchController,
            onChanged: _searchKos,
            decoration: InputDecoration(
              hintText: "Search by area, campus, or...",
              border: InputBorder.none,
              icon: const Icon(Icons.search, color: Colors.grey),
              suffixIcon: IconButton(
                icon: const Icon(Icons.tune, color: Color(0xFF004AAD), size: 20),
                onPressed: () {}, // Filter dialog
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    List<String> cats = ["All Properties", "Near Campus", "Exclusive"];
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        itemBuilder: (context, i) => Padding(
          padding: const EdgeInsets.only(right: 10),
          child: ChoiceChip(
            label: Text(cats[i]),
            selected: i == 0,
            selectedColor: const Color(0xFF004AAD),
            labelStyle: TextStyle(color: i == 0 ? Colors.white : Colors.black),
            onSelected: (val) {},
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool showViewAll) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          if (showViewAll)
            TextButton(
              onPressed: () {},
              child: Text("View all", style: TextStyle(color: Colors.blue[800], fontSize: 12)),
            ),
        ],
      ),
    );
  }

  Widget _buildFeaturedList() {
    return SizedBox(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _featuredCard("The Zenith Studio", "2 min to Central Campus", "https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?q=80&w=1000"),
          _featuredCard("Aura Suites", "Downtown", "https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?q=80&w=1000"),
        ],
      ),
    );
  }

  Widget _featuredCard(String title, String subtitle, String img) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover),
      ),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withValues(alpha: 0.8), Colors.transparent],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildVerticalList() {
    if (_filteredKos.isEmpty) {
      return const Center(child: Text("No properties found."));
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _filteredKos.length,
      itemBuilder: (context, index) {
        final item = _filteredKos[index];
        return GestureDetector(
          onTap: () {
            // NAVIGASI KE DETAIL DINAMIS
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DetailKosPage(kos: item)),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.network(
                    item['foto_utama'] ?? 'https://images.unsplash.com/photo-1554995207-c18c203602cb',
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['nama_kos'] ?? 'Unknown', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text(item['alamat'] ?? 'No address', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "IDR ${item['harga_per_bulan'] ?? '0'}/mo",
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF004AAD)),
                          ),
                          const Row(
                            children: [
                              Icon(Icons.star, size: 14, color: Colors.amber),
                              Text(" 4.9", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF004AAD),
      unselectedItemColor: Colors.grey,
      currentIndex: 0,
      onTap: (index) {
        if (index == 1) Navigator.pop(context);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.search), label: "EXPLORE"),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "BOOKINGS"),
        BottomNavigationBarItem(icon: Icon(Icons.payments_outlined), label: "PAYMENTS"),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "SAVED"),
      ],
    );
  }
}