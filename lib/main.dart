import 'package:flutter/material.dart';

void main() {
  runApp(const CampusConnectApp());
}

class CampusConnectApp extends StatefulWidget {
  const CampusConnectApp({super.key});

  @override
  State<CampusConnectApp> createState() => _CampusConnectAppState();
}

class _CampusConnectAppState extends State<CampusConnectApp> {
  bool isLoggedIn = false;
  String studentName = "Campus Student";

  void login(String name) {
    setState(() {
      studentName = name.isEmpty ? "Campus Student" : name;
      isLoggedIn = true;
    });
  }

  void logout() {
    setState(() {
      isLoggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "CampusConnect",
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B4BDB)),
        scaffoldBackgroundColor: const Color(0xFFF7F7FC),
      ),
      home: isLoggedIn
          ? CampusHomePage(studentName: studentName, onLogout: logout)
          : LoginPage(onLogin: login),
    );
  }
}

class LoginPage extends StatefulWidget {
  final Function(String) onLogin;

  const LoginPage({super.key, required this.onLogin});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassword = true;

  void loginUser() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showMessage("Please enter email and password.");
      return;
    }

    final name = email.split("@").first;
    widget.onLogin(name);
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 35),
              const Center(
                child: CircleAvatar(
                  radius: 48,
                  backgroundColor: Color(0xFFEDE9FE),
                  child: Icon(Icons.school, color: Color(0xFF5B4BDB), size: 52),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Welcome Back!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 29, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Login to explore events and clubs.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF6B7280)),
              ),
              const SizedBox(height: 35),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: inputDecoration(
                  "Email Address",
                  Icons.email_outlined,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                decoration: inputDecoration("Password", Icons.lock_outline)
                    .copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(
                          hidePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                      ),
                    ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: loginUser,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5B4BDB),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  "Login",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("New to CampusConnect? "),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SignUpPage(onSignUp: widget.onLogin),
                        ),
                      );
                    },
                    child: const Text("Create Account"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SignUpPage extends StatefulWidget {
  final Function(String) onSignUp;

  const SignUpPage({super.key, required this.onSignUp});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassword = true;

  void createAccount() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      showMessage("Please fill all fields.");
      return;
    }

    if (!email.contains("@")) {
      showMessage("Please enter a valid email address.");
      return;
    }

    if (password.length < 4) {
      showMessage("Password must contain at least 4 characters.");
      return;
    }

    widget.onSignUp(name);
    Navigator.pop(context);
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Account"),
        backgroundColor: const Color(0xFF5B4BDB),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 15),
              const Icon(
                Icons.person_add_alt_1,
                size: 65,
                color: Color(0xFF5B4BDB),
              ),
              const SizedBox(height: 15),
              const Text(
                "Join CampusConnect",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: nameController,
                decoration: inputDecoration("Full Name", Icons.person_outline),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: inputDecoration(
                  "College Email Address",
                  Icons.email_outlined,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                decoration:
                    inputDecoration(
                      "Create Password",
                      Icons.lock_outline,
                    ).copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(
                          hidePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                      ),
                    ),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: createAccount,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5B4BDB),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  "Create Account",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

InputDecoration inputDecoration(String label, IconData icon) {
  return InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon, color: const Color(0xFF5B4BDB)),
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Color(0xFF5B4BDB), width: 2),
    ),
  );
}

class CampusHomePage extends StatefulWidget {
  final String studentName;
  final VoidCallback onLogout;

  const CampusHomePage({
    super.key,
    required this.studentName,
    required this.onLogout,
  });

  @override
  State<CampusHomePage> createState() => _CampusHomePageState();
}

