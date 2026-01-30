import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CashbackOffersPage extends StatefulWidget {
  const CashbackOffersPage({super.key});

  @override
  State<CashbackOffersPage> createState() => _CashbackOffersPageState();
}

class _CashbackOffersPageState extends State<CashbackOffersPage> {
  final TextEditingController billController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  File? selectedImage;
  String selectedTicket = '';
  int entranceFee = 0;

  // 🎨 YOUR COLORS
  static const Color kumkumRed = Color(0xFFC21807);
  static const Color creamBg = Color(0xFFFFFDD0);

  void calculateTicket(double billAmount) {
    if (billAmount <= 1000) {
      selectedTicket = '1st Ticket';
      entranceFee = 99;
    } else if (billAmount <= 2000) {
      selectedTicket = '2nd Ticket';
      entranceFee = 199;
    } else if (billAmount <= 3000) {
      selectedTicket = '3rd Ticket';
      entranceFee = 299;
    } else if (billAmount <= 4000) {
      selectedTicket = '4th Ticket';
      entranceFee = 399;
    } else {
      selectedTicket = '5th Ticket';
      entranceFee = 499;
    }
    setState(() {});
  }

  Future<void> pickImage() async {
    final XFile? image =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (image != null) {
      setState(() => selectedImage = File(image.path));
    }
  }

  void submitEntry() {
    if (selectedImage == null || billController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload bill and enter amount')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Success'),
        content: const Text('🎉 Ticket has been successfully created'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                billController.clear();
                selectedImage = null;
                selectedTicket = '';
                entranceFee = 0;
              });
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        title: const Text("Festival's Offer"),
        backgroundColor: kumkumRed,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kumkumRed,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Festival's Offer",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 16),

            infoRow('Maximum Winning Amount', 'Depends on bill'),
            infoRow('Total Winners', '3'),
            infoRow('Start Date', '15 DEC 2025'),
            infoRow('End Date', '25 DEC 2025'),

            const SizedBox(height: 16),

            /// ENTRANCE FEE
            Card(
              color: creamBg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Entrance Fee',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: kumkumRed,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('1st Ticket – ₹99  (Bill up to ₹1000)'),
                    Text('2nd Ticket – ₹199 (Bill up to ₹2000)'),
                    Text('3rd Ticket – ₹299 (Bill up to ₹3000)'),
                    Text('4th Ticket – ₹399 (Bill up to ₹4000)'),
                    Text('5th Ticket – ₹499 (Bill ₹5000 and above)'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// UPLOAD BILL IMAGE
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Upload Bill Image',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    if (selectedImage != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          selectedImage!,
                          height: 150,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: pickImage,
                      icon: const Icon(Icons.upload_file),
                      label: const Text('Choose Image'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kumkumRed,
                        side: const BorderSide(color: kumkumRed),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// BILL AMOUNT
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: billController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    prefixText: '₹ ',
                    labelText: 'Enter bill amount',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    final amount = double.tryParse(value) ?? 0;
                    calculateTicket(amount);
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            if (selectedTicket.isNotEmpty)
              Text(
                '$selectedTicket selected | Entrance Fee: ₹$entranceFee',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

            const SizedBox(height: 20),

            /// NOTE
            Card(
              color: creamBg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Note',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: kumkumRed,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '• This is a cashback lucky draw offer.\n'
                      '• Ticket is automatically selected based on bill amount.\n'
                      '• 1st prize winner wins 80% of the bill amount.\n'
                      '• 2nd prize winner wins 60% of the bill amount.\n'
                      '• 3rd prize winner wins 40% of the bill amount.\n'
                      '• Valid bill image upload is mandatory.\n'
                      '• One ticket is allowed per bill.\n'
                      '• Winners will be announced after the offer end date.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kumkumRed,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: submitEntry,
              child: const Text(
                'Submit Entry',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(color: kumkumRed, fontSize: 14)),
          Text(value, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
