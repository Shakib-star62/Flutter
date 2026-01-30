// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'dart:math';
import 'package:intl/intl.dart';

/* ================= AGENT MODEL ================= */

class Agent {
  final String id;
  final String name;
  final String role;
  final String email;
  final String phone;
  final String address;

  Agent({
    String? id,
    required this.name,
    required this.role,
    required this.email,
    required this.phone,
    required this.address,
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();
}

/* ================= USER MODEL ================= */

class ApplicationUser {
  final String id;
  final String name;
  final String email;
  final int productsSold;
  final String userType;
  final DateTime joinDate;

  ApplicationUser({
    String? id,
    required this.name,
    required this.email,
    int? productsSold,
    required this.userType,
    DateTime? joinDate,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        productsSold = productsSold ?? Random().nextInt(100) + 1,
        joinDate = joinDate ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'productsSold': productsSold,
      'userType': userType,
      'joinDate': DateFormat('dd/MM/yyyy').format(joinDate),
    };
  }
}

/* ================= PERFORMANCE MODEL ================= */

class AgentPerformance {
  final int luckyDrawsWon;
  final int cashbackOffersGiven;
  final int schemesCompleted;
  final int productsSold;
  final int totalCommission;
  final double rating;
  final DateTime joinDate;

  AgentPerformance({
    required this.luckyDrawsWon,
    required this.cashbackOffersGiven,
    required this.schemesCompleted,
    required this.productsSold,
    required this.totalCommission,
    required this.rating,
    required this.joinDate,
  });
}

/* ================= VIEW USERS PAGE ================= */

class ViewUsersPage extends StatefulWidget {
  final Agent agent;

  const ViewUsersPage({super.key, required this.agent});

  @override
  State<ViewUsersPage> createState() => _ViewUsersPageState();
}

class _ViewUsersPageState extends State<ViewUsersPage> {
  final Random _random = Random();
  final List<ApplicationUser> _randomUsers = [];

  // Sample user names for random generation
  final List<String> _userNames = [
    'Rajesh Kumar',
    'Priya Sharma',
    'Amit Patel',
    'Sneha Reddy',
    'Vikram Singh',
    'Anjali Gupta',
    'Sanjay Verma',
    'Pooja Mehta',
    'Rahul Desai',
    'Neha Joshi',
    'Arun Tiwari',
    'Meera Nair',
    'Karan Malhotra',
    'Sunita Rao',
    'Deepak Choudhary'
  ];

  final List<String> _userTypes = [
    'Sales'
  ];

  @override
  void initState() {
    super.initState();
    _generateRandomUsers();
  }

  void _generateRandomUsers() {
    setState(() {
      _randomUsers.clear();
      // Generate 6-7 random users
      final count = 6 + _random.nextInt(2); // 6 or 7 users

      for (int i = 0; i < count; i++) {
        final randomName = _userNames[_random.nextInt(_userNames.length)];
        final randomUserType = _userTypes[_random.nextInt(_userTypes.length)];
        final randomEmail =
            '${randomName.toLowerCase().replaceAll(' ', '.')}@email.com';
        final randomSales = 1 + _random.nextInt(100); // 1 to 100 products

        _randomUsers.add(ApplicationUser(
          name: randomName,
          email: randomEmail,
          productsSold: randomSales,
          userType: randomUserType,
        ));
      }
    });
  }

  void _refreshUsers() {
    _generateRandomUsers();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text('Refreshed users list'),
          duration: Duration(seconds: 1)),
    );
  }

