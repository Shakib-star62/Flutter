// lib/amc.dart (updated with Renewal System)
// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';

// Optional packages:
// import 'package:image_picker/image_picker.dart';
// import 'package:video_player/video_player.dart';
//
// If you want image/video upload/preview enable, add image_picker & video_player to pubspec.yaml
// Then uncomment the imports above.

/// Single-file AMC module containing:
/// - searchable product list (13 items)
/// - product details page (medium expanded)
/// - service request form (image/video/address/phone)
/// - enroll AMC form
/// - real service tracker (stores applications)
/// - AMC Plans page
/// - RENEWAL SYSTEM with automatic reminders
///
/// Theme colors: Kumkum red (0xFFC21807) and Cream (0xFFFFFDD0)

const Color kumkum = Color(0xFFC21807);
const Color cream = Color(0xFFFFFDD0);
const Color renewalColor = Color(0xFF4CAF50); // Green for renewal actions

class AMCPage extends StatefulWidget {
  final int selectedIndex;

  const AMCPage({super.key, required this.selectedIndex});

  @override
  State<AMCPage> createState() => _AMCPageState();
}

class _AMCPageState extends State<AMCPage> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _search = "";

  // MERGED PRODUCTS (7 detailed + 6 simple = 13)
  final List<Map<String, dynamic>> _products = [
    // 7 detailed (from earlier)
    {
      "id": "P1001",
      "name": "Samsung Washing Machine",
      "brand": "Samsung",
      "model": "WW70T4020CX/TL",
      "price": "₹18,999",
      "warranty": "2 yrs product, 5 yrs motor",
      "image":
          "https://m.media-amazon.com/images/I/71T1F0p0AAL._AC_SL1500_.jpg",
      "keyFeatures": [
        "Front Load, 7 kg",
        "EcoBubble Technology",
        "1200 RPM spin",
        "Digital Inverter Motor",
      ],
      "specs": {
        "Capacity": "7 kg",
        "Spin": "1200 RPM",
        "Wash Programs": "15",
        "Dimensions": "600 x 850 x 550 mm",
      },
      "box": ["Unit", "User manual", "Installation kit", "Warranty card"],
      "desc":
          "Fully automatic front load washer with EcoBubble for cold-water cleaning.",
    },
    {
      "id": "P1002",
      "name": "LG Refrigerator",
      "brand": "LG",
      "model": "GL-D291APZX",
      "price": "₹22,499",
      "warranty": "1 yr product, 10 yrs compressor",
      "image":
          "https://m.media-amazon.com/images/I/71C9m4oBuBL._AC_SL1500_.jpg",
      "keyFeatures": [
        "260L",
        "Smart Inverter",
        "Stabilizer-free",
        "Toughened shelves",
      ],
      "specs": {
        "Capacity": "260 L",
        "Energy": "3 Star",
        "Dimensions": "595 x 1780 x 667 mm",
      },
      "box": ["Unit", "Manual", "Warranty card", "Veg box"],
      "desc":
          "Efficient refrigerator with inverter compressor and generous storage.",
    },
    {
      "id": "P1003",
      "name": "Sony Bravia 43\" 4K TV",
      "brand": "Sony",
      "model": "KD-43X74K",
      "price": "₹31,990",
      "warranty": "1 yr",
      "image":
          "https://m.media-amazon.com/images/I/81kRkPcR2cL._AC_SL1500_.jpg",
      "keyFeatures": ["4K UHD", "HDR10", "Google TV", "20W speakers"],
      "specs": {"Screen": "43\"", "Res": "3840x2160", "HDMI": "3"},
      "box": ["TV", "Stand", "Remote", "Cable", "Manual"],
      "desc": "Sony Bravia 4K with vivid colors and smart features.",
    },
    {
      "id": "P1004",
      "name": "Apple iPhone 14",
      "brand": "Apple",
      "model": "iPhone 14",
      "price": "₹69,999",
      "warranty": "1 yr Apple warranty",
      "image":
          "https://m.media-amazon.com/images/I/61bK6PMOC3L._AC_SL1500_.jpg",
      "keyFeatures": ["128GB", "A15 Bionic", "6.1\" OLED", "Dual 12MP cams"],
      "specs": {"Display": "6.1\"", "Processor": "A15", "Battery": "≈3279 mAh"},
      "box": ["Phone", "USB-C to Lightning", "Docs"],
      "desc": "Powerful and compact iPhone with great cameras and performance.",
    },
    {
      "id": "P1005",
      "name": "Dell Inspiron 15",
      "brand": "Dell",
      "model": "Inspiron 3520",
      "price": "₹52,499",
      "warranty": "1 yr",
      "image":
          "https://m.media-amazon.com/images/I/61Qe0euJJZL._AC_SL1500_.jpg",
      "keyFeatures": ["i5 12th Gen", "8GB RAM", "512GB SSD", "15.6\" FHD"],
      "specs": {"CPU": "i5 12th", "RAM": "8GB", "Storage": "512GB SSD"},
      "box": ["Laptop", "Charger", "Docs"],
      "desc": "Reliable everyday laptop for productivity.",
    },
    {
      "id": "P1006",
      "name": "Whirlpool 1.5 Ton AC",
      "brand": "Whirlpool",
      "model": "MAGICOOL 1.5T",
      "price": "₹33,990",
      "warranty": "1 yr product, 5 yrs compressor",
      "image":
          "https://m.media-amazon.com/images/I/71IK1p1K8eL._AC_SL1500_.jpg",
      "keyFeatures": ["1.5 Ton", "5 Star", "Turbo mode", "Copper condenser"],
      "specs": {"Capacity": "1.5 Ton", "Energy": "5 Star"},
      "box": ["Indoor", "Outdoor", "Remote", "Kit"],
      "desc": "Powerful split AC with energy-efficient features.",
    },
    {
      "id": "P1007",
      "name": "HP LaserJet Printer",
      "brand": "HP",
      "model": "M126nw",
      "price": "₹12,999",
      "warranty": "1 yr",
      "image":
          "https://m.media-amazon.com/images/I/71Tl7ZVnzzL._AC_SL1500_.jpg",
      "keyFeatures": ["Monochrome Laser", "Wi-Fi", "Compact"],
      "specs": {"Speed": "Up to 20 ppm", "Paper": "150 sheets"},
      "box": ["Printer", "Cable", "Starter toner"],
      "desc": "Compact mono laser for home & small office.",
    },
    // 6 simpler products
    {
      "id": "P2001",
      "name": "Philips Air Purifier",
      "brand": "Philips",
      "model": "AC1214",
      "price": "₹14,999",
      "warranty": "1 yr",
      "image": "https://m.media-amazon.com/images/I/71M8hLjDy6L._SL1500_.jpg",
      "keyFeatures": ["HEPA", "CADR 300"],
      "specs": {"Coverage": "Up to 60 m²"},
      "box": ["Purifier", "Filter"],
      "desc": "Purifies air removing dust & pollen.",
    },
    {
      "id": "P2002",
      "name": "Mi Water Purifier",
      "brand": "Mi",
      "model": "RO+UV",
      "price": "₹12,999",
      "warranty": "1 yr",
      "image": "https://m.media-amazon.com/images/I/619YRS9mh7L._SL1500_.jpg",
      "keyFeatures": ["RO+UV+UF", "Smart monitor"],
      "specs": {"Capacity": "8 L/day"},
      "box": ["Purifier", "Tubing"],
      "desc": "Smart water purifier with multi-stage filtration.",
    },
    {
      "id": "P2003",
      "name": "Sony Bluetooth Speaker",
      "brand": "Sony",
      "model": "SRS-XB33",
      "price": "₹9,999",
      "warranty": "1 yr",
      "image": "https://m.media-amazon.com/images/I/61d7R9KpZ0L._SL1500_.jpg",
      "keyFeatures": ["Extra Bass", "Waterproof"],
      "specs": {"Battery": "24 hrs"},
      "box": ["Speaker", "Cable"],
      "desc": "Portable speaker with punchy bass.",
    },
    {
      "id": "P2004",
      "name": "Boat Airdopes 141",
      "brand": "Boat",
      "model": "Airdopes 141",
      "price": "₹1,499",
      "warranty": "6 months",
      "image": "https://m.media-amazon.com/images/I/61KNJav3S9L._SL1500_.jpg",
      "keyFeatures": ["42h battery", "ENx noise"],
      "specs": {"Battery": "42 hrs"},
      "box": ["Earbuds", "Charging case"],
      "desc": "True wireless earbuds with long battery.",
    },
    {
      "id": "P2005",
      "name": "Mixer Grinder",
      "brand": "Bajaj",
      "model": "MX1000",
      "price": "₹2,499",
      "warranty": "1 yr",
      "image": "https://m.media-amazon.com/images/I/61VxgG6oFCL._SL1200_.jpg",
      "keyFeatures": ["3 jars", "Robust motor"],
      "specs": {"Power": "500W"},
      "box": ["Grinder", "Jars"],
      "desc": "Compact mixer grinder for everyday use.",
    },
    {
      "id": "P2006",
      "name": "Vacuum Cleaner",
      "brand": "Eureka Forbes",
      "model": "Quick Clean",
      "price": "₹5,499",
      "warranty": "1 yr",
      "image": "https://m.media-amazon.com/images/I/71VtJkZ8FCL._SL1500_.jpg",
      "keyFeatures": ["1200W", "Bagless"],
      "specs": {"Power": "1200W"},
      "box": ["Cleaner", "Washable filter"],
      "desc": "Powerful home vacuum for quick cleaning.",
    },
  ];

  // SERVICE TRACKER state (keeps applications)
  // Initial random sample applications
  final List<Map<String, dynamic>> _tracker = [
    {
      "appId": "AMC-10234",
      "productId": "P1002",
      "productName": "LG Refrigerator",
      "issue": "Not cooling properly",
      "status": "In-Progress",
      "date": "2025-02-10",
      "notes": "Technician assigned",
      "type": "service", // service or renewal
    },
    {
      "appId": "AMC-10289",
      "productId": "P1003",
      "productName": "Sony Bravia 43\" 4K TV",
      "issue": "Flickering screen",
      "status": "Completed",
      "date": "2025-02-05",
      "notes": "Replaced T-CON board",
      "type": "service",
    },
    {
      "appId": "AMC-10211",
      "productId": "P1001",
      "productName": "Samsung Washing Machine",
      "issue": "Vibration during spin",
      "status": "Pending",
      "date": "2025-02-01",
      "notes": "",
      "type": "service",
    },
  ];

  // NEW: ACTIVE AMC PLANS (for renewal system)
  final List<Map<String, dynamic>> _activeAMCs = [
    {
      "amcId": "AMC-PLAN-1001",
      "productId": "P1001",
      "productName": "Samsung Washing Machine",
      "planType": "Premium",
      "duration": 3,
      "startDate": "2023-03-15",
      "expiryDate": "2026-03-15", // Expires soon (for demo)
      "renewalDate": "2026-02-15", // 30 days before expiry
      "status": "active",
      "autoRenewal": true,
      "price": "₹3,999",
      "nextRenewalPrice": "₹3,599", // 10% discount for renewal
    },
    {
      "amcId": "AMC-PLAN-1002",
      "productId": "P1002",
      "productName": "LG Refrigerator",
      "planType": "Standard",
      "duration": 2,
      "startDate": "2024-01-20",
      "expiryDate": "2026-01-20",
      "renewalDate": "2025-12-20",
      "status": "active",
      "autoRenewal": false,
      "price": "₹1,999",
      "nextRenewalPrice": "₹1,799",
    },
    {
      "amcId": "AMC-PLAN-1003",
      "productId": "P1003",
      "productName": "Sony Bravia 43\" 4K TV",
      "planType": "Basic",
      "duration": 1,
      "startDate": "2024-12-01",
      "expiryDate": "2025-12-01",
      "renewalDate": "2025-11-01",
      "status": "expired", // Expired for demo
      "autoRenewal": false,
      "price": "₹999",
      "nextRenewalPrice": "₹899",
    },
    {
      "amcId": "AMC-PLAN-1004",
      "productId": "P1004",
      "productName": "Apple iPhone 14",
      "planType": "Premium",
      "duration": 3,
      "startDate": "2023-06-10",
      "expiryDate": "2025-06-10", // Recently expired
      "renewalDate": "2025-05-10",
      "status": "expired",
      "autoRenewal": true,
      "price": "₹3,999",
      "nextRenewalPrice": "₹3,599",
    },
  ];

  // Utility: generate application id
  String _genAppId() {
    final rnd = Random();
    return 'AMC-${10000 + rnd.nextInt(89999)}';
  }

  // Generate AMC ID
  String _genAMCId() {
    final rnd = Random();
    return 'AMC-PLAN-${1000 + rnd.nextInt(8999)}';
  }

  // Add tracker entry from child forms
  void _addTrackerEntry(Map<String, dynamic> entry) {
    setState(() {
      _tracker.insert(0, entry); // newest at top
    });
  }

  // Check for expiring AMCs (called periodically)
  void _checkRenewals() {
    final now = DateTime.now();
    final renewalsNeeded = _activeAMCs.where((amc) {
      if (amc['status'] != 'active') return false;
      final expiry = DateTime.parse(amc['expiryDate']);
      final daysToExpiry = expiry.difference(now).inDays;
      return daysToExpiry <= 30 && daysToExpiry > 0;
    }).toList();

    if (renewalsNeeded.isNotEmpty) {
      // In real app, show notification
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${renewalsNeeded.length} AMC(s) need renewal'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  // Process automatic renewal
  void _processAutoRenewals() {
    final now = DateTime.now();
    for (var amc in _activeAMCs) {
      if (amc['autoRenewal'] == true && amc['status'] == 'active') {
        final expiry = DateTime.parse(amc['expiryDate']);
        if (now.isAfter(expiry)) {
          // Auto-renew
          _renewAMC(amc);
        }
      }
    }
  }

  // Renew an AMC
  void _renewAMC(Map<String, dynamic> amc) {
    setState(() {
      // Update expiry date
      final oldExpiry = DateTime.parse(amc['expiryDate']);
      final newExpiry = oldExpiry.add(
        Duration(days: 365 * amc['duration'] as int),
      );
      final newRenewalDate = newExpiry.subtract(const Duration(days: 30));

      amc['expiryDate'] = newExpiry.toIso8601String().split('T').first;
      amc['renewalDate'] = newRenewalDate.toIso8601String().split('T').first;
      amc['status'] = 'active';

      // Add to tracker
      _addTrackerEntry({
        'appId': _genAppId(),
        'productId': amc['productId'],
        'productName': amc['productName'],
        'issue': 'AMC Auto-Renewal: ${amc['planType']} Plan',
        'status': 'Completed',
        'date': DateTime.now().toIso8601String().split('T').first,
        'notes':
            'Auto-renewed for ${amc['duration']} year(s). New expiry: ${amc['expiryDate']}',
        'type': 'renewal',
      });
    });
  }

  // Manual renewal function
  void _manualRenewAMC(
    Map<String, dynamic> amc,
    int newDuration,
    BuildContext context,
  ) {
    setState(() {
      // Update expiry date
      final oldExpiry = DateTime.parse(amc['expiryDate']);
      final newExpiry = oldExpiry.isBefore(DateTime.now())
          ? DateTime.now().add(Duration(days: 365 * newDuration))
          : oldExpiry.add(Duration(days: 365 * newDuration));
      final newRenewalDate = newExpiry.subtract(const Duration(days: 30));

      amc['expiryDate'] = newExpiry.toIso8601String().split('T').first;
      amc['renewalDate'] = newRenewalDate.toIso8601String().split('T').first;
      amc['duration'] = newDuration;
      amc['status'] = 'active';

      // Add to tracker
      _addTrackerEntry({
        'appId': _genAppId(),
        'productId': amc['productId'],
        'productName': amc['productName'],
        'issue': 'AMC Manual Renewal: ${amc['planType']} Plan',
        'status': 'Completed',
        'date': DateTime.now().toIso8601String().split('T').first,
        'notes':
            'Renewed for $newDuration year(s). New expiry: ${amc['expiryDate']}',
        'type': 'renewal',
      });
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('AMC renewed successfully!'),
        backgroundColor: renewalColor,
      ),
    );
  }

  // Helper: search filter
  List<Map<String, dynamic>> get _filteredProducts {
    if (_search.isEmpty) return _products;
    return _products.where((p) {
      final q = _search;
      return p['name'].toString().toLowerCase().contains(q) ||
          p['brand'].toString().toLowerCase().contains(q) ||
          p['model'].toString().toLowerCase().contains(q);
    }).toList();
  }

  // Get expiring AMCs for dashboard
  List<Map<String, dynamic>> get _expiringAMCs {
    final now = DateTime.now();
    return _activeAMCs.where((amc) {
      if (amc['status'] != 'active') return false;
      final expiry = DateTime.parse(amc['expiryDate']);
      final daysToExpiry = expiry.difference(now).inDays;
      return daysToExpiry <= 30;
    }).toList();
  }

  // Get expired AMCs
  List<Map<String, dynamic>> get _expiredAMCs {
    final now = DateTime.now();
    return _activeAMCs.where((amc) {
      final expiry = DateTime.parse(amc['expiryDate']);
      return now.isAfter(expiry);
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    // Check renewals when page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkRenewals();
      _processAutoRenewals();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // MAIN UI
  @override
  Widget build(BuildContext context) {
    // Check renewals on each build (for demo)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkRenewals();
    });

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: kumkum,
        title: const Text("AMC — Annual Maintenance Contract"),
        actions: [
          // Renewal badge
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.autorenew),
                tooltip: "Renewals",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RenewalDashboardPage(
                        activeAMCs: _activeAMCs,
                        expiringAMCs: _expiringAMCs,
                        expiredAMCs: _expiredAMCs,
                        onRenew: _manualRenewAMC,
                        onToggleAutoRenewal: (amcId, value) {
                          setState(() {
                            final amc = _activeAMCs.firstWhere(
                              (a) => a['amcId'] == amcId,
                            );
                            amc['autoRenewal'] = value;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
              if (_expiringAMCs.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      _expiringAMCs.length.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.assignment),
            tooltip: "Service Tracker",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ServiceTrackerPage(
                    tracker: _tracker,
                    onUpdateStatus: (appId, newStatus, note) {
                      setState(() {
                        final idx = _tracker.indexWhere(
                          (t) => t['appId'] == appId,
                        );
                        if (idx != -1) {
                          _tracker[idx]['status'] = newStatus;
                          if (note != null && note.isNotEmpty) {
                            _tracker[idx]['notes'] = note;
                          }
                        }
                      });
                    },
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.policy),
            tooltip: "AMC Plans",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AMCPlansPage()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Renewal Alerts Banner
            if (_expiringAMCs.isNotEmpty || _expiredAMCs.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                color: _expiredAMCs.isNotEmpty
                    ? Colors.red[100]
                    : Colors.orange[100],
                child: Row(
                  children: [
                    Icon(
                      _expiredAMCs.isNotEmpty
                          ? Icons.warning
                          : Icons.notifications_active,
                      color: _expiredAMCs.isNotEmpty
                          ? Colors.red
                          : Colors.orange,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _expiredAMCs.isNotEmpty
                            ? '${_expiredAMCs.length} AMC(s) expired! Renew now to continue coverage.'
                            : '${_expiringAMCs.length} AMC(s) expiring soon. Consider renewal.',
                        style: TextStyle(
                          color: _expiredAMCs.isNotEmpty
                              ? Colors.red[900]
                              : Colors.orange[900],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RenewalDashboardPage(
                              activeAMCs: _activeAMCs,
                              expiringAMCs: _expiringAMCs,
                              expiredAMCs: _expiredAMCs,
                              onRenew: _manualRenewAMC,
                              onToggleAutoRenewal: (amcId, value) {
                                setState(() {
                                  final amc = _activeAMCs.firstWhere(
                                    (a) => a['amcId'] == amcId,
                                  );
                                  amc['autoRenewal'] = value;
                                });
                              },
                            ),
                          ),
                        );
                      },
                      child: Text(
                        'VIEW',
                        style: TextStyle(
                          color: _expiredAMCs.isNotEmpty
                              ? Colors.red
                              : Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Search & quick actions row
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  // search
                  Expanded(
                    child: TextField(
                      controller: _searchCtrl,
                      decoration: InputDecoration(
                        hintText: "Search product / brand / model",
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onChanged: (v) => setState(() {
                        _search = v.trim().toLowerCase();
                      }),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // New Enroll button (KEEP THIS - main enroll button)
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: kumkum),
                    icon: const Icon(Icons.add),
                    label: const Text("Enroll AMC"),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EnrollAMCForm(
                            products: _products,
                            onEnroll: (enrollData) {
                              // create tracker entry for enroll
                              final entry = {
                                'appId': _genAppId(),
                                'productId': enrollData['productId'],
                                'productName': enrollData['productName'],
                                'issue':
                                    'AMC Enrolment: ${enrollData['duration']} year(s)',
                                'status': 'Enrolled',
                                'date':
                                    enrollData['date'] ??
                                    DateTime.now().toString().split(' ').first,
                                'notes':
                                    'Plan duration: ${enrollData['duration']} year(s). Auto-renewal: ${enrollData['alerts'] ? 'ON' : 'OFF'}',
                                'type': 'enrollment',
                              };
                              _addTrackerEntry(entry);

                              // Also add to active AMCs list
                              final newAMC = {
                                'amcId': _genAMCId(),
                                'productId': enrollData['productId'],
                                'productName': enrollData['productName'],
                                'planType': _getPlanType(
                                  enrollData['duration'],
                                ),
                                'duration': enrollData['duration'],
                                'startDate':
                                    enrollData['date'] ??
                                    DateTime.now().toString().split(' ').first,
                                'expiryDate': _calculateExpiryDate(
                                  enrollData['date'] ??
                                      DateTime.now()
                                          .toString()
                                          .split(' ')
                                          .first,
                                  enrollData['duration'],
                                ),
                                'renewalDate': _calculateRenewalDate(
                                  enrollData['date'] ??
                                      DateTime.now()
                                          .toString()
                                          .split(' ')
                                          .first,
                                  enrollData['duration'],
                                ),
                                'status': 'active',
                                'autoRenewal': enrollData['alerts'],
                                'price': _getPlanPrice(enrollData['duration']),
                                'nextRenewalPrice': _getRenewalPrice(
                                  enrollData['duration'],
                                ),
                              };

                              setState(() {
                                _activeAMCs.add(newAMC);
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Enrolled and added to tracker",
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // product list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                itemCount: _filteredProducts.length,
                itemBuilder: (context, index) {
                  final product = _filteredProducts[index];
                  return _productCard(product);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper methods for AMC management
  String _getPlanType(int duration) {
    switch (duration) {
      case 1:
        return 'Basic';
      case 2:
        return 'Standard';
      case 3:
        return 'Premium';
      default:
        return 'Basic';
    }
  }

  String _getPlanPrice(int duration) {
    switch (duration) {
      case 1:
        return '₹999';
      case 2:
        return '₹1,999';
      case 3:
        return '₹3,999';
      default:
        return '₹999';
    }
  }

  String _getRenewalPrice(int duration) {
    switch (duration) {
      case 1:
        return '₹899';
      case 2:
        return '₹1,799';
      case 3:
        return '₹3,599';
      default:
        return '₹899';
    }
  }

  String _calculateExpiryDate(String startDate, int duration) {
    try {
      final start = DateTime.parse(startDate);
      final expiry = start.add(Duration(days: 365 * duration));
      return expiry.toIso8601String().split('T').first;
    } catch (e) {
      final now = DateTime.now();
      final expiry = now.add(Duration(days: 365 * duration));
      return expiry.toIso8601String().split('T').first;
    }
  }

  String _calculateRenewalDate(String startDate, int duration) {
    try {
      final start = DateTime.parse(startDate);
      final expiry = start.add(Duration(days: 365 * duration));
      final renewalDate = expiry.subtract(const Duration(days: 30));
      return renewalDate.toIso8601String().split('T').first;
    } catch (e) {
      final now = DateTime.now();
      final expiry = now.add(Duration(days: 365 * duration));
      final renewalDate = expiry.subtract(const Duration(days: 30));
      return renewalDate.toIso8601String().split('T').first;
    }
  }

  Widget _productCard(Map<String, dynamic> product) {
    // Check if product has active AMC
    final activeAMC = _activeAMCs.firstWhere(
      (amc) => amc['productId'] == product['id'] && amc['status'] == 'active',
      orElse: () => {},
    );

    final hasActiveAMC = activeAMC.isNotEmpty;
    final isExpiringSoon =
        hasActiveAMC &&
        _expiringAMCs.any((amc) => amc['productId'] == product['id']);
    final isExpired =
        hasActiveAMC &&
        _expiredAMCs.any((amc) => amc['productId'] == product['id']);

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AMC Status Badge
            if (hasActiveAMC)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isExpired
                      ? Colors.red[100]
                      : (isExpiringSoon
                            ? Colors.orange[100]
                            : renewalColor.withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: isExpired
                        ? Colors.red
                        : (isExpiringSoon ? Colors.orange : renewalColor),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isExpired
                          ? Icons.warning
                          : (isExpiringSoon ? Icons.timer : Icons.verified),
                      size: 14,
                      color: isExpired
                          ? Colors.red
                          : (isExpiringSoon ? Colors.orange : renewalColor),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isExpired
                          ? 'AMC EXPIRED'
                          : (isExpiringSoon ? 'RENEWAL DUE' : 'AMC ACTIVE'),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: isExpired
                            ? Colors.red
                            : (isExpiringSoon ? Colors.orange : renewalColor),
                      ),
                    ),
                    if (hasActiveAMC && activeAMC['autoRenewal'] == true)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.autorenew,
                            size: 12,
                            color: renewalColor,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            'Auto',
                            style: TextStyle(fontSize: 9, color: renewalColor),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            if (hasActiveAMC) const SizedBox(height: 8),

            // image
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                product['image'] ?? '',
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (ctx, err, st) => Container(
                  height: 170,
                  color: Colors.grey[200],
                  child: const Center(child: Icon(Icons.image_not_supported)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // title & price
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    product['name'] ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                Text(
                  product['price'] ?? '',
                  style: const TextStyle(
                    color: kumkum,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              product['desc'] ?? product['details'] ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),

            // AMC info if active
            if (hasActiveAMC)
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${activeAMC['planType']} Plan',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          'Expires: ${activeAMC['expiryDate']}',
                          style: TextStyle(
                            fontSize: 11,
                            color: isExpired
                                ? Colors.red
                                : (isExpiringSoon
                                      ? Colors.orange
                                      : Colors.grey[600]),
                          ),
                        ),
                      ],
                    ),
                    if (isExpired || isExpiringSoon)
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: renewalColor,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                        ),
                        onPressed: () {
                          // Find the AMC and renew it
                          final amcToRenew = _activeAMCs.firstWhere(
                            (amc) =>
                                amc['productId'] == product['id'] &&
                                amc['status'] == 'active',
                          );
                          showDialog(
                            context: context,
                            builder: (context) => RenewalDialog(
                              amc: amcToRenew,
                              onRenew: (duration) {
                                _manualRenewAMC(amcToRenew, duration, context);
                              },
                            ),
                          );
                        },
                        child: const Text(
                          'RENEW',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                  ],
                ),
              ),

            if (hasActiveAMC) const SizedBox(height: 10),

            // buttons: Request Service, Details, Renew (if applicable)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Request Service (open service request form)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: kumkum),
                  child: const Text("Request Service"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ServiceRequestForm(
                          productId: product['id'],
                          productName: product['name'],
                          onSubmit: (requestData) {
                            final entry = {
                              'appId': _genAppId(),
                              'productId': requestData['productId'],
                              'productName': requestData['productName'],
                              'issue': requestData['issueType'],
                              'status': 'Pending',
                              'date':
                                  requestData['preferredDate'] ??
                                  DateTime.now().toString().split(' ').first,
                              'notes': requestData['notes'] ?? '',
                              'type': 'service',
                            };
                            _addTrackerEntry(entry);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Service request submitted and added to tracker",
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),

                // Details
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text("Details"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailsPage(
                          product: product,
                          activeAMC: hasActiveAMC ? activeAMC : null,
                          onRenew: hasActiveAMC
                              ? () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => RenewalDialog(
                                      amc: activeAMC,
                                      onRenew: (duration) {
                                        _manualRenewAMC(
                                          activeAMC,
                                          duration,
                                          context,
                                        );
                                      },
                                    ),
                                  );
                                }
                              : null,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// -------------------- Renewal Dialog --------------------
class RenewalDialog extends StatefulWidget {
  final Map<String, dynamic> amc;
  final Function(int duration) onRenew;

  const RenewalDialog({super.key, required this.amc, required this.onRenew});

  @override
  State<RenewalDialog> createState() => _RenewalDialogState();
}

class _RenewalDialogState extends State<RenewalDialog> {
  int _selectedDuration = 1;

  String _getRenewalPrice(int duration) {
    switch (duration) {
      case 1:
        return '₹899';
      case 2:
        return '₹1,799';
      case 3:
        return '₹3,599';
      default:
        return '₹899';
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Renew AMC'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Product: ${widget.amc['productName']}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Current expiry: ${widget.amc['expiryDate']}',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 16),
          const Text('Select renewal duration:'),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [1, 2, 3].map((duration) {
              return ChoiceChip(
                label: Text('$duration year\n${_getRenewalPrice(duration)}'),
                selected: _selectedDuration == duration,
                selectedColor: renewalColor,
                onSelected: (selected) {
                  setState(() {
                    _selectedDuration = duration;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: renewalColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.discount, color: renewalColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Renewal discount: 10% off regular price',
                    style: TextStyle(color: renewalColor, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: renewalColor),
          onPressed: () {
            widget.onRenew(_selectedDuration);
            Navigator.pop(context);
          },
          child: const Text('Renew Now'),
        ),
      ],
    );
  }
}

/// -------------------- Renewal Dashboard Page --------------------
class RenewalDashboardPage extends StatefulWidget {
  final List<Map<String, dynamic>> activeAMCs;
  final List<Map<String, dynamic>> expiringAMCs;
  final List<Map<String, dynamic>> expiredAMCs;
  final Function(Map<String, dynamic>, int, BuildContext) onRenew;
  final Function(String, bool) onToggleAutoRenewal;

  const RenewalDashboardPage({
    super.key,
    required this.activeAMCs,
    required this.expiringAMCs,
    required this.expiredAMCs,
    required this.onRenew,
    required this.onToggleAutoRenewal,
  });

  @override
  State<RenewalDashboardPage> createState() => _RenewalDashboardPageState();
}

class _RenewalDashboardPageState extends State<RenewalDashboardPage> {
  int _selectedTab = 0; // 0: All, 1: Expiring, 2: Expired

  List<Map<String, dynamic>> get _displayedAMCs {
    switch (_selectedTab) {
      case 1:
        return widget.expiringAMCs;
      case 2:
        return widget.expiredAMCs;
      default:
        return widget.activeAMCs;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: kumkum,
        title: const Text('AMC Renewals'),
      ),
      body: Column(
        children: [
          // Stats Cards
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                _statCard('Active', widget.activeAMCs.length, renewalColor),
                const SizedBox(width: 8),
                _statCard(
                  'Expiring',
                  widget.expiringAMCs.length,
                  Colors.orange,
                ),
                const SizedBox(width: 8),
                _statCard('Expired', widget.expiredAMCs.length, Colors.red),
              ],
            ),
          ),

          // Tabs
          Container(
            color: Colors.white,
            child: Row(
              children: [
                _tabButton('All AMCs', 0),
                _tabButton('Expiring Soon', 1),
                _tabButton('Expired', 2),
              ],
            ),
          ),

          // AMC List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _displayedAMCs.length,
              itemBuilder: (context, index) {
                final amc = _displayedAMCs[index];
                return _amcCard(amc, context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String title, int count, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(title, style: TextStyle(color: color, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabButton(String text, int index) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: _selectedTab == index
              ? kumkum.withOpacity(0.1)
              : Colors.transparent,
          shape: const RoundedRectangleBorder(),
        ),
        onPressed: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Text(
          text,
          style: TextStyle(
            color: _selectedTab == index ? kumkum : Colors.grey[600],
            fontWeight: _selectedTab == index
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _amcCard(Map<String, dynamic> amc, BuildContext context) {
    final isExpired = widget.expiredAMCs.contains(amc);
    final isExpiring = widget.expiringAMCs.contains(amc);
    final daysToExpiry = DateTime.parse(
      amc['expiryDate'],
    ).difference(DateTime.now()).inDays;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    amc['productName'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isExpired
                        ? Colors.red[100]
                        : (isExpiring
                              ? Colors.orange[100]
                              : renewalColor.withOpacity(0.2)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isExpired
                        ? 'EXPIRED'
                        : (isExpiring ? 'EXPIRING' : 'ACTIVE'),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: isExpired
                          ? Colors.red
                          : (isExpiring ? Colors.orange : renewalColor),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.credit_card, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  '${amc['planType']} Plan',
                  style: const TextStyle(fontSize: 12),
                ),
                const Spacer(),
                const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  'Expires: ${amc['expiryDate']}',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.attach_money, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  'Paid: ${amc['price']}',
                  style: const TextStyle(fontSize: 12),
                ),
                const Spacer(),
                const Icon(Icons.autorenew, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  'Renewal: ${amc['nextRenewalPrice']}',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            if (isExpiring || isExpired) ...[
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isExpired
                        ? 'Coverage lapsed ${daysToExpiry.abs()} days ago'
                        : 'Expires in $daysToExpiry days',
                    style: TextStyle(
                      color: isExpired ? Colors.red : Colors.orange,
                      fontSize: 12,
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: renewalColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => RenewalDialog(
                          amc: amc,
                          onRenew: (duration) {
                            widget.onRenew(amc, duration, context);
                          },
                        ),
                      );
                    },
                    child: const Text('RENEW NOW'),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.settings, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                const Text('Auto-renewal:', style: TextStyle(fontSize: 12)),
                const SizedBox(width: 8),
                Switch(
                  value: amc['autoRenewal'] ?? false,
                  activeThumbColor: renewalColor,
                  onChanged: (value) {
                    widget.onToggleAutoRenewal(amc['amcId'], value);
                  },
                ),
                Text(
                  amc['autoRenewal'] == true ? 'ON' : 'OFF',
                  style: TextStyle(
                    color: amc['autoRenewal'] == true
                        ? renewalColor
                        : Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// -------------------- Service Request Form --------------------
/// Includes: issue type, description, preferred date, address, phone, optional image/video upload (if packages installed)
class ServiceRequestForm extends StatefulWidget {
  final String? productId;
  final String productName;
  final void Function(Map<String, dynamic>)? onSubmit;

  const ServiceRequestForm({
    super.key,
    this.productId,
    required this.productName,
    this.onSubmit,
  });

  @override
  State<ServiceRequestForm> createState() => _ServiceRequestFormState();
}

class _ServiceRequestFormState extends State<ServiceRequestForm> {
  final TextEditingController _issueCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();
  final TextEditingController _dateCtrl = TextEditingController();
  final TextEditingController _addressCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();
  String _serviceType = "Inspection";
  String _priority = "Normal";

  File? _pickedImage;
  File? _pickedVideo;
  // VideoPlayerController? _videoController; // uncomment if using video_player

  @override
  void dispose() {
    _issueCtrl.dispose();
    _descCtrl.dispose();
    _dateCtrl.dispose();
    _addressCtrl.dispose();
    _phoneCtrl.dispose();
    // _videoController?.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 3),
    );
    if (picked != null) {
      _dateCtrl.text = "${picked.day}-${picked.month}-${picked.year}";
    }
  }

  // OPTIONAL: image & video pickers (uncomment imports & packages to enable)
  Future<void> _pickImage() async {
    try {
      // final p = ImagePicker();
      // final picked = await p.pickImage(source: ImageSource.gallery, maxWidth: 1200);
      // if (picked != null) setState(() => _pickedImage = File(picked.path));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enable image_picker package to pick images"),
        ),
      );
    } catch (e) {
      // ignore
    }
  }

  Future<void> _pickVideo() async {
    try {
      // final p = ImagePicker();
      // final picked = await p.pickVideo(source: ImageSource.gallery, maxDuration: Duration(minutes: 5));
      // if (picked != null) {
      //   _pickedVideo = File(picked.path);
      //   _videoController = VideoPlayerController.file(_pickedVideo!)..initialize().then((_) => setState(() {}));
      // }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Enable image_picker & video_player to pick/preview video",
          ),
        ),
      );
    } catch (e) {
      // ignore
    }
  }

  void _submit() {
    final issue = _issueCtrl.text.trim();
    final desc = _descCtrl.text.trim();
    final date = _dateCtrl.text.trim();
    final address = _addressCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();

    if (issue.isEmpty ||
        desc.isEmpty ||
        date.isEmpty ||
        phone.isEmpty ||
        address.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all required fields")),
      );
      return;
    }

    final data = {
      'productId': widget.productId,
      'productName': widget.productName,
      'issueType': issue,
      'description': desc,
      'preferredDate': date,
      'serviceType': _serviceType,
      'priority': _priority,
      'address': address,
      'phone': phone,
      'imagePath': _pickedImage?.path,
      'videoPath': _pickedVideo?.path,
      'notes': '',
    };

    if (widget.onSubmit != null) widget.onSubmit!(data);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Service request submitted")));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: kumkum,
        title: const Text("Service Request"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView(
          children: [
            Text(
              "Product: ${widget.productName}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kumkum,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _issueCtrl,
              decoration: InputDecoration(
                labelText: "Issue Type",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: "Detailed Description",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _serviceType,
              items: const [
                DropdownMenuItem(
                  value: "Inspection",
                  child: Text("Inspection"),
                ),
                DropdownMenuItem(value: "Repair", child: Text("Repair")),
                DropdownMenuItem(value: "AMC Visit", child: Text("AMC Visit")),
                DropdownMenuItem(
                  value: "Replacement",
                  child: Text("Replacement"),
                ),
              ],
              onChanged: (v) =>
                  setState(() => _serviceType = v ?? "Inspection"),
              decoration: InputDecoration(
                labelText: "Service Type",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _priority,
              items: const [
                DropdownMenuItem(value: "Low", child: Text("Low")),
                DropdownMenuItem(value: "Normal", child: Text("Normal")),
                DropdownMenuItem(value: "High", child: Text("High")),
              ],
              onChanged: (v) => setState(() => _priority = v ?? "Normal"),
              decoration: InputDecoration(
                labelText: "Priority",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _dateCtrl,
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Preferred Date",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: _pickDate,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _addressCtrl,
              decoration: InputDecoration(
                labelText: "Address",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Phone",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.image),
                  label: const Text("Attach Image"),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _pickVideo,
                  icon: const Icon(Icons.videocam),
                  label: const Text("Attach Video"),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kumkum,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _submit,
              child: const Text("Submit Request"),
            ),
          ],
        ),
      ),
    );
  }
}

/// -------------------- Enroll AMC Form --------------------
class EnrollAMCForm extends StatefulWidget {
  final List<Map<String, dynamic>> products;
  final String? initialProductId;
  final void Function(Map<String, dynamic>)? onEnroll;

  const EnrollAMCForm({
    super.key,
    required this.products,
    this.initialProductId,
    this.onEnroll,
  });

  @override
  State<EnrollAMCForm> createState() => _EnrollAMCFormState();
}

class _EnrollAMCFormState extends State<EnrollAMCForm> {
  String? _selectedProductId;
  int _durationYears = 1;
  final TextEditingController _dateCtrl = TextEditingController();
  bool _alerts = true;
  bool _autoRenewal = true; // NEW: Auto-renewal option
  final TextEditingController _ownerNameCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();
  final TextEditingController _addressCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedProductId = widget.initialProductId ?? widget.products.first['id'];
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
    );
    if (picked != null) {
      _dateCtrl.text = "${picked.day}-${picked.month}-${picked.year}";
    }
  }

  void _submitEnroll() {
    if (_selectedProductId == null ||
        _ownerNameCtrl.text.isEmpty ||
        _phoneCtrl.text.isEmpty ||
        _addressCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill required fields")),
      );
      return;
    }

    final product = widget.products.firstWhere(
      (p) => p['id'] == _selectedProductId,
    );
    final enrollData = {
      'productId': _selectedProductId,
      'productName': product['name'],
      'duration': _durationYears,
      'date': _dateCtrl.text.isNotEmpty
          ? _dateCtrl.text
          : DateTime.now().toString().split(' ').first,
      'alerts': _alerts,
      'autoRenewal': _autoRenewal, // NEW
      'owner': _ownerNameCtrl.text,
      'phone': _phoneCtrl.text,
      'address': _addressCtrl.text,
    };

    if (widget.onEnroll != null) widget.onEnroll!(enrollData);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "AMC enrolled successfully. Certificate will be available in dashboard.",
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(backgroundColor: kumkum, title: const Text("Enroll AMC")),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView(
          children: [
            const Text(
              "Select Product",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _selectedProductId,
              items: widget.products
                  .map(
                    (p) => DropdownMenuItem<String>(
                      value: p['id'],
                      child: Text("${p['name']} (${p['price']})"),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _selectedProductId = v),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "AMC Duration (years)",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => _durationYears = 1),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _durationYears == 1 ? kumkum : Colors.grey,
                  ),
                  child: const Text("1"),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => setState(() => _durationYears = 2),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _durationYears == 2 ? kumkum : Colors.grey,
                  ),
                  child: const Text("2"),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => setState(() => _durationYears = 3),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _durationYears == 3 ? kumkum : Colors.grey,
                  ),
                  child: const Text("3"),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _dateCtrl,
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Activation Date (or delivery date)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: _pickDate,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text("Enable renewal alerts & notifications"),
              value: _alerts,
              onChanged: (v) => setState(() => _alerts = v),
            ),
            SwitchListTile(
              title: const Text("Enable auto-renewal"),
              subtitle: const Text("Automatically renew 30 days before expiry"),
              value: _autoRenewal,
              activeThumbColor: renewalColor,
              onChanged: (v) => setState(() => _autoRenewal = v),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _ownerNameCtrl,
              decoration: InputDecoration(
                labelText: "Owner Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Phone",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _addressCtrl,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: "Address",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kumkum,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: _submitEnroll,
              child: const Text("Enroll AMC"),
            ),
          ],
        ),
      ),
    );
  }
}

/// -------------------- Product Details Page --------------------
class ProductDetailsPage extends StatelessWidget {
  final Map<String, dynamic> product;
  final Map<String, dynamic>? activeAMC;
  final VoidCallback? onRenew;

  const ProductDetailsPage({
    super.key,
    required this.product,
    this.activeAMC,
    this.onRenew,
  });

  Widget _secTitle(String t) => Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 6),
    child: Text(
      t,
      style: const TextStyle(fontWeight: FontWeight.bold, color: kumkum),
    ),
  );
  Widget _kv(String k, String v) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        SizedBox(
          width: 140,
          child: Text(
            "$k:",
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(child: Text(v)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final specs = (product['specs'] as Map?) ?? {};
    final kf = (product['keyFeatures'] as List?) ?? [];
    final box = (product['box'] as List?) ?? [];

    // Determine eligible for AMC (price numeric > 5000)
    bool eligibleForAMC = false;
    try {
      final pstr = product['price'].toString().replaceAll(
        RegExp(r'[^0-9]'),
        '',
      );
      if (pstr.isNotEmpty && int.parse(pstr) > 5000) eligibleForAMC = true;
    } catch (_) {}

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: kumkum,
        title: Text(product['name'] ?? "Product Details"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                product['image'] ?? '',
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  height: 220,
                  color: Colors.grey[200],
                  child: const Center(child: Icon(Icons.image_not_supported)),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // AMC Status Banner
            if (activeAMC != null)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: renewalColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: renewalColor, width: 1),
                ),
                child: Row(
                  children: [
                    Icon(Icons.verified, color: renewalColor),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AMC ACTIVE • ${activeAMC!['planType']} Plan',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: renewalColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Expires: ${activeAMC!['expiryDate']}',
                            style: const TextStyle(fontSize: 12),
                          ),
                          if (activeAMC!['autoRenewal'] == true)
                            const Text(
                              'Auto-renewal: ON',
                              style: TextStyle(
                                fontSize: 12,
                                color: renewalColor,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (onRenew != null)
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: renewalColor,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        onPressed: onRenew,
                        child: const Text('RENEW'),
                      ),
                  ],
                ),
              ),

            Text(
              product['name'] ?? '',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              "${product['brand'] ?? ''} • ${product['model'] ?? ''}",
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 6),
            Text(
              product['price'] ?? '',
              style: const TextStyle(
                color: kumkum,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            _secTitle("Warranty"),
            Text(product['warranty'] ?? "Refer manufacturer"),
            _secTitle("Key Features"),
            ...kf.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    const Icon(Icons.brightness_1, size: 7),
                    const SizedBox(width: 8),
                    Expanded(child: Text(e.toString())),
                  ],
                ),
              ),
            ),
            _secTitle("Specifications"),
            ...specs.entries.map(
              (e) => _kv(e.key.toString(), e.value.toString()),
            ),
            _secTitle("Box Contents"),
            ...box.map(
              (b) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    const Icon(Icons.check, color: kumkum),
                    const SizedBox(width: 8),
                    Expanded(child: Text(b.toString())),
                  ],
                ),
              ),
            ),
            if ((product['desc'] as String?)?.isNotEmpty ?? false) ...[
              _secTitle("Description"),
              Text(product['desc'] ?? ''),
            ],
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Back"),
                ),
                if (eligibleForAMC && activeAMC == null)
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: kumkum),
                    onPressed: () {
                      // Navigate to enroll form with product selected
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EnrollAMCForm(
                            products: [product],
                            initialProductId: product['id'],
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.assignment),
                    label: const Text("Enroll AMC"),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// -------------------- Service Tracker Page --------------------
class ServiceTrackerPage extends StatefulWidget {
  final List<Map<String, dynamic>> tracker;
  final void Function(String appId, String newStatus, String? note)?
  onUpdateStatus;

  const ServiceTrackerPage({
    super.key,
    required this.tracker,
    this.onUpdateStatus,
  });

  @override
  State<ServiceTrackerPage> createState() => _ServiceTrackerPageState();
}

class _ServiceTrackerPageState extends State<ServiceTrackerPage> {
  int _filterType = 0; // 0: All, 1: Service, 2: Renewal, 3: Enrollment

  List<Map<String, dynamic>> get _filteredTracker {
    if (_filterType == 0) return widget.tracker;
    final typeMap = {1: 'service', 2: 'renewal', 3: 'enrollment'};
    final type = typeMap[_filterType];
    return widget.tracker.where((t) => t['type'] == type).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: kumkum,
        title: const Text("Service Tracker"),
      ),
      body: Column(
        children: [
          // Filter chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                _filterChip('All', 0),
                const SizedBox(width: 8),
                _filterChip('Service', 1),
                const SizedBox(width: 8),
                _filterChip('Renewal', 2),
                const SizedBox(width: 8),
                _filterChip('Enrollment', 3),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _filteredTracker.length,
              itemBuilder: (context, i) {
                final t = _filteredTracker[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: t['type'] == 'renewal'
                          ? renewalColor
                          : (t['type'] == 'enrollment'
                                ? Colors.purple
                                : kumkum),
                      child: Icon(
                        t['type'] == 'renewal'
                            ? Icons.autorenew
                            : t['type'] == 'enrollment'
                            ? Icons.assignment
                            : Icons.build,
                        size: 18,
                      ),
                    ),
                    title: Text(t['productName'] ?? t['productId'] ?? ''),
                    subtitle: Text(
                      "Issue: ${t['issue'] ?? ''}\nStatus: ${t['status'] ?? ''}",
                    ),
                    trailing: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(t['date'] ?? ''),
                        const SizedBox(height: 6),
                        _statusDot(t['status'] ?? ''),
                      ],
                    ),
                    isThreeLine: true,
                    onTap: () {
                      if (t['type'] == 'service') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TrackerDetailPage(
                              entry: t,
                              onUpdate: (newStatus, note) {
                                if (widget.onUpdateStatus != null) {
                                  widget.onUpdateStatus!(
                                    t['appId'],
                                    newStatus,
                                    note,
                                  );
                                }
                                setState(() => t['status'] = newStatus);
                              },
                            ),
                          ),
                        );
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label, int value) {
    return ChoiceChip(
      label: Text(label),
      selected: _filterType == value,
      selectedColor: kumkum,
      labelStyle: TextStyle(
        color: _filterType == value ? Colors.white : Colors.black,
      ),
      onSelected: (selected) {
        setState(() {
          _filterType = value;
        });
      },
    );
  }

  Widget _statusDot(String status) {
    Color c = Colors.grey;
    if (status.toLowerCase().contains('pending')) c = Colors.orange;
    if (status.toLowerCase().contains('in-progress') ||
        status.toLowerCase().contains('assigned')) {
      c = Colors.blue;
    }
    if (status.toLowerCase().contains('completed')) c = Colors.green;
    if (status.toLowerCase().contains('enrolled')) c = Colors.purple;
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: c, shape: BoxShape.circle),
    );
  }
}

/// -------------------- Tracker Detail Page (view & update status) --------------------
class TrackerDetailPage extends StatefulWidget {
  final Map<String, dynamic> entry;
  final void Function(String newStatus, String? note)? onUpdate;

  const TrackerDetailPage({super.key, required this.entry, this.onUpdate});

  @override
  State<TrackerDetailPage> createState() => _TrackerDetailPageState();
}

class _TrackerDetailPageState extends State<TrackerDetailPage> {
  String _newStatus = "Pending";
  final TextEditingController _noteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _newStatus = widget.entry['status'] ?? "Pending";
    _noteCtrl.text = widget.entry['notes'] ?? '';
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  void _applyUpdate() {
    if (widget.onUpdate != null) {
      widget.onUpdate!(_newStatus, _noteCtrl.text.trim());
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Status updated")));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.entry;
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: kumkum,
        title: Text(e['appId'] ?? 'Application'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView(
          children: [
            Text(
              "Product: ${e['productName'] ?? ''}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Issue: ${e['issue'] ?? ''}"),
            const SizedBox(height: 8),
            Text("Date: ${e['date'] ?? ''}"),
            const SizedBox(height: 8),
            if (e['type'] != null)
              Text(
                "Type: ${e['type']}",
                style: TextStyle(
                  color: e['type'] == 'renewal' ? renewalColor : Colors.grey,
                ),
              ),
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 8),
            const Text(
              "Update Status",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _newStatus,
              items: const [
                DropdownMenuItem(value: "Pending", child: Text("Pending")),
                DropdownMenuItem(value: "Assigned", child: Text("Assigned")),
                DropdownMenuItem(
                  value: "In-Progress",
                  child: Text("In-Progress"),
                ),
                DropdownMenuItem(value: "Completed", child: Text("Completed")),
              ],
              onChanged: (v) => setState(() => _newStatus = v ?? _newStatus),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _noteCtrl,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Notes",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: kumkum),
              onPressed: _applyUpdate,
              child: const Text("Apply Update"),
            ),
          ],
        ),
      ),
    );
  }
}

/// -------------------- AMC Plans Page --------------------
class AMCPlansPage extends StatelessWidget {
  const AMCPlansPage({super.key});

  Widget _planCard(
    String title,
    String subtitle,
    String price,
    String renewalPrice,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(subtitle),
            const SizedBox(height: 4),
            Text(
              'Renewal price: $renewalPrice (10% discount)',
              style: TextStyle(color: renewalColor, fontSize: 12),
            ),
          ],
        ),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
              'per year',
              style: TextStyle(color: Colors.grey[600], fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: kumkum,
        title: const Text("AMC Plans & Rules"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            const Text(
              "AMC Rules",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: kumkum,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "• For products above ₹5,000\n• Auto-activated after delivery\n• Covers minor repairs (excludes physical/water damage)\n• Up to 3 free visits per year\n• Emergency service within 24–48 hrs\n• Extendable for 1–3 years\n• Renewal allowed within 15 days of expiry\n• AMC certificate & alerts in dashboard\n• Can be clubbed with insurance\n\n• AUTO-RENEWAL FEATURE:\n  - Automatic renewal 30 days before expiry\n  - 10% discount on renewal\n  - Email/SMS notifications before expiry\n  - Manual renewal available anytime",
            ),
            const SizedBox(height: 16),
            const Text(
              "Available Plans",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: kumkum,
              ),
            ),
            const SizedBox(height: 8),
            _planCard(
              "AMC Basic Plan",
              "Valid for 1 year • 1 free visit • Standard support",
              "₹999",
              "₹899",
            ),
            _planCard(
              "AMC Standard Plan",
              "Valid for 2 years • 2 free visits • Priority support",
              "₹1,999",
              "₹1,799",
            ),
            _planCard(
              "AMC Premium Plan",
              "Valid for 3 years • 3 free visits • 24–48 hr emergency",
              "₹3,999",
              "₹3,599",
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: renewalColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.autorenew, color: renewalColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Renewal Benefits',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: renewalColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '• 10% discount on renewal\n• Priority service for renewals\n• No inspection required for renewal\n• Continuous coverage without gaps',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
