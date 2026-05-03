import 'package:flutter/material.dart';

class BookingReviewPage extends StatefulWidget {
  final Map<String, dynamic> kos;

  const BookingReviewPage({super.key, required this.kos});

  @override
  State<BookingReviewPage> createState() => _BookingReviewPageState();
}

class _BookingReviewPageState extends State<BookingReviewPage> {
  // Data dummy untuk form (bisa diintegrasikan dengan controller nantinya)
  String startDate = "10/01/2024";
  String duration = "12 Months";

  @override
  Widget build(BuildContext context) {
    // Ambil harga dari database, default ke 0 jika null
    final int monthlyRent = widget.kos['harga_per_bulan'] ?? 0;
    const int securityDeposit = 1000000;
    const int serviceFee = 150000;
    final int totalDue = monthlyRent + securityDeposit + serviceFee;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage('https://ui-avatars.com/api/?name=User'),
            ),
            SizedBox(width: 10),
            Text("Kos Sanctuary", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: Colors.black)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProgressHeader(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader("Booking Period", "Best Value"),
                  _buildInputCard(Icons.calendar_month_outlined, "START DATE", startDate),
                  const SizedBox(height: 15),
                  _buildInputCard(Icons.access_time, "DURATION", duration, hasDropdown: true),

                  const SizedBox(height: 30),
                  const Text("Occupant Details", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  _buildLabel("Full Legal Name"),
                  _buildTextField("e.g. Julian Anderson"),

                  const SizedBox(height: 20),
                  _buildLabel("ID Verification"),
                  _buildUploadCard(),

                  const SizedBox(height: 30),
                  _buildPaymentSummary(monthlyRent, securityDeposit, serviceFee, totalDue),

                  const SizedBox(height: 30),
                  _buildConfirmButton(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("STEP 2 OF 3: DETAILS", style: TextStyle(color: Colors.blue[900], fontSize: 12, fontWeight: FontWeight.bold)),
              Text("65% Complete", style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 0.65,
              backgroundColor: Colors.grey[200],
              color: Colors.blue[700],
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String badge) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(color: Colors.orange[100], borderRadius: BorderRadius.circular(20)),
          child: Text(badge, style: const TextStyle(color: Colors.orange, fontSize: 10, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildInputCard(IconData icon, String label, String value, {bool hasDropdown = false}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(icon, color: Colors.blue[800], size: 22),
              const SizedBox(width: 15),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const Spacer(),
              Icon(hasDropdown ? Icons.keyboard_arrow_down : Icons.calendar_today_outlined, color: Colors.black, size: 18),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }

  Widget _buildTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF1F3F5),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildUploadCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3), style: BorderStyle.none), // Bisa gunakan DottedBorder package
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.blue[100], shape: BoxShape.circle),
            child: Icon(Icons.file_upload_outlined, color: Colors.blue[900]),
          ),
          const SizedBox(height: 10),
          const Text("Upload ID Photo", style: TextStyle(fontWeight: FontWeight.bold)),
          Text("JPEG, PNG or PDF (Max 5MB)", style: TextStyle(color: Colors.grey[600], fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildPaymentSummary(int rent, int deposit, int fee, int total) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFE9ECEF).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Payment Summary", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _summaryRow("Monthly Rent", "Rp ${rent.toString()}"),
          _summaryRow("Security Deposit", "Rp ${deposit.toString()}"),
          _summaryRow("Service Fee", "Rp ${fee.toString()}"),
          const Divider(height: 30),
          const Text("TOTAL DUE NOW", style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Rp ${total.toString()}", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF004AAD))),
              Icon(Icons.check_circle, color: Colors.orange[800], size: 28),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[700], fontSize: 16)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildConfirmButton() {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0D6EFD),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Confirm Booking", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(width: 10),
            Icon(Icons.arrow_forward, color: Colors.white),
          ],
        ),
      ),
    );
  }
}