  void _deleteAllUsers() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete All Users'),
        content: const Text(
            'Are you sure you want to delete all users information?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _randomUsers.clear();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('All users deleted successfully'),
                    duration: Duration(seconds: 2)),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Users - ${widget.agent.name}'),
        backgroundColor: const Color(0xFFC21807),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'refresh',
            onPressed: _refreshUsers,
            backgroundColor: Colors.blue,
            mini: true,
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'delete_all',
            onPressed: _deleteAllUsers,
            backgroundColor: Colors.red,
            child: const Icon(Icons.delete),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header Card
            Card(
              elevation: 4,
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Agent: ${widget.agent.name}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                        Text(
                          widget.agent.role,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Total Users: ${_randomUsers.length}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${_randomUsers.fold(0, (sum, user) => sum + user.productsSold)} Total Sales',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 20),

            // Users List Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Users List',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Chip(
                  label: Text('${_randomUsers.length} Users'),
                  backgroundColor: Colors.blue[100],
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Users List
            Expanded(
              child: _randomUsers.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.group_off,
                            size: 80,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'No Users Available',
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Click Refresh to generate random users',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _randomUsers.length,
                      itemBuilder: (context, index) {
                        final user = _randomUsers[index];
                        final salesColor = _getSalesColor(user.productsSold);

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          elevation: 2,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: _getUserColor(user.userType),
                              child: Text(
                                user.name[0],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(
                              user.name,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(user.email),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Chip(
                                      label: Text(user.userType),
                                      backgroundColor:
                                          _getUserColor(user.userType)
                                              // ignore: duplicate_ignore
                                              // ignore: deprecated_member_use
                                              .withOpacity(0.2),
                                      labelStyle: TextStyle(
                                          color: _getUserColor(user.userType)),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: salesColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: salesColor.withOpacity(0.3)),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.shopping_cart,
                                            size: 14,
                                            color: salesColor,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '${user.productsSold} products',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: salesColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Sold',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                Text(
                                  '${user.productsSold}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Sales Summary Card
            if (_randomUsers.isNotEmpty) ...[
              const SizedBox(height: 10),
              Card(
                color: Colors.green[50],
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Total Products Sold',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${_randomUsers.fold(0, (sum, user) => sum + user.productsSold)} products',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Average per User',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            (_randomUsers.fold(0, (sum, user) => sum + user.productsSold) / _randomUsers.length).toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getUserColor(String userType) {
    switch (userType) {
      case 'Sales User':
        return Colors.purple;
      default:
        return Colors.green;
    }
  }

  Color _getSalesColor(int salesCount) {
    if (salesCount >= 80) return Colors.green;
    if (salesCount >= 50) return Colors.orange;
    return Colors.red;
  }
}

/* ================= AGENTS LIST PAGE ================= */

class AgentsListPage extends StatefulWidget {
  const AgentsListPage({super.key});

  @override
  State<AgentsListPage> createState() => _AgentsListPageState();
}

class _AgentsListPageState extends State<AgentsListPage> {
  List<Agent> agents = [
    Agent(
        name: 'Rahul Kumar',
        role: 'Sales Agent',
        email: 'rahul@gmail.com',
        phone: '9876543210',
        address: 'Delhi, India'),
    Agent(
        name: 'Ayesha Khan',
        role: 'Sales Agent',
        email: 'ayesha@gmail.com',
        phone: '9876543211',
        address: 'Mumbai, India'),
    Agent(
        name: 'Suresh Reddy',
        role: 'Sales Agent',
        email: 'suresh@gmail.com',
        phone: '9876543212',
        address: 'Hyderabad, India'),
    Agent(
        name: 'Priya Sharma',
        role: 'Sales Agent',
        email: 'priya@gmail.com',
        phone: '9876543213',
        address: 'Bangalore, India'),
    Agent(
        name: 'Vikram Singh',
        role: 'Sales Agent',
        email: 'vikram@gmail.com',
        phone: '9876543214',
        address: 'Pune, India'),
    Agent(
        name: 'Anjali Patel',
        role: 'Sales Agent',
        email: 'anjali@gmail.com',
        phone: '9876543215',
        address: 'Ahmedabad, India'),
  ];

  List<Agent> filteredAgents = [];
  final TextEditingController searchController = TextEditingController();
  String selectedRoleFilter = 'All';

  @override
  void initState() {
    super.initState();
    filteredAgents = agents;
    searchController.addListener(filterAgents);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void filterAgents() {
    final query = searchController.text.toLowerCase().trim();
    setState(() {
      filteredAgents = agents.where((a) {
        final matchesSearch = query.isEmpty ||
            a.name.toLowerCase().contains(query) ||
            a.role.toLowerCase().contains(query) ||
            a.email.toLowerCase().contains(query) ||
            a.phone.contains(query) ||
            a.address.toLowerCase().contains(query);

        final matchesRole =
            selectedRoleFilter == 'All' || a.role == selectedRoleFilter;

        return matchesSearch && matchesRole;
      }).toList();
    });
  }

  void deleteAgent(Agent agent) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Agent'),
        content: Text('Are you sure you want to delete ${agent.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                agents.removeWhere((a) => a.id == agent.id);
                filterAgents();
              });
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void editAgent(Agent agent) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddAgentForm(
          onSubmit: (editedAgent) {
            setState(() {
              final index = agents.indexWhere((a) => a.id == agent.id);
              if (index != -1) {
                agents[index] = editedAgent;
              }
              filterAgents();
            });
          },
          agentToEdit: agent,
        ),
      ),
    );
  }

  void addNewAgent(Agent agent) {
    setState(() {
      agents.insert(0, agent);
      filterAgents();
    });
  }

  AgentPerformance generateRandomPerformance() {
    final r = Random();
    return AgentPerformance(
      luckyDrawsWon: r.nextInt(20) + 1,
      cashbackOffersGiven: r.nextInt(50) + 10,
      schemesCompleted: r.nextInt(30) + 5,
      productsSold: r.nextInt(100) + 20,
      totalCommission: r.nextInt(50000) + 5000,
      rating: (r.nextDouble() * 2 + 3),
      joinDate: DateTime.now().subtract(Duration(days: r.nextInt(365) + 30)),
    );
  }

  void openAgentDetails(Agent agent) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AgentDetailsPage(
          agent: agent,
          performance: generateRandomPerformance(),
        ),
      ),
    );
  }

  void openViewUsers(Agent agent) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ViewUsersPage(agent: agent),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AGENTS LIST'),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit feature coming soon')),
              );
            },
            icon: const Icon(Icons.edit),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Delete feature coming soon')),
              );
            },
            icon: const Icon(Icons.delete),
            color: Colors.red,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFC21807),
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddAgentForm(onSubmit: addNewAgent),
            ),
          );
        },
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search agents...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();
                          filterAgents();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          // Role Filter Chips
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: Wrap(
              spacing: 8.0,
              children: [
                const Text('Filter by Role: '),
                ...['All', 'Sales Agent'].map((role) {
                  return FilterChip(
                    label: Text(role),
                    selected: selectedRoleFilter == role,
                    onSelected: (selected) {
                      setState(() {
                        selectedRoleFilter = selected ? role : 'All';
                        filterAgents();
                      });
                    },
                  );
                }),
              ],
            ),
          ),
          // Agents List
          Expanded(
            child: filteredAgents.isEmpty
                ? const Center(
                    child: Text(
                      'No agents found',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filteredAgents.length,
                    itemBuilder: (c, i) {
                      final a = filteredAgents[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFFC21807),
                            child: Text(a.name[0],
                                style: const TextStyle(color: Colors.white)),
                          ),
                          title: Text(a.name),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a.role),
                              Text(a.email),
                            ],
                          ),
                          isThreeLine: true,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // View Users Button
                              IconButton(
                                icon:
                                    const Icon(Icons.group, color: Colors.blue),
                                tooltip: 'View Users',
                                onPressed: () => openViewUsers(a),
                              ),
                              PopupMenuButton(
                                icon: const Icon(Icons.more_vert),
                                itemBuilder: (context) => [
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: Row(
                                      children: [
                                        Icon(Icons.edit, size: 20),
                                        SizedBox(width: 8),
                                        Text('Edit'),
                                      ],
                                    ),
                                  ),
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        Icon(Icons.delete,
                                            color: Colors.red, size: 20),
                                        SizedBox(width: 8),
                                        Text('Delete',
                                            style:
                                                TextStyle(color: Colors.red)),
                                      ],
                                    ),
                                  ),
                                ],
                                onSelected: (value) {
                                  if (value == 'edit') {
                                    editAgent(a);
                                  } else if (value == 'delete') {
                                    deleteAgent(a);
                                  }
                                },
                              ),
                            ],
                          ),
                          onTap: () => openAgentDetails(a),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/* ================= AGENT DETAILS ================= */

