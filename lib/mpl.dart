
// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:intl/intl.dart';

class MPLPage extends StatefulWidget {
  const MPLPage({super.key, required int selectedIndex});

  @override
  // ignore: library_private_types_in_public_api
  _MPLPageState createState() => _MPLPageState();
}

class _MPLPageState extends State<MPLPage> {
  // -------------------------
  // Core state
  // -------------------------
  bool joinedPlan = false;
  bool paymentPaused = false;
  bool autoPayEnabled = false; // auto monthly payments (demo-mode)
  Timer? autoPayTimer;

  // Product selection
  Map<String, dynamic>? selectedProduct;

  // Uploads
  File? uploadedVideo;
  VideoPlayerController? videoController;

  // NEW: Search functionality
  String searchQuery = '';
  List<Map<String, dynamic>> filteredProducts = [];

  // GLOBAL TICKET SYSTEM (Changed from per-product)
  List<Map<String, dynamic>> globalTickets = [];
  int _globalTicketCounter = 0;

  // Demo product list with MPL plans (7 items)
  final List<Map<String, dynamic>> products = [
    {
      "id": "P1001",
      "name": "Samsung Air Conditioner",
      "price": 38999,
      "priceLabel": "₹38,999",
      "image":
          "https://images.samsung.com/is/image/samsung/p6pim/in/110012001/in-FloorStandingAC-AR24TY3QBBU-AR24TY3QBBU-AC-434993743?\$720_576_PNG\$",
      "desc": "1.5 Ton 5 Star Inverter AC with fast cooling & low noise technology.",
      "category": "Air Conditioner",
      "brand": "Samsung",
      "mplPlans": [
        {"duration": "12 months", "price": "₹3,900/month", "features": ["Monthly service", "Priority support", "Parts coverage 80%"]},
        {"duration": "24 months", "price": "₹3,500/month", "features": ["Bi-monthly service", "Dedicated support", "Parts coverage 70%"]},
        {"duration": "36 months", "price": "₹2,900/month", "features": ["Quarterly service", "Basic support", "Parts coverage 60%"]}
      ],
      "serviceApplications": [
        "AC Gas Refill Service",
        "AC Deep Cleaning Service",
        "AC PCB Repair Service",
        "AC Installation Service",
        "AC Maintenance Check"
      ],
      // Individual product statistics
      "serviceLogs": [],
      "claimsUsed": 0,
      "lastServiceDate": null,
      "totalPayments": 0,
    },
    {
      "id": "P1002",
      "name": "LG Washing Machine",
      "price": 24499,
      "priceLabel": "₹24,499",
      "image":
          "https://www.lg.com/content/dam/channel/wcms/in/images/washing-machines/fhv1409z4m_abawneh_others_03_d1.jpg",
      "desc": "9kg Front Load with AI Direct Drive & 6 Motion Technology.",
      "category": "Washing Machine",
      "brand": "LG",
      "mplPlans": [
        {"duration": "12 months", "price": "₹2,400/month", "features": ["Monthly inspection", "Motor warranty", "Drum cleaning"]},
        {"duration": "18 months", "price": "₹2,100/month", "features": ["Bi-monthly service", "Water pump coverage", "Control panel support"]},
        {"duration": "24 months", "price": "₹1,800/month", "features": ["Quarterly check", "Basic parts coverage", "Remote assistance"]}
      ],
      "serviceApplications": [
        "Drum Cleaning Service",
        "Motor Repair Service",
        "Water Pump Replacement",
        "Control Panel Repair",
        "General Maintenance"
      ],
      // Individual product statistics
      "serviceLogs": [],
      "claimsUsed": 0,
      "lastServiceDate": null,
      "totalPayments": 0,
    },
    {
      "id": "P1003",
      "name": "Sony 55-inch Smart TV",
      "price": 62990,
      "priceLabel": "₹62,990",
      "image":
          "https://m.media-amazon.com/images/I/81eJwqkrl+L._SL1500_.jpg",
      "desc": "4K Ultra HD Smart Google TV with Dolby Vision Atmos.",
      "category": "Television",
      "brand": "Sony",
      "mplPlans": [
        {"duration": "12 months", "price": "₹6,300/month", "features": ["Screen protection", "Software updates", "Panel warranty"]},
        {"duration": "24 months", "price": "₹5,500/month", "features": ["Extended warranty", "Remote support", "Component coverage"]},
        {"duration": "36 months", "price": "₹4,500/month", "features": ["Basic service", "Troubleshooting", "Limited parts"]}
      ],
      "serviceApplications": [
        "Screen Repair Service",
        "Motherboard Replacement",
        "Software Update Service",
        "Sound System Repair",
        "General Diagnostics"
      ],
      // Individual product statistics
      "serviceLogs": [],
      "claimsUsed": 0,
      "lastServiceDate": null,
      "totalPayments": 0,
    },
    {
      "id": "P1004",
      "name": "Dell Inspiron Laptop",
      "price": 58990,
      "priceLabel": "₹58,990",
      "image":
          "https://i.dell.com/sites/csimages/App-Merchandizing_Images/all/laptop-inspiron-3521-hero-504x350-ng.psd",
      "desc": "Intel i5 12th Gen • 16GB RAM • 512GB SSD • 15.6-inch Display.",
      "category": "Laptop",
      "brand": "Dell",
      "mplPlans": [
        {"duration": "12 months", "price": "₹5,900/month", "features": ["Hardware warranty", "Software support", "Battery health"]},
        {"duration": "24 months", "price": "₹4,900/month", "features": ["Extended coverage", "Data recovery", "Accidental protection"]},
        {"duration": "36 months", "price": "₹3,900/month", "features": ["Basic hardware", "Limited software", "Battery check"]}
      ],
      "serviceApplications": [
        "Hardware Repair Service",
        "Software Installation",
        "Data Recovery Service",
        "Battery Replacement",
        "General Maintenance"
      ],
      // Individual product statistics
      "serviceLogs": [],
      "claimsUsed": 0,
      "lastServiceDate": null,
      "totalPayments": 0,
    },
    {
      "id": "P1005",
      "name": "Whirlpool Refrigerator",
      "price": 19990,
      "priceLabel": "₹19,990",
      "image":
          "https://m.media-amazon.com/images/I/71q0sJvH6vL._SL1500_.jpg",
      "desc": "240L Double Door Fridge with IntelliSense Inverter Technology.",
      "category": "Refrigerator",
      "brand": "Whirlpool",
      "mplPlans": [
        {"duration": "12 months", "price": "₹2,000/month", "features": ["Compressor warranty", "Gas refill", "Monthly cleaning"]},
        {"duration": "24 months", "price": "₹1,700/month", "features": ["Thermostat coverage", "Condenser service", "Door seal replacement"]},
        {"duration": "36 months", "price": "₹1,400/month", "features": ["Basic cooling", "Limited parts", "General check"]}
      ],
      "serviceApplications": [
        "Gas Refill Service",
        "Compressor Repair",
        "Thermostat Replacement",
        "Deep Cleaning Service",
        "General Maintenance"
      ],
      // Individual product statistics
      "serviceLogs": [],
      "claimsUsed": 0,
      "lastServiceDate": null,
      "totalPayments": 0,
    },
    {
      "id": "P1006",
      "name": "Philips Home Theatre",
      "price": 8499,
      "priceLabel": "₹8,499",
      "image":
          "https://m.media-amazon.com/images/I/71dV0t1IkRL._SL1500_.jpg",
      "desc": "5.1 Surround Sound System with Bluetooth & Bass Boost.",
      "category": "Home Theatre",
      "brand": "Philips",
      "mplPlans": [
        {"duration": "12 months", "price": "₹850/month", "features": ["Speaker repair", "Amplifier service", "Bluetooth support"]},
        {"duration": "18 months", "price": "₹750/month", "features": ["Extended warranty", "Remote service", "Parts coverage"]},
        {"duration": "24 months", "price": "₹650/month", "features": ["Basic repair", "Limited support", "Checkup service"]}
      ],
      "serviceApplications": [
        "Speaker Repair Service",
        "Amplifier Repair",
        "Bluetooth Pairing Service",
        "Sound System Calibration",
        "General Maintenance"
      ],
      // Individual product statistics
      "serviceLogs": [],
      "claimsUsed": 0,
      "lastServiceDate": null,
      "totalPayments": 0,
    },
    {
      "id": "P1007",
      "name": "Mi Water Purifier",
      "price": 12999,
      "priceLabel": "₹12,999",
      "image":
          "https://m.media-amazon.com/images/I/619YRS9mh7L._SL1500_.jpg",
      "desc": "RO + UV + UF Purification with Smart App Monitoring.",
      "category": "Water Purifier",
      "brand": "Mi",
      "mplPlans": [
        {"duration": "12 months", "price": "₹1,300/month", "features": ["Filter replacement", "UV service", "Monthly check"]},
        {"duration": "18 months", "price": "₹1,100/month", "features": ["Extended filter", "Pump service", "Water testing"]},
        {"duration": "24 months", "price": "₹950/month", "features": ["Basic service", "Limited parts", "General maintenance"]}
      ],
      "serviceApplications": [
        "Filter Replacement Service",
        "UV Lamp Replacement",
        "Pump Repair Service",
        "Water Quality Testing",
        "General Maintenance"
      ],
      // Individual product statistics
      "serviceLogs": [],
      "claimsUsed": 0,
      "lastServiceDate": null,
      "totalPayments": 0,
    },
  ];

