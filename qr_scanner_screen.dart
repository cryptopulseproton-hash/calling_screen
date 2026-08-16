import 'package:flutter/material.dart';

class QRScannerScreen extends StatelessWidget {
  const QRScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // এখানে আপনার ফোনের নিজস্ব ইউনিক P2P আইডি বা আইপি অ্যাড্রেস থাকবে
    String myLocalP2PId = "p2p-mesh-secure-id-99x77b"; 

    return Scaffold(
      appBar: AppBar(
        title: const Text('🔒 P2P Connect Scanner', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF162534),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "আপনার বন্ধুকে সরাসরি কানেক্ট করতে নিচের QR কোডটি স্ক্যান করতে বলুন অথবা বন্ধুর QR কোডটি আপনি স্ক্যান করুন।",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 40),
            
            // কিউআর কোড ডিসপ্লে এরিয়া (প্রিমিয়াম বক্স ডিজাইন)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.purpleAccent.withOpacity(0.3), blurRadius: 20, spreadRadius: 5)
                ],
              ),
              child: const Icon(
                Icons.qr_code_2, // আমরা প্লাগইন ব্যবহার করে এটিকে আসল QR কোড বানাবো
                size: 220,
                color: Color(0xFF0F1A24),
              ),
            ),
            const SizedBox(height: 20),
            
            Text(
              "আপনার ইউনিক আইডি: $myLocalP2PId",
              style: const TextStyle(color: Colors.white38, fontSize: 12),
            ),
            const SizedBox(height: 50),
            
            // ক্যামেরা দিয়ে স্ক্যান করার বাটন
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.camera_alt, color: Colors.white),
                label: const Text("বন্ধুর QR কোড স্ক্যান করুন", style: TextStyle(color: Colors.white, fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purpleAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () {
                  // এখানে ক্যামেরা অন হয়ে স্ক্যান করার লজিক ট্রিপ হবে
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