class AgentDetailsPage extends StatelessWidget {
  final Agent agent;
  final AgentPerformance performance;
  late final DateFormat dateFormat;

  AgentDetailsPage({
    super.key,
    required this.agent,
    required this.performance,
  }) {
    dateFormat = DateFormat('dd MMM yyyy');
  }

  void _openViewUsersPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ViewUsersPage(agent: agent),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(agent.name),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.edit),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'view_users',
        onPressed: () => _openViewUsersPage(context),
        backgroundColor: Colors.blue,
        child: const Icon(Icons.group),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Agent Info Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Agent Information',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow('Role', agent.role),
                    _buildInfoRow('Email', agent.email),
                    _buildInfoRow('Phone', agent.phone),
                    _buildInfoRow('Address', agent.address),

                    // View Users Button
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => _openViewUsersPage(context),
                      icon: const Icon(Icons.group),
                      label: const Text('View Random Users'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        minimumSize: const Size(double.infinity, 48),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Performance Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Performance Metrics',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 08),

                    // Performance Grid
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 1,
                      childAspectRatio: 1,
                      crossAxisSpacing: 05,
                      mainAxisSpacing: 05,
                      children: [
                        _buildMetricCard(
                          'Products Sold',
                          '${performance.productsSold}',
                          Icons.shopping_cart,
                          color: const Color.fromARGB(255, 251, 18, 18),
                        ),
                        _buildMetricCard(
                          'Total Commission',
                          '₹${performance.totalCommission}',
                          Icons.attach_money,
                          color: const Color.fromARGB(255, 251, 18, 18),
                        ),
                        _buildMetricCard(
                          'Rating',
                          performance.rating.toStringAsFixed(1),
                          Icons.star,
                          color: const Color.fromARGB(255, 251, 18, 18),
                        ),
                        _buildMetricCard(
                          'Lucky Draws Won',
                          '${performance.luckyDrawsWon}',
                          Icons.card_giftcard,
                          color: const Color.fromARGB(255, 251, 18, 18),
                        ),
                        _buildMetricCard(
                          'Schemes Completed',
                          '${performance.schemesCompleted}',
                          Icons.check_circle,
                          color: const Color.fromARGB(255, 251, 18, 18),
                        ),
                        _buildMetricCard(
                          'Cashback Offers Given',
                          '${performance.cashbackOffersGiven}',
                          Icons.currency_rupee,
                          color: const Color.fromARGB(255, 251, 18, 18),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Additional Info
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSmallInfoCard(
                          'Join Date',
                          dateFormat.format(performance.joinDate),
                          Icons.calendar_today,
                        ),
                        _buildSmallInfoCard(
                          'Days Active',
                          '${DateTime.now().difference(performance.joinDate).inDays}',
                          Icons.access_time,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
  
  Widget _buildMetricCard(String title, String value, IconData icon,
      {Color color = Colors.blue}) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 8),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                  fontSize: 16, color: Color.fromARGB(255, 14, 13, 13)),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallInfoCard(String title, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(icon, size: 24, color: Colors.grey),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: const TextStyle(
                  fontSize: 12, color: Color.fromARGB(255, 244, 3, 3)),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= ADD/EDIT AGENT FORM ================= */

class AddAgentForm extends StatefulWidget {
  final Function(Agent) onSubmit;
  final Agent? agentToEdit;

  const AddAgentForm({
    super.key,
    required this.onSubmit,
    this.agentToEdit,
  });

  @override
  State<AddAgentForm> createState() => _AddAgentFormState();
}

class _AddAgentFormState extends State<AddAgentForm> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final roleController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.agentToEdit != null) {
      nameController.text = widget.agentToEdit!.name;
      roleController.text = widget.agentToEdit!.role;
      emailController.text = widget.agentToEdit!.email;
      phoneController.text = widget.agentToEdit!.phone;
      addressController.text = widget.agentToEdit!.address;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    roleController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  void submit() {
    if (_formKey.currentState!.validate()) {
      widget.onSubmit(
        Agent(
          name: nameController.text,
          role: roleController.text,
          email: emailController.text,
          phone: phoneController.text,
          address: addressController.text,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.agentToEdit == null ? 'Add Agent' : 'Edit Agent'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                controller: nameController,
                label: 'Name',
                icon: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: roleController,
                label: 'Role',
                icon: Icons.work,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter role';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: emailController,
                label: 'Email',
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter email';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: phoneController,
                label: 'Phone',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter phone number';
                  }
                  if (value.length < 10) {
                    return 'Please enter a valid phone number (min 10 digits)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildTextField(
                controller: addressController,
                label: 'Address',
                icon: Icons.location_on,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC21807),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  widget.agentToEdit == null ? 'SAVE AGENT' : 'UPDATE AGENT',
                  style: const TextStyle(fontSize: 16),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
    );
  }
}