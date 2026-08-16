import 'package:flutter/material.dart';

class CallingScreen extends StatelessWidget {
  final String userName;
  final String userImage;
  final bool isVideoCall;

  const CallingScreen({
    super.key, 
    required this.userName, 
    required this.userImage, 
    this.isVideoCall = true
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ভিডিও ব্যাকগ্রাউন্ড
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F1A24), Color(0xFF162534)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // ইউজার ইনফো
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Column(
                  children: [
                    CircleAvatar(radius: 55, backgroundImage: NetworkImage(userImage)),
                    const SizedBox(height: 16),
                    Text(userName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 8),
                    const Text("🔒 Direct Serverless Connecting...", style: TextStyle(fontSize: 13, color: Colors.greenAccent)),
                  ],
                ),
              ),
            ),
          ),

          // কল কন্ট্রোল বাটন
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.bottom(60),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.white10,
                    child: IconButton(icon: const Icon(Icons.mic, color: Colors.white), onPressed: () {}),
                  ),
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.redAccent,
                    child: IconButton(
                      icon: const Icon(Icons.call_end, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.white10,
                    child: IconButton(icon: Icon(isVideoCall ? Icons.videocam : Icons.volume_up, color: Colors.white), onPressed: () {}),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