  // -------------------------
  // NEW: Reminders & Notifications System
  // -------------------------
  final List<Map<String, dynamic>> notifications = [
    // Example notifications
    {
      "id": "1",
      "type": "payment",
      "title": "Upcoming Payment Due",
      "message": "Your Month 2 payment is due in 3 days",
      "time": DateTime.now().subtract(const Duration(hours: 2)),
      "read": false,
      "action": "Make Payment",
      "priority": "high"
    },
    {
      "id": "2",
      "type": "service",
      "title": "Service Due Soon",
      "message": "Monthly service is due in 5 days",
      "time": DateTime.now().subtract(const Duration(days: 1)),
      "read": false,
      "action": "Schedule Service",
      "priority": "medium"
    },
  ];

  // Reminder preferences
  bool paymentRemindersEnabled = true;
  bool serviceRemindersEnabled = true;
  bool claimRemindersEnabled = true;
  bool expiryRemindersEnabled = true;
  
  int daysBeforePaymentReminder = 3;
  int daysBeforeServiceReminder = 5;
  int daysBeforeExpiryReminder = 7;

  // -------------------------
  // Plan & Payments
  // -------------------------
  DateTime? planStartDate;
  final int planDurationDays = 365; // 12 months ~ 365 days
  List<String> paymentHistory = []; // strings like "Month X: Paid"
  int currentMonthIndex = 0; // tracks months paid (0..11)
  int maxClaimsPerYear = 3; // claim limit

  // -------------------------
  // MPL Plan metadata
  // -------------------------
  final Map<String, dynamic> mplPlan = {
    "eligibility": "Products above ₹5,000",
    "joiningWindow": "Must join within 7 days of purchase",
    "serviceSupport": "Monthly service & repair support included",
    "yearlyDecrease": "Support decreases every year (minimum 30%)",
    "coverage":
        "Covers non-physical hardware/software issues (no accidental damage unless claimed)",
    "exclusions": "No misuse & no third-party repairs",
    "paymentRule": "Plan pauses automatically if a payment is missed",
    "renewalReminder": "You will get a reminder before expiry",
    "agentRequirement": "Agent must upload a verification video before the plan ends",
  };

  // Warranty percentages by year (customizable)
  final Map<int, int> warrantyByYearPercent = {
    1: 100,
    2: 70,
    3: 40,
    4: 30, // keeps dropping
  };

  // -------------------------
  // Image picker
  // -------------------------
  final ImagePicker _picker = ImagePicker();

  // -------------------------
  // NEW: Search Methods
  // -------------------------
  @override
  void initState() {
    super.initState();
    filteredProducts = List.from(products);
    // Initialize with demo notifications
    WidgetsBinding.instance.addPostFrameCallback((_) {
      generateSmartReminders();
    });
  }

  void filterProducts(String query) {
    setState(() {
      searchQuery = query;
      if (query.isEmpty) {
        filteredProducts = List.from(products);
      } else {
        filteredProducts = products.where((product) {
          final name = product['name'].toString().toLowerCase();
          final category = product['category'].toString().toLowerCase();
          final brand = product['brand'].toString().toLowerCase();
          final searchLower = query.toLowerCase();
          return name.contains(searchLower) || 
                 category.contains(searchLower) || 
                 brand.contains(searchLower);
        }).toList();
      }
    });
  }

  // -------------------------
  // NEW: Service Button Methods - UPDATED FLOW
  // -------------------------
  void showServiceApplicationWithMPLPlans(String productName, List<String> services, String productId) {
    if (services.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No service applications available for this product.")),
      );
      return;
    }
    
    final product = products.firstWhere((p) => p['id'] == productId);
    final plans = product['mplPlans'] as List<dynamic>;
    
