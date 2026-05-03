import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'explore_page.dart'; // Import halaman pencarian
import 'login_page.dart';   // Import halaman login untuk logout

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final supabase = Supabase.instance.client;
  String userName = "User";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // Mengambil data user yang sedang login secara dinamis
  void _loadUserData() {
    final user = supabase.auth.currentUser;
    if (user != null) {
      setState(() {
        // Mengambil nama dari metadata user atau email sebagai fallback
        userName = user.userMetadata?['full_name'] ?? user.email?.split('@')[0] ?? "User";
      });
    }
  }

  // Fungsi Logout
  Future<void> _handleLogout() async {
    await supabase.auth.signOut();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
                'https://ui-avatars.com/api/?name=$userName&background=random'),
          ),
        ),
        title: const Text(
          "The Sanctuary",
          style: TextStyle(color: Color(0xFF004AAD), fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: _handleLogout,
            icon: const Icon(Icons.logout, color: Colors.black54),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "WELCOME HOME",
              style: TextStyle(color: Colors.redAccent, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
            ),
            const SizedBox(height: 8),
            Text(
              "Hello, $userName.\nYour sanctuary awaits.",
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.2),
            ),

            const SizedBox(height: 30),

            // Card: Active Stay
            _buildActiveStayCard(),

            const SizedBox(height: 25),

            // Card: Upcoming Payment
            _buildPaymentCard(),

            const SizedBox(height: 30),

            const Text("Quick Actions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),

            // Grid Quick Actions
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 2.5,
              children: [
                _buildQuickAction(Icons.event_available, "EXTEND STAY"),
                _buildQuickAction(Icons.vpn_key_outlined, "DIGITAL KEY"),
                _buildQuickAction(Icons.build_outlined, "MAINTENANCE"),
                _buildQuickAction(Icons.description_outlined, "DOCUMENTS"),
              ],
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Saved Retreats", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ExplorePage()),
                    );
                  },
                  child: const Text("VIEW ALL"),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // List Horizontal Saved Retreats
            SizedBox(
              height: 250,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildSavedCard("The Concrete Monolith", "Cape Town, SA", "520", "https://images.unsplash.com/photo-1512917774080-9991f1c4c750?q=80&w=1000"),
                  _buildSavedCard("The Glass Pavilion", "Oslo, Norway", "450", "https://images.unsplash.com/photo-1518780664697-55e3ad937233?q=80&w=1000"),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- WIDGET COMPONENTS ---

  Widget _buildActiveStayCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.grey[100],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
            child: Image.network(
              'https://images.unsplash.com/photo-1542718610-a1d656d1884c?q=80&w=1000',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("The Glass Pavilion", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text("Oslo, Norway • Unit 402", style: TextStyle(color: Colors.grey)),
                Divider(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("CHECK-IN", style: TextStyle(fontSize: 10, color: Colors.grey)), Text("Oct 12, 2023", style: TextStyle(fontWeight: FontWeight.bold))]),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("CHECK-OUT", style: TextStyle(fontSize: 10, color: Colors.grey)), Text("Nov 15, 2023", style: TextStyle(fontWeight: FontWeight.bold))]),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPaymentCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("Upcoming Payment", style: TextStyle(fontWeight: FontWeight.bold)), Icon(Icons.payments_outlined, color: Colors.blue)],
          ),
          const SizedBox(height: 10),
          const Align(alignment: Alignment.centerLeft, child: Text("\$4,250.00", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold))),
          const Align(alignment: Alignment.centerLeft, child: Text("Due on November 01, 2023", style: TextStyle(color: Colors.grey, fontSize: 12))),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
            child: const Text("Pay Balance Now", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.blue[900], size: 20),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSavedCard(String title, String loc, String price, String img) {
    return Container(
      width: 250,
      margin: const EdgeInsets.only(right: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(15), child: Image.network(img, height: 150, width: 250, fit: BoxFit.cover)),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(loc, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text("\$$price/night", style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue[900],
      unselectedItemColor: Colors.grey,
      currentIndex: 1,
      onTap: (index) {
        if (index == 0) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ExplorePage()),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "EXPLORE"),
        BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "BOOKINGS"),
        BottomNavigationBarItem(icon: Icon(Icons.payments_outlined), label: "PAYMENTS"),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "SAVED"),
      ],
    );
  }
}