import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:hive/hive.dart';

class P2PEngine {
  RTCPeerConnection? _peerConnection;
  RTCDataChannel? _dataChannel;
  
  // ১. ইন্টারনেটে ফায়ারওয়াল পার হয়ে সরাসরি কানেক্ট হওয়ার গ্লোবাল কনফিগারেশন (STUN)
  final Map<String, dynamic> _iceConfiguration = {
    "iceServers": [
      {"url": "stun:://google.com"},
      {"url": "stun:://google.com"},
    ]
  };

  // ২. পিয়ার-টু-پیয়ার কানেকশন শুরু করা
  Future<void> initializeP2PConnection() async {
    _peerConnection = await createPeerConnection(_iceConfiguration);

    // সরাসরি মেসেজ আদান-প্রদানের জন্য লোকাল ডাটা চ্যানেল তৈরি
    RTCDataChannelInit dcInit = RTCDataChannelInit();
    _dataChannel = await _peerConnection!.createDataChannel("p2p_chat_mesh", dcInit);

    // কোনো মেসেজ আসলে তা সরাসরি ফোনের লোকাল এনক্রিপ্টেড ডাটাবেজে সেভ হবে
    _dataChannel!.onMessage = (RTCDataChannelMessage message) {
      _saveMessageToLocalPhone(message.text);
    };

    // রিমোট ফোনের অডিও/ভিডিও ট্র্যাক রিসিভ করা
    _peerConnection!.onTrack = (RTCTrackEvent event) {
      if (event.track.kind == 'video') {
        // ভিডিও স্ক্রিনে দেখানোর লজিক
      }
    };
  }

  // ৩. যার ফোন তার সার্ভার - মেসেজ শুধুমাত্র নিজের ফোনে সেভ করার মেকানিজম
  void _saveMessageToLocalPhone(String encryptedMessage) {
    var box = Hive.box('secure_chat_box');
    box.add({
      "sender": "peer",
      "text": encryptedMessage,
      "time": DateTime.now().toIso8601String()
    });
    print("Data secured offline on this device.");
  }

  // ৪. সরাসরি মেসেজ পাঠানোর ফাংশন
  void sendDirectMessage(String messageText) {
    if (_dataChannel != null && _dataChannel!.state == RTCDataChannelState.RTCDataChannelStateOpen) {
      _dataChannel!.send(RTCDataChannelMessage(messageText));
      
      // নিজের পাঠানো মেসেজ নিজের ফোনে সেভ করা
      var box = Hive.box('secure_chat_box');
      box.add({"sender": "me", "text": messageText, "time": DateTime.now().toIso8601String()});
    }
  }

  // ৫. কল শেষ করার লজিক
  Future<void> disconnectCall() async {
    await _dataChannel?.close();
    await _peerConnection?.close();
  }
}