    String? selectedPlan;
    Map<String, dynamic>? planDetails;
    
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setInner) {
            return AlertDialog(
              title: Text("Service Application for $productName"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Select an MPL Plan:", style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    
                    // MPL Plans Selection
                    ...plans.map((plan) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: RadioListTile<String>(
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(plan['duration'], style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text(plan['price'], style: const TextStyle(color: Color(0xFFC21807))),
                            ],
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: (plan['features'] as List<dynamic>).map((feature) {
                              return Text("• $feature", style: const TextStyle(fontSize: 12));
                            }).toList(),
                          ),
                          value: plan['duration'],
                          groupValue: selectedPlan,
                          onChanged: (value) {
                            setInner(() {
                              selectedPlan = value;
                              planDetails = plan;
                            });
                          },
                        ),
                      );
                    }),
                    
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 8),
                    
                    if (selectedPlan != null)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Selected Plan:", style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("$selectedPlan - ${planDetails!['price']}"),
                          const SizedBox(height: 12),
                          const Text("Service will be assigned based on your selected plan."),
                        ],
                      ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: selectedPlan == null 
                      ? null
                      : () {
                          // Randomly select a service application
                          final random = Random().nextInt(services.length);
                          final selectedService = services[random];
                          
                          // Generate random service details
                          final serviceId = "SVC-${DateTime.now().millisecondsSinceEpoch}";
                          final estimatedTime = "${Random().nextInt(3) + 2} hours";
                          final serviceCost = "₹${Random().nextInt(2000) + 500}";
                          final technicians = ['John Doe', 'Rajesh Kumar', 'Amit Singh', 'Priya Sharma', 'Vikram Patel'];
                          final technician = technicians[Random().nextInt(technicians.length)];
                          
                          // Show service confirmation with details
                          Navigator.pop(context);
                          showServiceConfirmationDialog(
                            productName: productName,
                            serviceName: selectedService,
                            planDuration: selectedPlan!,
                            serviceId: serviceId,
                            estimatedTime: estimatedTime,
                            serviceCost: serviceCost,
                            technician: technician,
                            productId: productId,
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC21807),
                    disabledBackgroundColor: Colors.grey,
                  ),
                  child: const Text("Submit & Schedule"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void showServiceConfirmationDialog({
    required String productName,
    required String serviceName,
    required String planDuration,
    required String serviceId,
    required String estimatedTime,
    required String serviceCost,
    required String technician,
    required String productId,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Service Scheduled Successfully!"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Product: $productName", style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("Service: $serviceName"),
                const SizedBox(height: 16),
                const Text("Service Details:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                _buildServiceDetailRow("Service ID:", serviceId),
                _buildServiceDetailRow("Estimated Time:", estimatedTime),
                _buildServiceDetailRow("Service Cost:", serviceCost),
                _buildServiceDetailRow("Technician:", technician),
                _buildServiceDetailRow("MPL Plan:", planDuration),
                const SizedBox(height: 16),
                const Text("Service has been scheduled successfully.", style: TextStyle(fontStyle: FontStyle.italic)),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                final product = products.firstWhere((p) => p['id'] == productId);
                final logEntry = "Scheduled: $serviceName for $productName on ${DateFormat('MMM dd, yyyy').format(DateTime.now())}";
                
                setState(() {
                  product['serviceLogs'].add(logEntry);
                  product['lastServiceDate'] = DateTime.now();
                  
                  addNotification(
                    type: 'service',
                    title: 'Service Scheduled',
                    message: '$serviceName has been scheduled for $productName',
                    action: 'View Details',
                    priority: 'medium',
                  );
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("$serviceName scheduled for $productName")),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC21807)),
              child: const Text("Confirm"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildServiceDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row (
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  // -------------------------
  // NEW: Warranty & Support Button Functionality
  // -------------------------
  void showWarrantySupportDialog(String productName) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Warranty & Support for $productName"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Warranty & Support Levels",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFFC21807)),
                ),
                const SizedBox(height: 12),
                
                // Warranty Levels
                ...warrantyByYearPercent.entries.map((e) {
                  final year = e.key;
                  final percent = e.value;
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFFC21807),
                        child: Text("Y$year", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      title: Text("Year $year Support"),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("$percent% coverage"),
                          const SizedBox(height: 6),
                          LinearProgressIndicator(
                            value: percent / 100.0,
                            backgroundColor: Colors.grey[200],
                            valueColor: AlwaysStoppedAnimation<Color>(
                              percent > 70 ? Colors.green :
                              percent > 40 ? Colors.orange : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 12),
                
                // MPL Plan Agreement & Terms
                const Text(
                  "MPL Agreement & Terms",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFFC21807)),
                ),
                const SizedBox(height: 8),
                
                ...mplPlan.entries.map((e) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle, color: Color(0xFFC21807), size: 16),
                        const SizedBox(width: 8),
                        Expanded(child: Text(e.value, style: const TextStyle(fontSize: 12))),
                      ],
                    ),
                  );
                }),
                
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 12),
                
                // Video Upload Section
                const Text(
                  "Verification Video (Agent Only)",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  "Before plan expiry, agent must upload verification video for $productName.",
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 12),
                
                if (uploadedVideo != null && videoController != null && videoController!.value.isInitialized)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Uploaded Video Preview:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      const SizedBox(height: 8),
                      AspectRatio(
                        aspectRatio: videoController!.value.aspectRatio,
                        child: VideoPlayer(videoController!),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              videoController!.value.isPlaying ? videoController!.pause() : videoController!.play();
                              setState(() {});
                            },
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC21807)),
                            child: Text(videoController!.value.isPlaying ? "Pause" : "Play"),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                uploadedVideo = null;
                                videoController?.dispose();
                                videoController = null;
                              });
                            },
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                            child: const Text("Remove"),
                          ),
                        ],
                      ),
                    ],
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                showVideoUploadDialog();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text("Upload Video"),
            ),
          ],
        );
      },
    );
  }

  // -------------------------
  // NEW: Video Upload Methods for Products
  // -------------------------
  void showProductVideoUploadDialog(String productName) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Upload Video for $productName"),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.video_camera_back, size: 50, color: Color(0xFFC21807)),
              SizedBox(height: 16),
              Text("Upload a video showing the product condition, issues, or verification."),
              SizedBox(height: 8),
              Text("Max duration: 5 minutes", style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                uploadProductVerificationVideo(productName);
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC21807)),
              child: const Text("Upload Video"),
            ),
          ],
        );
      },
    );
  }

  Future<void> uploadProductVerificationVideo(String productName) async {
    final pickedFile = await _picker.pickVideo(
      source: ImageSource.gallery,
      maxDuration: const Duration(minutes: 5),
    );

    if (pickedFile != null) {
      setState(() {
        uploadedVideo = File(pickedFile.path);
      });

      videoController?.dispose();
      videoController = VideoPlayerController.file(uploadedVideo!)
        ..initialize().then((_) {
          setState(() {});
          videoController!.play();
        });

      addNotification(
        type: 'video',
        title: 'Video Uploaded',
        message: 'Verification video uploaded for $productName',
        action: 'View Video',
        priority: 'info',
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Video uploaded for $productName")),
      );
    }
  }

  // Video upload (existing)
  Future<void> uploadVerificationVideo() async {
    final pickedFile =
        await _picker.pickVideo(source: ImageSource.gallery, maxDuration: const Duration(minutes: 5));

    if (pickedFile != null) {
      uploadedVideo = File(pickedFile.path);

      videoController?.dispose();
      videoController = VideoPlayerController.file(uploadedVideo!)
        ..initialize().then((_) {
          setState(() {});
          videoController!.play();
        });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Video Uploaded Successfully!")),
      );
    }
  }

  void showVideoUploadDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Upload Verification Video"),
          content: const Text("Choose a video from your gallery."),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  uploadVerificationVideo();
                },
                child: const Text("Upload")),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            )
          ],
        );
      },
    );
  }

  // -------------------------
  // Photo uploads for tickets
  // -------------------------
  Future<void> pickMultiplePhotos(List<File> photoList) async {
    try {
      final List<XFile> picked = await _picker.pickMultiImage(imageQuality: 80);
      if (picked.isNotEmpty) {
        final newFiles = picked.map((x) => File(x.path)).toList();
        setState(() {
          photoList.addAll(newFiles);
        });
      }
    } catch (e) {
      debugPrint("Error picking photos: $e");
    }
  }

  Future<void> pickSinglePhoto(List<File> photoList) async {
    try {
      final XFile? picked = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
      if (picked != null) {
        setState(() {
          photoList.add(File(picked.path));
        });
      }
    } catch (e) {
      debugPrint("Error picking photo: $e");
    }
  }

  Future<void> pickVideoForTicket(List<File> videoList) async {
    try {
      final XFile? picked = await _picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 5),
      );
      if (picked != null) {
        setState(() {
          videoList.add(File(picked.path));
        });
      }
    } catch (e) {
      debugPrint("Error picking video: $e");
    }
  }

  // -------------------------
  // NEW: Notification Methods
  // -------------------------
  void addNotification({
    required String type,
    required String title,
    required String message,
    String action = "",
    String priority = "medium",
  }) {
    setState(() {
      notifications.insert(0, {
        "id": DateTime.now().millisecondsSinceEpoch.toString(),
        "type": type,
        "title": title,
        "message": message,
        "time": DateTime.now(),
        "read": false,
        "action": action,
        "priority": priority,
      });
    });
  }

  void markNotificationAsRead(int index) {
    setState(() {
      notifications[index]['read'] = true;
    });
  }

  void markAllNotificationsAsRead() {
    setState(() {
      for (var notif in notifications) {
        notif['read'] = true;
      }
    });
  }

  void clearAllNotifications() {
    setState(() {
      notifications.clear();
    });
  }

  int get unreadNotificationCount {
    return notifications.where((n) => !n['read']).length;
  }

  // -------------------------
  // NEW: Smart Reminder Generation
  // -------------------------
  void generateSmartReminders() {
    if (!joinedPlan || planStartDate == null) return;
    
    // Clear existing auto-generated reminders
    notifications.removeWhere((n) => n['type'] == 'auto_payment' || 
                                   n['type'] == 'auto_service' || 
                                   n['type'] == 'auto_expiry');
    
    final now = DateTime.now();
    final expiryDate = planStartDate!.add(Duration(days: planDurationDays));
    
    // 1. Payment reminders
    if (paymentRemindersEnabled && currentMonthIndex < 12) {
      final nextPaymentMonth = currentMonthIndex + 1;
      final paymentDueDate = planStartDate!.add(Duration(days: (nextPaymentMonth - 1) * 30));
      
      if (now.isBefore(paymentDueDate)) {
        final daysUntilPayment = paymentDueDate.difference(now).inDays;
        if (daysUntilPayment <= daysBeforePaymentReminder) {
          addNotification(
            type: 'auto_payment',
            title: 'Payment Due Soon',
            message: 'Month $nextPaymentMonth payment is due in $daysUntilPayment days',
            action: 'Pay Now',
            priority: 'high',
          );
        }
      }
    }
    
    // 2. Service reminders
    if (serviceRemindersEnabled) {
      // Check for each product's last service date
      for (var product in products) {
        if (product['lastServiceDate'] != null) {
          final lastServiceDate = product['lastServiceDate'];
          final nextServiceDate = lastServiceDate.add(const Duration(days: 30));
          final daysUntilService = nextServiceDate.difference(now).inDays;
          
          if (daysUntilService <= daysBeforeServiceReminder && daysUntilService >= 0) {
            addNotification(
              type: 'auto_service',
              title: 'Service Due Soon',
              message: 'Monthly service for ${product['name']} is due in $daysUntilService days',
              action: 'Schedule Service',
              priority: 'medium',
            );
          }
        }
      }
    }
    
    // 3. Plan expiry reminder
    if (expiryRemindersEnabled) {
      final daysUntilExpiry = expiryDate.difference(now).inDays;
      if (daysUntilExpiry <= daysBeforeExpiryReminder && daysUntilExpiry >= 0) {
        addNotification(
          type: 'auto_expiry',
          title: 'Plan Expiry Alert',
          message: 'Your MPL plan expires in $daysUntilExpiry days',
          action: 'Renew Plan',
          priority: 'high',
        );
      }
    }
    
    // 4. Global claim limit reminder
    if (claimRemindersEnabled) {
      final totalClaims = globalTickets.length;
      if (totalClaims >= maxClaimsPerYear - 1) {
        final claimsLeft = maxClaimsPerYear - totalClaims;
        if (claimsLeft <= 1) {
          addNotification(
            type: 'auto_claim',
            title: 'Global Claim Limit Alert',
            message: claimsLeft == 0 
                ? 'You have used all your claims this year'
                : 'Only $claimsLeft claim(s) left this year',
            action: 'View Claims',
            priority: 'medium',
          );
        }
      }
    }
  }

  // -------------------------
  // NEW: Notification Actions
  // -------------------------
  void handleNotificationAction(int index) {
    final notification = notifications[index];
    final action = notification['action']?.toString().toLowerCase() ?? '';
    
    markNotificationAsRead(index);
    
    switch (action) {
      case 'make payment':
      case 'pay now':
        simulateNextMonthPayment();
        break;
      case 'schedule service':
        // Find first product that needs service
        for (var product in products) {
          final services = (product['serviceApplications'] as List<dynamic>).cast<String>();
          if (services.isNotEmpty) {
            showServiceApplicationWithMPLPlans(product['name'], services, product['id']);
            break;
          }
        }
        break;
      case 'view claims':
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Your Claims'),
            content: SizedBox(
              width: double.maxFinite,
              height: 200,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Global Tickets: ${globalTickets.length}/$maxClaimsPerYear claims used'),
                  const SizedBox(height: 16),
                  const Text('Recent Tickets:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: globalTickets.take(5).length,
                      itemBuilder: (context, index) {
                        final ticket = globalTickets[index];
                        return ListTile(
                          title: Text(ticket['title']),
                          subtitle: Text("Status: ${ticket['status']}"),
                          trailing: Icon(
                            ticket['status'] == 'Completed' ? Icons.check_circle : Icons.pending,
                            color: ticket['status'] == 'Completed' ? Colors.green : Colors.orange,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        );
        break;
      case 'renew plan':
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Renew Plan'),
            content: const Text('Contact customer service to renew your MPL plan.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        break;
      case 'view video':
        if (uploadedVideo != null && videoController != null) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Uploaded Video'),
              content: AspectRatio(
                aspectRatio: videoController!.value.aspectRatio,
                child: VideoPlayer(videoController!),
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    videoController!.value.isPlaying 
                        ? videoController!.pause() 
                        : videoController!.play();
                    setState(() {});
                  },
                  child: Text(videoController!.value.isPlaying ? 'Pause' : 'Play'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ],
            ),
          );
        }
        break;
    }
  }

  // -------------------------
  // NEW: Show Notification Settings
  // -------------------------
  void showNotificationSettings() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setInner) {
            return AlertDialog(
              title: const Text('Notification Settings'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SwitchListTile(
                      title: const Text('Payment Reminders'),
                      value: paymentRemindersEnabled,
                      onChanged: (value) {
                        setInner(() {
                          paymentRemindersEnabled = value;
                        });
                        setState(() {
                          paymentRemindersEnabled = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      title: const Text('Service Reminders'),
                      value: serviceRemindersEnabled,
                      onChanged: (value) {
                        setInner(() {
                          serviceRemindersEnabled = value;
                        });
                        setState(() {
                          serviceRemindersEnabled = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      title: const Text('Claim Reminders'),
                      value: claimRemindersEnabled,
                      onChanged: (value) {
                        setInner(() {
                          claimRemindersEnabled = value;
                        });
                        setState(() {
                          claimRemindersEnabled = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      title: const Text('Expiry Reminders'),
                      value: expiryRemindersEnabled,
                      onChanged: (value) {
                        setInner(() {
                          expiryRemindersEnabled = value;
                        });
                        setState(() {
                          expiryRemindersEnabled = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    const Text('Days before reminder:'),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Expanded(child: Text('Payment:')),
                        DropdownButton<int>(
                          value: daysBeforePaymentReminder,
                          onChanged: (value) {
                            setInner(() {
                              daysBeforePaymentReminder = value!;
                            });
                            setState(() {
                              daysBeforePaymentReminder = value!;
                            });
                          },
                          items: [1, 2, 3, 5, 7]
                              .map((day) => DropdownMenuItem(
                                    value: day,
                                    child: Text('$day days'),
                                  ))
                              .toList(),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Expanded(child: Text('Service:')),
                        DropdownButton<int>(
                          value: daysBeforeServiceReminder,
                          onChanged: (value) {
                            setInner(() {
                              daysBeforeServiceReminder = value!;
                            });
                            setState(() {
                              daysBeforeServiceReminder = value!;
                            });
                          },
                          items: [1, 3, 5, 7, 14]
                              .map((day) => DropdownMenuItem(
                                    value: day,
                                    child: Text('$day days'),
                                  ))
                              .toList(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // -------------------------
  // Join MPL flow - REMOVED FROM UI (but keeping logic for notifications)
  // -------------------------
  void joinMPLPlan() {
    if (selectedProduct == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a product before joining the plan.")),
      );
      return;
    }

    setState(() {
      joinedPlan = true;
      planStartDate = DateTime.now();
      paymentHistory.clear();
      currentMonthIndex = 0;
      
      // Initialize selected product with MPL plan
      selectedProduct!['totalPayments'] = 0;
      selectedProduct!['serviceLogs'] = ["Plan joined on ${DateFormat.yMMMd().format(planStartDate!)}"];
      selectedProduct!['lastServiceDate'] = planStartDate;
      
      // Simulate first month paid immediately upon joining
      _addPaymentRecord();
      
      // Add welcome notification
      addNotification(
        type: 'welcome',
        title: 'Welcome to MPL!',
        message: 'Your MPL plan has been activated for ${selectedProduct!['name']}',
        priority: 'info',
      );
    });
  }

  // -------------------------
  // Payment handling - REMOVED FROM UI (but keeping logic for notifications)
  // -------------------------
  void _addPaymentRecord() {
    if (paymentPaused) {
      return;
    }
    if (!joinedPlan) return;
    if (currentMonthIndex >= 12) {
      // Plan already fully paid / finished
      return;
    }
    currentMonthIndex++;
    final monthLabel = "Month $currentMonthIndex: Paid";
    setState(() {
      paymentHistory.add(monthLabel);
      if (selectedProduct != null) {
        selectedProduct!['totalPayments'] = currentMonthIndex;
      }
    });

    // Add payment confirmation notification
    addNotification(
      type: 'payment',
      title: 'Payment Confirmed',
      message: 'Month $currentMonthIndex payment received successfully',
      priority: 'info',
    );

    // If we reached month 12, show plan expiry reminder
    if (currentMonthIndex >= 12) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Plan payments complete for 12 months.")),
      );
      
      addNotification(
        type: 'milestone',
        title: 'Congratulations!',
        message: 'You have completed all 12 months of payments',
        priority: 'info',
      );
    }
    
    // Generate new reminders
    generateSmartReminders();
  }

  // Manual simulate next month (for demo/testing)
  void simulateNextMonthPayment() {
    if (!joinedPlan) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Join a plan first to simulate monthly payments.")),
      );
      return;
    }
    if (paymentPaused) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Payments are paused. Resume to continue.")),
      );
      return;
    }
    _addPaymentRecord();
  }

  void togglePaymentPause() {
    setState(() {
      paymentPaused = !paymentPaused;
      if (paymentPaused && autoPayEnabled) {
        // if paused, turn off auto-pay
        _stopAutoPay();
        
        // Add pause notification
        addNotification(
          type: 'payment',
          title: 'Payments Paused',
          message: 'Your monthly payments have been paused. Resume to continue.',
          action: 'Resume Payments',
          priority: 'medium',
        );
      } else if (!paymentPaused) {
        // Add resume notification
        addNotification(
          type: 'payment',
          title: 'Payments Resumed',
          message: 'Your monthly payments have been resumed.',
          priority: 'info',
        );
      }
    });
  }

  void toggleAutoPay() {
    if (!joinedPlan) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Join a plan first to enable auto-pay.")),
      );
      return;
    }
    setState(() {
      autoPayEnabled = !autoPayEnabled;
    });
    if (autoPayEnabled) {
      _startAutoPay();
      addNotification(
        type: 'payment',
        title: 'Auto-Pay Enabled',
        message: 'Automatic monthly payments have been enabled.',
        priority: 'info',
      );
    } else {
      _stopAutoPay();
      addNotification(
        type: 'payment',
        title: 'Auto-Pay Disabled',
        message: 'Automatic monthly payments have been disabled.',
        priority: 'info',
      );
    }
  }

  void _startAutoPay() {
    // Demo-mode: every 10 seconds simulate a month payment while autoPayEnabled is true
    autoPayTimer?.cancel();
    autoPayTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (!autoPayEnabled || paymentPaused || !joinedPlan) {
        timer.cancel();
      } else {
        if (currentMonthIndex >= 12) {
          timer.cancel();
          setState(() {
            autoPayEnabled = false;
          });
          return;
        }
        _addPaymentRecord();
      }
    });
  }

  void _stopAutoPay() {
    autoPayTimer?.cancel();
    autoPayTimer = null;
    setState(() {
      autoPayEnabled = false;
    });
  }

  // -------------------------
  // Service / Ticket system - GLOBAL TICKETS
  // -------------------------
  void addMonthlyService() {
    if (!joinedPlan || selectedProduct == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Join plan and select a product to add service logs.")),
      );
      return;
    }
    
    final serviceLog = "Monthly Service Completed on ${DateFormat.yMMMd().add_jm().format(DateTime.now())}";
    
    setState(() {
      selectedProduct!['serviceLogs'].add(serviceLog);
      selectedProduct!['lastServiceDate'] = DateTime.now();
    });
    
    // Add service notification
    addNotification(
      type: 'service',
      title: 'Service Completed',
      message: 'Monthly service for ${selectedProduct!['name']} has been completed',
      priority: 'info',
    );
    
    generateSmartReminders();
  }

  // GLOBAL TICKET CREATION
  void createGlobalTicket({
    required String productId,
    required String title,
    required String description,
    List<File> photos = const [],
    List<File> videos = const [],
  }) {
    if (!joinedPlan) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Join plan before filing a service request.")));
      return;
    }

    if (globalTickets.length >= maxClaimsPerYear) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Global claim limit reached for this year.")));
      return;
    }

    _globalTicketCounter++;
    final ticket = {
      "id": "GT-$_globalTicketCounter",
      "productId": productId,
      "productName": products.firstWhere((p) => p['id'] == productId)['name'],
      "title": title,
      "description": description,
      "photos": photos,
      "videos": videos,
      "status": "Pending",
      "createdAt": DateTime.now(),
    };

    setState(() {
      globalTickets.add(ticket);
      
      // Also add to product's service logs
      final product = products.firstWhere((p) => p['id'] == productId);
      final serviceLog = "Global Ticket ${ticket['id']} created: $title";
      product['serviceLogs'].add(serviceLog);
    });

    // Add ticket notification
    addNotification(
      type: 'ticket',
      title: 'New Service Request',
      message: 'Global Ticket ${ticket['id']} for ${ticket['productName']}: $title has been created',
      action: 'View Ticket',
      priority: 'high',
    );

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Global Ticket ${ticket['id']} created for ${ticket['productName']}.")));
    
    generateSmartReminders();
  }

  void markGlobalTicketCompleted(int ticketIndex) {
    final ticket = globalTickets[ticketIndex];
    
    setState(() {
      ticket['status'] = 'Completed';
      ticket['completedAt'] = DateTime.now();
      
      // Also add to product's service logs
      final product = products.firstWhere((p) => p['id'] == ticket['productId']);
      final serviceLog = "Global Ticket ${ticket['id']} completed on ${DateFormat.yMMMd().add_jm().format(DateTime.now())}";
      product['serviceLogs'].add(serviceLog);
    });
    
    // Add ticket completion notification
    addNotification(
      type: 'ticket',
      title: 'Ticket Completed',
      message: 'Global Ticket ${ticket['id']} for ${ticket['productName']} has been resolved',
      priority: 'info',
    );
  }

  // -------------------------
  // Helpers: Plan countdown / expiry
  // -------------------------
  Duration getRemainingDuration() {
    if (planStartDate == null) return Duration.zero;
    final expiry = planStartDate!.add(Duration(days: planDurationDays));
    final remaining = expiry.difference(DateTime.now());
    return remaining.isNegative ? Duration.zero : remaining;
  }

  String formatDurationShort(Duration d) {
    final days = d.inDays;
    final hours = d.inHours % 24;
    final minutes = d.inMinutes % 60;
    return "${days}d ${hours}h ${minutes}m";
  }

  int getPlanElapsedMonths() {
    if (planStartDate == null) return 0;
    final months = ((DateTime.now().difference(planStartDate!).inDays) / 30).floor();
    return months.clamp(0, 12);
  }

  // -------------------------
  // NEW: Individual Product Annual Summary
  // -------------------------
  Map<String, dynamic> computeProductSummary(Map<String, dynamic> product) {
    // Count tickets for this specific product from global tickets
    final productTickets = globalTickets.where((t) => t['productId'] == product['id']).toList();
    final serviceLogs = (product['serviceLogs'] as List<dynamic>).cast<String>();
    
    int totalTickets = productTickets.length;
    int completedTickets = productTickets.where((t) => t['status'] == 'Completed').length;
    int pendingTickets = totalTickets - completedTickets;
    int totalServiceVisits = serviceLogs.length;
    int totalPayments = product['totalPayments'] ?? 0;
    num claimsLeft = (maxClaimsPerYear - totalTickets).clamp(0, maxClaimsPerYear);

    // Product health score heuristic
    int health = 100;
    health -= pendingTickets * 10; // -10 per pending ticket
    health -= (12 - totalPayments) * 2; // -2 per missing payment (if joined)
    health = health.clamp(0, 100);

    return {
      "totalPayments": totalPayments,
      "totalServiceVisits": totalServiceVisits,
      "totalTickets": totalTickets,
      "completedTickets": completedTickets,
      "pendingTickets": pendingTickets,
      "claimsUsed": totalTickets,
      "claimsLeft": claimsLeft,
      "productHealth": health,
      "lastServiceDate": product['lastServiceDate'],
    };
  }

  // -------------------------
  // UI: GLOBAL Ticket creation dialog with Image/Video Upload
  // -------------------------
  void showCreateGlobalTicketDialog(String productId) {
    final product = products.firstWhere((p) => p['id'] == productId);
    final titleController = TextEditingController();
    final descController = TextEditingController();
    List<File> localPhotos = [];
    List<File> localVideos = [];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setInner) {
          Future<void> addPhotoLocal() async {
            final XFile? picked = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
            if (picked != null) {
              final f = File(picked.path);
              setInner(() {
                localPhotos.add(f);
              });
            }
          }

          Future<void> addVideoLocal() async {
            await pickVideoForTicket(localVideos);
            setInner(() {});
          }

          return AlertDialog(
            title: Text("Create Global Ticket for ${product['name']}"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(labelText: "Ticket Title"),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: descController,
                    decoration: const InputDecoration(labelText: "Description"),
                    minLines: 3,
                    maxLines: 5,
                  ),
                  const SizedBox(height: 16),
                  
                  // Image Upload Section
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Upload Images:", style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              ElevatedButton.icon(
                                onPressed: addPhotoLocal,
                                icon: const Icon(Icons.photo, size: 18),
                                label: const Text("Add Photos"),
                                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC21807)),
                              ),
                              const SizedBox(width: 8),
                              Text("${localPhotos.length} image(s)"),
                            ],
                          ),
                          if (localPhotos.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 80,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                children: localPhotos.map((f) {
                                  return Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Stack(
                                      children: [
                                        Image.file(f, width: 80, height: 80, fit: BoxFit.cover),
                                        Positioned(
                                          top: 0,
                                          right: 0,
                                          child: GestureDetector(
                                            onTap: () {
                                              setInner(() {
                                                localPhotos.remove(f);
                                              });
                                            },
                                            child: Container(
                                              decoration: const BoxDecoration(
                                                color: Colors.black54,
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(Icons.close, size: 16, color: Colors.white),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // Video Upload Section
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Upload Videos:", style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              ElevatedButton.icon(
                                onPressed: addVideoLocal,
                                icon: const Icon(Icons.videocam, size: 18),
                                label: const Text("Add Video"),
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                              ),
                              const SizedBox(width: 8),
                              Text("${localVideos.length} video(s)"),
                            ],
                          ),
                          if (localVideos.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text("${localVideos.length} video file(s) attached"),
                          ],
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 12),
                  Text("Global claims used: ${globalTickets.length}/$maxClaimsPerYear", style: TextStyle(
                    color: globalTickets.length >= maxClaimsPerYear ? Colors.red : Colors.black,
                    fontWeight: FontWeight.bold,
                  )),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  final title = titleController.text.trim();
                  final desc = descController.text.trim();
                  if (title.isEmpty || desc.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please provide title & description")));
                    return;
                  }
                  createGlobalTicket(
                    productId: productId,
                    title: title,
                    description: desc,
                    photos: localPhotos,
                    videos: localVideos,
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC21807)),
                child: const Text("Create Ticket"),
              ),
            ],
          );
        });
      },
    );
  }

  // -------------------------
  // Lifecycle
  // -------------------------
  @override
  void dispose() {
    videoController?.dispose();
    autoPayTimer?.cancel();
    super.dispose();
  }

  // -------------------------
  // NEW: Notification UI Components
  // -------------------------
  Widget _buildNotificationBadge() {
    if (unreadNotificationCount == 0) {
      return const SizedBox.shrink();
    }
    
    return Positioned(
      right: 8,
      top: 8,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: const Color(0xFFC21807),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          unreadNotificationCount > 9 ? '9+' : unreadNotificationCount.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem(int index) {
    final notification = notifications[index];
    final isRead = notification['read'] ?? false;
    
    Color priorityColor;
    switch (notification['priority']) {
      case 'high':
        priorityColor = Colors.red;
        break;
      case 'medium':
        priorityColor = Colors.orange;
        break;
      case 'info':
      default:
        priorityColor = const Color(0xFFC21807);
    }
    
    IconData typeIcon;
    switch (notification['type']) {
      case 'payment':
        typeIcon = Icons.payments;
        break;
      case 'service':
        typeIcon = Icons.build;
        break;
      case 'ticket':
        typeIcon = Icons.support_agent;
        break;
      case 'welcome':
        typeIcon = Icons.celebration;
        break;
      case 'video':
        typeIcon = Icons.video_camera_back;
        break;
      default:
        typeIcon = Icons.notifications;
    }
    
    return Card(
      color: isRead ? Colors.white : const Color(0xFFF8F9FA),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: priorityColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(typeIcon, color: priorityColor),
        ),
        title: Text(
          notification['title'],
          style: TextStyle(
            fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(notification['message']),
            const SizedBox(height: 4),
            Text(
              DateFormat('MMM d, h:mm a').format(notification['time']),
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        trailing: notification['action'] != null && notification['action'].isNotEmpty
            ? ElevatedButton(
                onPressed: () => handleNotificationAction(index),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC21807),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                ),
                child: Text(
                  notification['action'],
                  style: const TextStyle(fontSize: 12),
                ),
              )
            : null,
        onTap: () {
          markNotificationAsRead(index);
          if (notification['action'] != null && notification['action'].isNotEmpty) {
            handleNotificationAction(index);
          }
        },
      ),
    );
  }

  // -------------------------
  // NEW: Build Product Annual Summary Card (COMBINED WITH PRODUCT CARD)
  // -------------------------
  Widget _buildProductAnnualSummary(Map<String, dynamic> product) {
    final summary = computeProductSummary(product);
    final productTickets = globalTickets.where((t) => t['productId'] == product['id']).toList();
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.only(top: 12, left: 8, right: 8, bottom: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Annual Summary",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFC21807),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => showCreateGlobalTicketDialog(product['id']),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC21807),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  ),
                  child: const Text("Create Ticket", style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            
            // Health Score
            Row(
              children: [
                const Icon(Icons.health_and_safety, size: 16, color: Color(0xFFC21807)),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Health Score: ${summary['productHealth']}%", style: const TextStyle(fontSize: 12)),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: summary['productHealth'] / 100.0,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          summary['productHealth'] > 70 ? Colors.green :
                          summary['productHealth'] > 40 ? Colors.orange : Colors.red,
                        ),
                        minHeight: 6,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            
            // Stats Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              childAspectRatio: 1.5,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              children: [
                _buildStatItemSmall("Payments", "${summary['totalPayments']}/12", Icons.payments),
                _buildStatItemSmall("Services", "${summary['totalServiceVisits']}", Icons.build),
                _buildStatItemSmall("Tickets", "${summary['totalTickets']}", Icons.support_agent),
                _buildStatItemSmall("Claims", "${summary['claimsUsed']}", Icons.assignment),
              ],
            ),
            const SizedBox(height: 8),
            
            // Recent Tickets
            if (productTickets.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Recent Tickets:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  const SizedBox(height: 4),
                  ...productTickets.take(2).map((ticket) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 4),
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: ticket['status'] == 'Completed' ? Colors.green : Colors.orange,
                            child: Text(
                              ticket['id'].toString().split('-').last,
                              style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(ticket['title'], style: const TextStyle(fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                                Text("Status: ${ticket['status']}", style: const TextStyle(fontSize: 10, color: Colors.grey)),
                              ],
                            ),
                          ),
                          ticket['status'] == 'Pending'
                              ? GestureDetector(
                                  onTap: () {
                                    final ticketIndex = globalTickets.indexWhere((t) => t['id'] == ticket['id']);
                                    markGlobalTicketCompleted(ticketIndex);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Text("Done", style: TextStyle(fontSize: 10, color: Colors.white)),
                                  ),
                                )
                              : const Icon(Icons.check, color: Colors.green, size: 16),
                        ],
                      ),
                    );
                  }),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItemSmall(String label, String value, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: const Color(0xFFC21807)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  // -------------------------
  // NEW: Build Product Card with Service, Warranty & Support, and Video Buttons
  // -------------------------
  Widget _buildProductCard(Map<String, dynamic> product) {
    final selected = selectedProduct != null && selectedProduct!['id'] == product['id'];
    final services = (product['serviceApplications'] as List<dynamic>).cast<String>();
    
    return Card(
      elevation: selected ? 4 : 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          // Product Card Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image and Basic Info
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage(product['image']),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            product['priceLabel'],
                            style: const TextStyle(
                              color: Color(0xFFC21807),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Chip(
                                label: Text(product['category']),
                                backgroundColor: const Color(0xFFC21807).withOpacity(0.1),
                              ),
                              const SizedBox(width: 8),
                              Chip(
                                label: Text(product['brand']),
                                backgroundColor: const Color(0xFFC21807).withOpacity(0.1),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (selected)
                      const Icon(Icons.check_circle, color: Colors.green, size: 28)
                  ],
                ),
                const SizedBox(height: 12),
                
                // Product Description
                Text(
                  product['desc'],
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 12),
                
                // Service, Warranty & Support, and Video Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => showServiceApplicationWithMPLPlans(product['name'], services, product['id']),
                        icon: const Icon(Icons.build_circle, size: 18),
                        label: const Text("Service"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => showWarrantySupportDialog(product['name']),
                        icon: const Icon(Icons.security, size: 18),
                        label: const Text("Warranty"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => showProductVideoUploadDialog(product['name']),
                        icon: const Icon(Icons.video_camera_back, size: 18),
                        label: const Text("Video"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Annual Summary Section (COMBINED)
          _buildProductAnnualSummary(product),
        ],
      ),
    );
  }

  // -------------------------
  // Build UI - REMOVED MPL PAGE SECTION
  // -------------------------
  @override
  Widget build(BuildContext context) {
    getRemainingDuration();
    
    // Generate reminders periodically
    Timer(const Duration(seconds: 30), () {
      if (joinedPlan) {
        generateSmartReminders();
      }
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDD0),
      appBar: AppBar(
        title: const Text("Product Management Dashboard"),
        backgroundColor: const Color(0xFFC21807),
        actions: [
          // Notification Icon with Badge
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return StatefulBuilder(
                        builder: (context, setInner) {
                          return AlertDialog(
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Notifications'),
                                Row(
                                  children: [
                                    if (unreadNotificationCount > 0)
                                      IconButton(
                                        icon: const Icon(Icons.mark_email_read, size: 20),
                                        onPressed: () {
                                          markAllNotificationsAsRead();
                                          setInner(() {});
                                        },
                                        tooltip: 'Mark all as read',
                                      ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_sweep, size: 20),
                                      onPressed: () {
                                        clearAllNotifications();
                                        setInner(() {});
                                      },
                                      tooltip: 'Clear all',
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            content: SizedBox(
                              width: double.maxFinite,
                              height: 400,
                              child: notifications.isEmpty
                                  ? const Center(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.notifications_none, size: 60, color: Colors.grey),
                                          SizedBox(height: 16),
                                          Text('No notifications'),
                                        ],
                                      ),
                                    )
                                  : ListView.builder(
                                      itemCount: notifications.length,
                                      itemBuilder: (context, index) {
                                        return _buildNotificationItem(index);
                                      },
                                    ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Close'),
                              ),
                              ElevatedButton(
                                onPressed: showNotificationSettings,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFC21807),
                                ),
                                child: const Text('Settings'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  );
                },
              ),
              _buildNotificationBadge(),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.article),
            onPressed: () {
              // show plan agreement / terms
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text("MPL Agreement & Terms"),
                    content: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: mplPlan.entries.map((e) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.check_circle, color: Color(0xFFC21807)),
                                const SizedBox(width: 10),
                                Expanded(child: Text(e.value)),
                              ],
                            )
                          );
                        }, ).toList(),
                      ),
                    ),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close"))
                    ],
                  );
                },
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- NEW: Search Bar ----------------
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Search products...",
                        prefixIcon: const Icon(Icons.search, color: Color(0xFFC21807)),
                        suffixIcon: searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () => filterProducts(''),
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Color(0xFFC21807)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Color(0xFFC21807), width: 2),
                        ),
                      ),
                      onChanged: filterProducts,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Found ${filteredProducts.length} products",
                          style: const TextStyle(color: Colors.black54, fontSize: 12),
                        ),
                        if (searchQuery.isNotEmpty)
                          Chip(
                            label: Text('Search: "$searchQuery"'),
                            backgroundColor: const Color(0xFFC21807).withOpacity(0.1),
                            deleteIconColor: const Color(0xFFC21807),
                            onDeleted: () => filterProducts(''),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),

            // ---------------- Quick Stats Bar ----------------
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Icon(Icons.notifications, color: Color(0xFFC21807)),
                        const SizedBox(height: 4),
                        Text('$unreadNotificationCount', style: const TextStyle(fontWeight: FontWeight.bold)),
                        const Text('Alerts', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    Column(
                      children: [
                        const Icon(Icons.payments, color: Color(0xFFC21807)),
                        const SizedBox(height: 4),
                        Text('${globalTickets.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        const Text('Tickets', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    Column(
                      children: [
                        const Icon(Icons.support_agent, color: Color(0xFFC21807)),
                        const SizedBox(height: 4),
                        Text('${products.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        const Text('Products', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    Column(
                      children: [
                        const Icon(Icons.health_and_safety, color: Color(0xFFC21807)),
                        const SizedBox(height: 4),
                        Text(
                             '${products.fold<double>(0.0, (sum, product) {
                               final health = computeProductSummary(product)['productHealth'] ?? 0;
                               return sum + health;
                               }) ~/ products.length}%',
                               style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                        const Text('Avg Health', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),

            // ---------------- Product Selection (COMBINED LAYOUT) ----------------
            const Text("All Products",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFC21807))),
            const SizedBox(height: 10),
            
            if (filteredProducts.isEmpty)
              const Center(
                child: Column(
                  children: [
                    Icon(Icons.search_off, size: 60, color: Colors.grey),
                    SizedBox(height: 16),
                    Text('No products found'),
                    Text('Try a different search term', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              )
            else
              Column(
                children: filteredProducts.map((product) {
                  return _buildProductCard(product);
                }).toList(),
              ),

            const SizedBox(height: 18),

            // ---------------- NEW: Upcoming Reminders ----------------
            if (notifications.isNotEmpty)
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Upcoming Reminders",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFC21807)),
                          ),
                          IconButton(
                            icon: const Icon(Icons.settings, size: 20),
                            onPressed: showNotificationSettings,
                            tooltip: 'Notification Settings',
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Column(
                        children: notifications.take(3).map((notification) {
                          final index = notifications.indexOf(notification);
                          return _buildNotificationItem(index);
                        }).toList(),
                      ),
                      if (notifications.length > 3)
                        Align(
                          alignment: Alignment.center,
                          child: TextButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('All Notifications'),
                                  content: SizedBox(
                                    width: double.maxFinite,
                                    height: 400,
                                    child: ListView.builder(
                                      itemCount: notifications.length,
                                      itemBuilder: (context, index) {
                                        return _buildNotificationItem(index);
                                      },
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Close'),
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: const Text('View All'),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 30),
            
            // Note: MPL Page section has been removed as requested
            // Note: Warranty & Support Levels section has been moved to the Warranty button dialog
            // Note: Video Upload section has been included in Warranty & Support dialog
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}