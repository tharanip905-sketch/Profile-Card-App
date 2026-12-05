import 'package:flutter/material.dart';

void main() {
  runApp(const LaaraApp());
}

class LaaraApp extends StatelessWidget {
  const LaaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Laara Portfolio',
      theme: ThemeData.dark(),
      home: const LaaraHome(),
    );
  }
}

class LaaraHome extends StatefulWidget {
  const LaaraHome({super.key});

  @override
  State<LaaraHome> createState() => _LaaraHomeState();
}

class _LaaraHomeState extends State<LaaraHome> {
  final ScrollController scrollController = ScrollController();

  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  void scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
    }
  }

  final Color purple = const Color(0xFFB66CFF);
  final Color background = const Color(0xFF090912);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: const Color(0xFF11111F),
        elevation: 0,
        title: const Text(
          'LAARA.',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
            color: Color(0xFFB66CFF),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => scrollTo(aboutKey),
            icon: const Icon(Icons.person_outline),
          ),
          IconButton(
            onPressed: () => scrollTo(skillsKey),
            icon: const Icon(Icons.code),
          ),
          IconButton(
            onPressed: () => scrollTo(projectsKey),
            icon: const Icon(Icons.work_outline),
          ),
          IconButton(
            onPressed: () => scrollTo(contactKey),
            icon: const Icon(Icons.mail_outline),
          ),
          const SizedBox(width: 12),
        ],
      ),

      body: SingleChildScrollView(
        controller: scrollController,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // HOME SECTION
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(35),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF292044),
                          Color(0xFF11111F),
                        ],
                      ),
                      border: Border.all(
                        color: Color(0xFF7542A8),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "HELLO, WELCOME TO MY WORLD",
                          style: TextStyle(
                            color: Color(0xFFB66CFF),
                            letterSpacing: 3,
                          ),
                        ),
                        const SizedBox(height: 25),

                        const Text(
                          "I'm LAARA",
                          style: TextStyle(
                            fontSize: 45,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "Flutter Developer & Creative Designer",
                          style: TextStyle(
                            fontSize: 20,
                            color: Color(0xFFB66CFF),
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "I create beautiful digital experiences "
                          "with creativity, passion and technology.",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.white70,
                            height: 1.8,
                          ),
                        ),

                        const SizedBox(height: 30),

                        ElevatedButton(
                          onPressed: () => scrollTo(projectsKey),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF9B5DE5),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 18,
                            ),
                          ),
                          child: const Text("Explore My Work"),
                        ),

                        const SizedBox(height: 25),

                        Center(
                          child: CircleAvatar(
                            radius: 55,
                            backgroundColor: Color(0xFF9B5DE5),
                            child: Icon(
                              Icons.person,
                              size: 65,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 65),

                  // ABOUT SECTION
                  sectionTitle("ABOUT ME", aboutKey),

                  const SizedBox(height: 20),

                  const Text(
                    "I'm Laara, a passionate developer who loves "
                    "creating modern websites and applications. "
                    "I enjoy learning new technologies and turning "
                    "creative ideas into reality.",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      height: 1.9,
                    ),
                  ),

                  const SizedBox(height: 65),

                  // SKILLS SECTION
                  sectionTitle("MY SKILLS", skillsKey),

                  const SizedBox(height: 25),

                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    children: const [
                      SkillCard("Flutter", Icons.phone_android),
                      SkillCard("Dart", Icons.code),
                      SkillCard("HTML", Icons.html),
                      SkillCard("CSS", Icons.palette),
                      SkillCard("UI Design", Icons.design_services),
                      SkillCard("Firebase", Icons.cloud),
                    ],
                  ),

                  const SizedBox(height: 65),

                  // PROJECTS SECTION
                  sectionTitle("MY PROJECTS", projectsKey),

                  const SizedBox(height: 25),

                  const ProjectCard(
                    title: "Portfolio Website",
                    description:
                        "A modern personal portfolio built with Flutter.",
                    icon: Icons.web,
                  ),

                  const ProjectCard(
                    title: "Creative UI Design",
                    description:
                        "A beautiful and responsive user interface design.",
                    icon: Icons.dashboard,
                  ),

                  const ProjectCard(
                    title: "Mobile Application",
                    description:
                        "A creative mobile application concept.",
                    icon: Icons.phone_android,
                  ),

                  const SizedBox(height: 65),

                  // CONTACT SECTION
                  sectionTitle("CONTACT ME", contactKey),

                  const SizedBox(height: 20),

                  const Text(
                    "Let's create something amazing together!",
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const ContactItem(
                    icon: Icons.person,
                    text: "Laara",
                  ),

                  const ContactItem(
                    icon: Icons.email,
                    text: "Add your email address here",
                  ),

                  const ContactItem(
                    icon: Icons.location_on,
                    text: "India",
                  ),

                  const SizedBox(height: 55),

                  const Center(
                    child: Text(
                      "Designed with ❤️ by LAARA",
                      style: TextStyle(
                        color: Color(0xFFB66CFF),
                        letterSpacing: 2,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title, GlobalKey key) {
    return Container(
      key: key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB66CFF),
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            height: 3,
            width: 65,
            color: const Color(0xFF9B5DE5),
          ),
        ],
      ),
    );
  }
}

// SKILL CARD
class SkillCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const SkillCard(this.title, this.icon, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 135,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF19182B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF7542A8),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 32,
            color: const Color(0xFFB66CFF),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// PROJECT CARD
class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF19182B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF7542A8),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 40,
            color: const Color(0xFFB66CFF),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white60,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// CONTACT ITEM
class ContactItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const ContactItem({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFFB66CFF),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}