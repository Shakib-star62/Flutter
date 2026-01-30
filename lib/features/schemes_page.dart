import 'package:flutter/material.dart';

enum SchemeType { daily, weekly, monthly, yearly }

/* ================= SCHEME CONFIG ================= */

class SchemeConfig {
  final String name;
  final double amount;
  final int terms;

  SchemeConfig(this.name, this.amount, this.terms);
}

/* ================= IMAGE-1 : SCHEMES LIST ================= */

class SchemesPage extends StatelessWidget {
  const SchemesPage({super.key});

  static const Color primaryRed = Color(0xFFC21807);
  static const Color creamBg = Color(0xFFFFFDD0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        title: const Text("Schemes"),
        backgroundColor: primaryRed,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          schemeTile(context, "Daily Buy Saver", SchemeType.daily),
          schemeTile(context, "Weekly Buy Saver", SchemeType.weekly),
          schemeTile(context, "Monthly Smart Buy", SchemeType.monthly),
          schemeTile(context, "Yearly Mega Buy", SchemeType.yearly),
        ],
      ),
    );
  }

  Widget schemeTile(BuildContext context, String title, SchemeType type) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text("Save & buy products"),
        trailing: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryRed,
            foregroundColor: Colors.white,
          ),
          child: const Text("Join"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SchemeDetailAndActivePage(type: type),
              ),
            );
          },
        ),
      ),
    );
  }
}

/* ================= IMAGE-2 + ACTIVE SCHEME (COMBINED) ================= */

class SchemeDetailAndActivePage extends StatefulWidget {
  final SchemeType type;
  const SchemeDetailAndActivePage({super.key, required this.type});

  @override
  State<SchemeDetailAndActivePage> createState() =>
      _SchemeDetailAndActivePageState();
}

class _SchemeDetailAndActivePageState
    extends State<SchemeDetailAndActivePage> {
  static const Color primaryRed = Color(0xFFC21807);
  static const Color creamBg = Color(0xFFFFFDD0);

  bool locked = false;
  int paidTerms = 0;

  late SchemeConfig config;

  @override
  void initState() {
    super.initState();
    config = {
      SchemeType.daily: SchemeConfig("Daily Buy Saver", 50, 30),
      SchemeType.weekly: SchemeConfig("Weekly Buy Saver", 100, 10),
      SchemeType.monthly: SchemeConfig("Monthly Smart Buy", 1000, 6),
      SchemeType.yearly: SchemeConfig("Yearly Mega Buy", 10000, 3),
    }[widget.type]!;
  }

  double get totalSaved => config.amount * config.terms;
  double get bonus => totalSaved * 0.45;
  double get maturity => totalSaved + bonus;

  void payInstallment() {
    if (paidTerms < config.terms) {
      setState(() => paidTerms++);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        title: const Text("Scheme Details"),
        backgroundColor: primaryRed,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /* IMAGE-2 HEADER */
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: primaryRed,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                config.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 16),

            /* IMAGE-2 DETAILS */
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    detail("Amount per Term", "₹${config.amount}"),
                    detail("Total Terms", "${config.terms}"),
                    detail("Total Saved", "₹$totalSaved"),
                    detail("Maturity Amount", "₹$maturity"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /* HOW IT WORKS */
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "How it works?",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text("1. Choose your saving scheme"),
                    Text("2. Pay installments on time"),
                    Text("3. Track savings growth"),
                    Text("4. Get maturity with bonus"),
                    Text("5. Buy products only"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /* START / ACTIVE */
            if (!locked)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryRed,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => setState(() => locked = true),
                child: const Text("Start Saving"),
              ),

            if (locked) ...[
              const SizedBox(height: 20),
              Text("Paid Terms: $paidTerms / ${config.terms}"),
              LinearProgressIndicator(
                value: paidTerms / config.terms,
                color: primaryRed,
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryRed,
                  foregroundColor: Colors.white,
                ),
                onPressed: payInstallment,
                child: const Text("Pay Installment"),
              ),

              if (paidTerms == config.terms) ...[
                const SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryRed,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Proceed to Product Checkout 🛒",
                        ),
                      ),
                    );
                  },
                  child: const Text("Buy Products"),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