class _CampusHomePageState extends State<CampusHomePage> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> events = [
    {
      "title": "Flutter UI Workshop",
      "category": "Tech",
      "date": "28 June",
      "time": "10:00 AM",
      "place": "Seminar Hall A",
      "icon": Icons.code,
      "color": const Color(0xFF5B4BDB),
      "saved": false,
      "registered": false,
    },
    {
      "title": "Campus Football League",
      "category": "Sports",
      "date": "30 June",
      "time": "4:00 PM",
      "place": "University Ground",
      "icon": Icons.sports_soccer,
      "color": const Color(0xFF16A34A),
      "saved": false,
      "registered": false,
    },
    {
      "title": "Cultural Night 2026",
      "category": "Cultural",
      "date": "02 July",
      "time": "6:30 PM",
      "place": "Open Air Theatre",
      "icon": Icons.music_note,
      "color": const Color(0xFFEA580C),
      "saved": false,
      "registered": false,
    },
    {
      "title": "Photography Walk",
      "category": "Workshop",
      "date": "05 July",
      "time": "7:00 AM",
      "place": "Main Gate",
      "icon": Icons.camera_alt,
      "color": const Color(0xFFDB2777),
      "saved": false,
      "registered": false,
    },
  ];

  final List<Map<String, dynamic>> clubs = [
    {
      "name": "Coding Club",
      "description": "Build projects, attend hackathons, and learn new tech.",
      "icon": Icons.code,
      "color": const Color(0xFF5B4BDB),
      "joined": false,
    },
    {
      "name": "Dance Club",
      "description": "Practice dance styles and perform at college events.",
      "icon": Icons.music_note,
      "color": const Color(0xFFDB2777),
      "joined": false,
    },
    {
      "name": "Sports Club",
      "description": "Join sports activities, tournaments, and fitness events.",
      "icon": Icons.sports_basketball,
      "color": const Color(0xFF16A34A),
      "joined": false,
    },
    {
      "name": "Photography Club",
      "description": "Learn photography and capture campus memories.",
      "icon": Icons.camera_alt,
      "color": const Color(0xFFEA580C),
      "joined": false,
    },
  ];

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void toggleSaved(Map<String, dynamic> event) {
    setState(() {
      event["saved"] = !event["saved"];
    });

    showMessage(
      event["saved"]
          ? "${event["title"]} saved successfully!"
          : "${event["title"]} removed from saved events.",
    );
  }

  void registerEvent(Map<String, dynamic> event) {
    setState(() {
      event["registered"] = true;
    });

    showMessage("You registered for ${event["title"]}!");
  }

  void toggleClub(Map<String, dynamic> club) {
    setState(() {
      club["joined"] = !club["joined"];
    });

    showMessage(
      club["joined"]
          ? "You joined ${club["name"]}!"
          : "You left ${club["name"]}.",
    );
  }

  Widget eventCard(Map<String, dynamic> event) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: (event["color"] as Color).withOpacity(0.15),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              event["icon"] as IconData,
              color: event["color"] as Color,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EventDetailsPage(
                      event: event,
                      onRegister: () => registerEvent(event),
                    ),
                  ),
                ).then((_) => setState(() {}));
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event["title"] as String,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "${event["date"]} • ${event["time"]}",
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    event["place"] as String,
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: () => toggleSaved(event),
            icon: Icon(
              event["saved"] == true ? Icons.bookmark : Icons.bookmark_border,
              color: event["color"] as Color,
            ),
          ),
        ],
      ),
    );
  }

  Widget infoBox(String number, String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 10),
          Text(
            number,
            style: TextStyle(
              color: color,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(label, style: const TextStyle(color: Color(0xFF6B7280))),
        ],
      ),
    );
  }

  Widget homeScreen() {
    final registeredCount = events
        .where((event) => event["registered"] == true)
        .length;

    final joinedCount = clubs.where((club) => club["joined"] == true).length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            "Hello, ${widget.studentName}! 👋",
            style: const TextStyle(color: Color(0xFF6B7280), fontSize: 16),
          ),
          const SizedBox(height: 5),
          const Text(
            "Discover campus life",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF5B4BDB), Color(0xFF8B5CF6)],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Explore. Connect.\nGrow.",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Find events and join clubs on campus.",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.school, color: Colors.white, size: 65),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: infoBox(
                  "$registeredCount",
                  "Registered",
                  Icons.event_available,
                  const Color(0xFF5B4BDB),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: infoBox(
                  "$joinedCount",
                  "Clubs Joined",
                  Icons.groups,
                  const Color(0xFF16A34A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),
          const Text(
            "Featured Events",
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          ...events.take(3).map(eventCard),
        ],
      ),
    );
  }

  Widget eventsScreen() {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Upcoming Events",
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Tap an event to view details and register.",
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 20),
          ...events.map(eventCard),
        ],
      ),
    );
  }

  Widget clubsScreen() {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Campus Clubs",
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Join a club and meet students with similar interests.",
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 20),
          ...clubs.map(
            (club) => Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 27,
                        backgroundColor: (club["color"] as Color).withOpacity(
                          0.15,
                        ),
                        child: Icon(
                          club["icon"] as IconData,
                          color: club["color"] as Color,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          club["name"] as String,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    club["description"] as String,
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => toggleClub(club),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: club["joined"] == true
                            ? Colors.grey.shade200
                            : club["color"] as Color,
                        foregroundColor: club["joined"] == true
                            ? Colors.black87
                            : Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        club["joined"] == true ? "Joined ✓" : "Join Club",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget savedScreen() {
    final savedEvents = events
        .where((event) => event["saved"] == true)
        .toList();

    if (savedEvents.isEmpty) {
      return const SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.bookmark_border, size: 75, color: Color(0xFF9CA3AF)),
              SizedBox(height: 15),
              Text(
                "No saved events yet",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6),
              Text(
                "Bookmark events to see them here.",
                style: TextStyle(color: Color(0xFF6B7280)),
              ),
            ],
          ),
        ),
      );
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Saved Events",
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ...savedEvents.map(eventCard),
        ],
      ),
    );
  }

  Widget profileScreen() {
    final joinedClubs = clubs.where((club) => club["joined"] == true).length;

    final registeredEvents = events
        .where((event) => event["registered"] == true)
        .length;

    final savedEvents = events.where((event) => event["saved"] == true).length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFFEDE9FE),
              child: Icon(Icons.person, size: 55, color: Color(0xFF5B4BDB)),
            ),
          ),
          const SizedBox(height: 14),
          Center(
            child: Text(
              widget.studentName,
              style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
          ),
          const Center(
            child: Text(
              "Explore • Connect • Participate",
              style: TextStyle(color: Color(0xFF6B7280)),
            ),
          ),
          const SizedBox(height: 28),
          infoBox(
            "$registeredEvents",
            "Events Registered",
            Icons.event_available,
            const Color(0xFF5B4BDB),
          ),
          const SizedBox(height: 14),
          infoBox(
            "$joinedClubs",
            "Clubs Joined",
            Icons.groups,
            const Color(0xFF16A34A),
          ),
          const SizedBox(height: 14),
          infoBox(
            "$savedEvents",
            "Saved Events",
            Icons.bookmark,
            const Color(0xFFEA580C),
          ),
          const SizedBox(height: 25),
          OutlinedButton.icon(
            onPressed: widget.onLogout,
            icon: const Icon(Icons.logout),
            label: const Text("Logout"),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: const BorderSide(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      homeScreen(),
      eventsScreen(),
      clubsScreen(),
      savedScreen(),
      profileScreen(),
    ];

    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.event_outlined),
            selectedIcon: Icon(Icons.event),
            label: "Events",
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups),
            label: "Clubs",
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline),
            selectedIcon: Icon(Icons.bookmark),
            label: "Saved",
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class EventDetailsPage extends StatelessWidget {
  final Map<String, dynamic> event;
  final VoidCallback onRegister;

  const EventDetailsPage({
    super.key,
    required this.event,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    final bool registered = event["registered"] == true;
    final Color eventColor = event["color"] as Color;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Event Details"),
        backgroundColor: eventColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: eventColor.withOpacity(0.15),
                child: Icon(
                  event["icon"] as IconData,
                  size: 50,
                  color: eventColor,
                ),
              ),
            ),
            const SizedBox(height: 25),
            Text(
              event["title"] as String,
              style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 18),
            detailRow(Icons.category_outlined, "Category", event["category"]),
            detailRow(Icons.calendar_month, "Date", event["date"]),
            detailRow(Icons.access_time, "Time", event["time"]),
            detailRow(Icons.location_on_outlined, "Location", event["place"]),
            const SizedBox(height: 22),
            const Text(
              "About this event",
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Join this campus event to learn new skills, meet other students, "
              "and make your college experience more exciting.",
              style: TextStyle(
                color: Color(0xFF6B7280),
                height: 1.5,
                fontSize: 15,
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: registered
                    ? null
                    : () {
                        onRegister();
                        Navigator.pop(context);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: eventColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: Text(
                  registered ? "Already Registered ✓" : "Register Now",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailRow(IconData icon, String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 0),
          Icon(icon, color: const Color(0xFF5B4BDB)),
          const SizedBox(width: 12),
          Text("$title: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(
              value.toString(),
              style: const TextStyle(color: Color(0xFF6B7280)),
            ),
          ),
        ],
      ),
    );
  }
}
