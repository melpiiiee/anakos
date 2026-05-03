import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'views/login_page.dart';

void main() async {
  // Pastikan binding Flutter sudah siap
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi koneksi ke database Supabase
  await Supabase.initialize(
    url: 'https://ffnvvjrplzelbyqxkjrh.supabase.co',
    anonKey: 'sb_publishable_TnpiSt6ZO5JeW55VWIBXNg_9OsesLeV',
  );

  runApp(const AnakosApp());
}

class AnakosApp extends StatelessWidget {
  const AnakosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ANAKOS',
      debugShowCheckedModeBanner: false,
      // Mengikuti desain Modern/Cyber-Minimalist sesuai proposal
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFC0CB),
          primary: const Color(0xFFFFC0CB),
          brightness: Brightness.light,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Instance client Supabase untuk query data
  final supabase = Supabase.instance.client;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "ANAKOS",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home_work_rounded, size: 80, color: Colors.pink),
            const SizedBox(height: 20),
            const Text(
              "Selamat Datang di ANAKOS",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Cari hunian kos yang akurat dan real-time langsung dari smartphone kamu.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke fitur pencarian atau login nanti
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Koneksi Supabase Berhasil!")),
                );
              },
              child: const Text("Mulai Cari Kos"),
            ),
          ],
        ),
      ),
    );
  }
}