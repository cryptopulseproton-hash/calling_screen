import 'package:flutter/material.dart';
import 'calling_screen.dart';
import 'chat_screen.dart'; // চ্যাট স্ক্রিন লিংক করা হলো
import 'qr_scanner_screen.dart'; // কিউআর স্ক্রিন লিংক করা হলো

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🛡️ P2P Mesh', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5)),
        backgroundColor: const Color(0xFF162534),
        elevation: 0,
        actions: [
          // 🔍 এখানে চাপ দিলে এখন সরাসরি QR স্ক্যানার পেজে নিয়ে যাবে
          IconButton(
            icon: const Icon(Icons.qr_code_scanner, color: Colors.purpleAccent), 
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const QRScannerScreen()),
              );
            },
          ), 
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // ইনস্টাগ্রাম স্টাইল স্টোরি/অ্যাক্টিভ পিয়ারস বার
          Container(
            height: 105,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 6,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 27,
                        backgroundColor: Colors.purpleAccent,
                        child: CircleAvatar(
                          radius: 25,
                          backgroundImage: NetworkImage('https://pravatar.cc{index + 10}'),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('User ${index + 1}', style: const TextStyle(fontSize: 11, color: Colors.white70)),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(color: Colors.white10, height: 1),

          // হোয়াটসঅ্যাপ স্টাইল ক্লিন চ্যাট লিস্ট
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                String name = 'গ্লোবাল ইউজার $index';
                String img = 'https://pravatar.cc{index + 20}';
                return ListTile(
                  leading: CircleAvatar(backgroundImage: NetworkImage(img)),
                  title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('🔒 End-to-End Encrypted', style: TextStyle(color: Colors.greenAccent, fontSize: 11)),
                  
                  // 💬 চ্যাট লিস্টের ওপর চাপ দিলে সরাসরি মেসেজ করার স্ক্রিন ওপেন হবে
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatScreen(userName: name, userImage: img),
                      ),
                    );
                  },
                  
                  // 📞 ভিডিও আইকনে চাপ দিলে কলিং স্ক্রিন ওপেন হবে
                  trailing: IconButton(
                    icon: const Icon(Icons.videocam, color: Colors.purpleAccent),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CallingScreen(userName: name, userImage: img, isVideoCall: true),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          // 🔒 গুগল নন-পার্সোনালাইজড ব্যানার অ্যাড প্লেসহোল্ডার
          Container(
            width: double.infinity,
            height: 55,
            color: const Color(0xFF162534),
            alignment: Alignment.center,
            child: const Text(
              '🔒 [গুগল ব্যানার বিজ্ঞাপন - আপনার ডাটা সম্পূর্ণ নিরাপদ]',
              style: TextStyle(color: Colors.white38, fontSize: 11, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
