import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const LuckyDrawApp());
}

class LuckyDrawApp extends StatelessWidget {
  const LuckyDrawApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lucky Draw',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFFFFDD0), // Cream background
      ),
      home: const LuckyDrawsPage(),
    );
  }
}

/* =========================
   SCREEN 1 – LUCKY DRAW + TICKETS
   ========================= */

class LuckyDrawsPage extends StatelessWidget {
  const LuckyDrawsPage({super.key});

  final List<Map<String, dynamic>> tickets = const [
    {'code': 'T1', 'price': 49},
    {'code': 'T2', 'price': 99},
    {'code': 'T3', 'price': 149},
    {'code': 'T4', 'price': 199},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDD0), // Cream background
      appBar: AppBar(
        title: const Text('Lucky Draws'),
        backgroundColor: const Color(0xFFC21807), // Kumkum red
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Lucky Draw Header (like Image-1)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFC21807), // Kumkum red
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text(
                'Lucky Draw',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Tickets List
            Expanded(
              child: ListView.builder(
                itemCount: tickets.length,
                itemBuilder: (context, index) {
                  final ticket = tickets[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.confirmation_number,
                        color: Color(0xFFC21807), // Kumkum red
                      ),
                      title: Text(
                        'Ticket ${ticket['code']}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('Entrance Fee: ₹${ticket['price']}'),
                      trailing: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFFC21807), // Kumkum red
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => LuckyDrawDetailsPage(
                                ticketCode: ticket['code'],
                                price: ticket['price'],
                              ),
                            ),
                          );
                        },
                        child: const Text('Join Now'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* =========================
   SCREEN 2 – DETAILS + COUNTDOWN
   ========================= */

class LuckyDrawDetailsPage extends StatefulWidget {
  final String ticketCode;
  final int price;

  const LuckyDrawDetailsPage({
    super.key,
    required this.ticketCode,
    required this.price,
  });

  @override
  State<LuckyDrawDetailsPage> createState() => _LuckyDrawDetailsPageState();
}

class _LuckyDrawDetailsPageState extends State<LuckyDrawDetailsPage> {
  late Timer _timer;
  Duration remaining = Duration.zero;

  final DateTime drawDate =
      DateTime(2025, 12, 21, 20, 0); // 21 DEC 2025 – 8 PM

  @override
  void initState() {
    super.initState();
    startCountdown();
  }

  void startCountdown() {
    remaining = drawDate.difference(DateTime.now());
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        remaining = drawDate.difference(DateTime.now());
        if (remaining.isNegative) {
          _timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String formatTime(Duration d) {
    final days = d.inDays;
    final hours = d.inHours % 24;
    final minutes = d.inMinutes % 60;
    final seconds = d.inSeconds % 60;
    return '$days Days : $hours Hrs : $minutes Min : $seconds Sec';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDD0), // Cream background
      appBar: AppBar(
        title: const Text('Lucky Draw Details'),
        backgroundColor: const Color(0xFFC21807), // Kumkum red
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFC21807), // Kumkum red
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Lucky Draw – ${widget.ticketCode}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 16),

            infoRow('Entrance Fee', '₹${widget.price}'),
            infoRow('Start Date', '18 DEC 2025'),
            infoRow('End Date', '21 DEC 2025'),

            const SizedBox(height: 16),

            const Text(
              'Draw Starts In',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFC21807), // Kumkum red
              ),
            ),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: const Color(0xFFC21807).withOpacity(0.1), // Light red tint
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                remaining.isNegative
                    ? 'Draw time reached. Please wait for results.'
                    : formatTime(remaining),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'How it works?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFC21807), // Kumkum red
              ),
            ),

            const SizedBox(height: 8),
            const Text('1. Choose your ticket'),
            const Text('2. Submit your entry'),
            const Text('3. Wait for draw date'),
            const Text('4. Every sunday Results should be announced'),
            const Text('5. Claim prize if you win'),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC21807), // Kumkum red
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Success'),
                      content: const Text(
                        'Successfully completed.\nPlease wait for the draw date.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text(
                  'Submit Entry',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value, style: const TextStyle(color: Colors.green)),
        ],
      ),
    );
  }
}