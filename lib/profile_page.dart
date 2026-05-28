import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum PAB',
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const ProfilePage(),
    const MoviePage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: "Movie",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// ================= HOME / PROFILE =================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAEAEA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,

        title: const Text(
          "PRAKTIKUM PAB",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 30),

          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.blue[100],

            child: const CircleAvatar(
              radius: 55,
              backgroundImage:
              AssetImage("assets/images/profile.jpeg"),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "Christina Michela",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          Container(
            margin:
            const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),

            child: const Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.school,
                        color: Colors.blue),
                    SizedBox(width: 15),
                    Text("PAB 2026"),
                  ],
                ),

                SizedBox(height: 20),

                Row(
                  children: [
                    Icon(Icons.badge,
                        color: Colors.blue),
                    SizedBox(width: 15),
                    Text("1462300042"),
                  ],
                ),

                SizedBox(height: 20),

                Row(
                  children: [
                    Icon(Icons.phone,
                        color: Colors.blue),
                    SizedBox(width: 15),
                    Text("081234567890"),
                  ],
                ),

                SizedBox(height: 20),

                Row(
                  children: [
                    Icon(Icons.email,
                        color: Colors.blue),
                    SizedBox(width: 15),
                    Text("christina@gmail.com"),
                  ],
                ),

                SizedBox(height: 20),

                Row(
                  children: [
                    Icon(Icons.location_on,
                        color: Colors.blue),
                    SizedBox(width: 15),
                    Text("Surabaya"),
                  ],
                ),

                SizedBox(height: 20),

                Row(
                  children: [
                    Icon(Icons.camera_alt,
                        color: Colors.blue),
                    SizedBox(width: 15),
                    Text("@christinamichela"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= MOVIE PAGE =================
class MoviePage extends StatelessWidget {
  const MoviePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> films = [
      {
        "title": "Spider Man",
        "image": "assets/images/film1.jpg"
      },
      {
        "title": "Avengers",
        "image": "assets/images/film2.jpg"
      },
      {
        "title": "Batman",
        "image": "assets/images/film3.jpg"
      },
      {
        "title": "Joker",
        "image": "assets/images/film4.jpg"
      },
      {
        "title": "Marvel",
        "image": "assets/images/film1.jpg"
      },
      {
        "title": "DC Movie",
        "image": "assets/images/film2.jpg"
      },
      {
        "title": "Interstellar",
        "image": "assets/images/film3.jpg"
      },
      {
        "title": "Avatar",
        "image": "assets/images/film4.jpg"
      },
      {
        "title": "Frozen",
        "image": "assets/images/film1.jpg"
      },
      {
        "title": "Moana",
        "image": "assets/images/film2.jpg"
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,

        title: const Text(
          "PRAKTIKUM PAB",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),

        child: GridView.builder(
          itemCount: films.length,

          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.1,
          ),

          itemBuilder: (context, index) {
            return Column(
              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [
                ClipRRect(
                  borderRadius:
                  BorderRadius.circular(10),

                  child: Image.asset(
                    films[index]["image"]!,
                    height: 100,
                    width: 75,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 5),

                SizedBox(
                  width: 80,
                  child: Text(
                    films[index]["title"]!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}