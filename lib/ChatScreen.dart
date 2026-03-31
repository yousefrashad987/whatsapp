import 'package:flutter/material.dart';

class Chatscreen extends StatelessWidget {
  const Chatscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff181818),

      appBar: AppBar(
        backgroundColor: const Color(0xff168C4B),
        leadingWidth: 80, // مهم
        leading: Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Row(
            children: const [
              Icon(Icons.arrow_back, color: Colors.white),
              SizedBox(width: 5),
              CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage('assets/John Safwat.jpg'),
              ),
            ],
          ),
        ),
        title: const Text(
          'John safwat',
          style: TextStyle(color: Colors.white),
        ),
        actions: const [
          Icon(Icons.phone, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.video_call, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.more_vert, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Whats app background.png'),
            opacity: 0.2,
            fit: BoxFit.cover,
          ),
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        color: const Color(0xFF1F1F1F),
        child: Row(
          children: [
            const Icon(Icons.add, color: Colors.white),
            const SizedBox(width: 8),

            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF2A2F32),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Type a message",
                    hintStyle: TextStyle(color: Colors.white54),
                    border: InputBorder.none,
                    suffixIcon: Icon(
                      Icons.emoji_emotions,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 8),

            const CircleAvatar(
              radius: 20,
              backgroundColor: Color(0xFF056162),
              child: Icon(Icons.mic, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
