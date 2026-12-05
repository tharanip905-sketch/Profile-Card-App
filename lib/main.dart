import 'package:flutter/material.dart';

void main() {
  runApp(const LaaraApp());
}

const purple = Color(0xFFB58AFF);
const deepPurple = Color(0xFF8152C9);
const bg = Color(0xFF100D18);
const surface = Color(0xFF1D1729);

class LaaraApp extends StatelessWidget {
  const LaaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Laara Portfolio',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

// LOGIN PAGE

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController(text: 'demo@example.com');
  final password = TextEditingController();
  bool hidePassword = true;
  String error = '';

  void login() {
    if (email.text.trim() == 'demo@example.com' &&
        password.text == 'password123') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const PersonalPage(),
        ),
      );
    } else {
      setState(() {
        error = 'Invalid email or password';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF171024),
              Color(0xFF100D18),
              Color(0xFF241333),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              width: 390,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: purple.withOpacity(.3)),
                boxShadow: [
                  BoxShadow(
                    color: purple.withOpacity(.12),
                    blurRadius: 30,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'LAARA',
                    style: TextStyle(
                      color: purple,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 5,
                    ),
                  ),
                  const SizedBox(height: 25),
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: Color(0xFF38234E),
                    child: Icon(
                      Icons.lock_outline,
                      color: purple,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Welcome back',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Log in to view your personal details.',
                    style: TextStyle(color: Colors.white60),
                  ),
                  const SizedBox(height: 28),
                  TextField(
                    controller: email,
                    decoration: const InputDecoration(
                      labelText: 'Email address',
                      prefixIcon: Icon(Icons.email_outlined),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: password,
                    obscureText: hidePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(
                          hidePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                      ),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  if (error.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(error, style: const TextStyle(color: Colors.redAccent)),
                  ],
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: deepPurple,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Log in'),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'DEMO CREDENTIALS\n'
                    'demo@example.com  •  password123',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white54,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// PERSONAL DETAILS PAGE

class PersonalPage extends StatelessWidget {
  const PersonalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
              (route) => false,
            ),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: 420,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: purple.withOpacity(.25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: deepPurple,
                      child: Text(
                        'L',
                        style: TextStyle(fontSize: 28),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Laara',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Flutter Developer',
                          style: TextStyle(color: purple),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const DetailTile(
                  icon: Icons.email_outlined,
                  title: 'Email',
                  value: 'demo@example.com',
                ),
                const DetailTile(
                  icon: Icons.phone_outlined,
                  title: 'Phone',
                  value: '+91 98765 43210',
                ),
                const DetailTile(
                  icon: Icons.location_on_outlined,
                  title: 'Location',
                  value: 'Chennai, Tamil Nadu',
                ),
                const DetailTile(
                  icon: Icons.school_outlined,
                  title: 'Education',
                  value: 'B.Sc. Computer Science',
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PortfolioPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.explore),
                    label: const Text('Explore Laara portfolio'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: deepPurple,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DetailTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const DetailTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2038),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: purple),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white54)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// MAIN PORTFOLIO

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  int selected = 0;

  final pages = const [
    HomeSection(),
    AboutSection(),
    SkillsSection(),
    ProjectsSection(),
    ContactSection(),
  ];

  final titles = ['Home', 'About', 'Skills', 'Projects', 'Contact'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'LAARA',
          style: TextStyle(
            color: purple,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Personal details',
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PersonalPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: Row(
        children: [
          if (MediaQuery.of(context).size.width >= 700)
            NavigationRail(
              selectedIndex: selected,
              onDestinationSelected: (i) => setState(() => selected = i),
              backgroundColor: surface,
              labelType: NavigationRailLabelType.all,
              selectedIconTheme: const IconThemeData(color: purple),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.home_outlined),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.person_outline),
                  label: Text('About'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.code),
                  label: Text('Skills'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.work_outline),
                  label: Text('Projects'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.mail_outline),
                  label: Text('Contact'),
                ),
              ],
            ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: SingleChildScrollView(
                key: ValueKey(selected),
                padding: const EdgeInsets.all(22),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 950),
                    child: pages[selected],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar:
          MediaQuery.of(context).size.width < 700
              ? NavigationBar(
                  selectedIndex: selected,
                  onDestinationSelected: (i) => setState(() => selected = i),
                  backgroundColor: surface,
                  indicatorColor: purple.withOpacity(.2),
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.person_outline),
                      label: 'About',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.code),
                      label: 'Skills',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.work_outline),
                      label: 'Projects',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.mail_outline),
                      label: 'Contact',
                    ),
                  ],
                )
              : null,
    );
  }
}

// REUSABLE SECTION CARD

class SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const SectionCard({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: purple.withOpacity(.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: purple,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

// HOME

class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF382052), Color(0xFF21152F)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 25,
            runSpacing: 25,
            children: [
              const SizedBox(
                width: 450,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FLUTTER DEVELOPER • CREATIVE DESIGNER',
                      style: TextStyle(color: purple, fontSize: 12),
                    ),
                    SizedBox(height: 18),
                    Text(
                      "Hi, I'm Laara",
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'I design and build delightful digital experiences '
                      'with Flutter, thoughtful details, and a little '
                      'bit of magic.',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white70,
                        height: 1.7,
                      ),
                    ),
                    SizedBox(height: 18),
                    Text(
                      '✦ Flutter Developer\n'
                      '✦ UI Designer\n'
                      '✦ Creative Thinker',
                      style: TextStyle(height: 1.8),
                    ),
                  ],
                ),
              ),
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: deepPurple,
                  border: Border.all(color: purple, width: 4),
                ),
                child: const Icon(
                  Icons.person,
                  size: 100,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const SectionCard(
          title: 'A little intro',
          child: Text(
            "Building ideas into experiences.\n\n"
            "I'm Laara, a Flutter developer who loves thoughtful "
            "design and creating useful digital experiences. "
            "Welcome to my portfolio!",
            style: TextStyle(height: 1.8, color: Colors.white70),
          ),
        ),
      ],
    );
  }
}

// ABOUT

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SectionCard(
          title: 'About Laara',
          child: Text(
            'A developer who loves making technology feel human.\n\n'
            'I am Laara, a Flutter developer based in Chennai. '
            'I enjoy turning ideas into polished, easy-to-use apps. '
            'I care about clean code, playful details, and building '
            'experiences that make moments feel special.',
            style: TextStyle(height: 1.8, color: Colors.white70),
          ),
        ),
        SectionCard(
          title: 'Learning journey',
          child: Column(