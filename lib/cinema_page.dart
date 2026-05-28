import 'package:flutter/material.dart';
import 'detail_movie_page.dart';
import 'profile_page.dart';

class CinemaPage extends StatefulWidget {
  const CinemaPage({super.key});

  @override
  State<CinemaPage> createState() => _CinemaPageState();
}

class _CinemaPageState extends State<CinemaPage> {
  int selectedIndex = 1;

  final List<Map<String, String>> daftarFilm = [
    {
      "judul": "Spider Man",
      "gambar": "assets/images/film1.jpg",
    },
    {
      "judul": "Avengers",
      "gambar": "assets/images/film2.jpg",
    },
    {
      "judul": "Batman",
      "gambar": "assets/images/film3.jpg",
    },
    {
      "judul": "Joker",
      "gambar": "assets/images/film4.jpg",
    },
    {
      "judul": "Spider Man 2",
      "gambar": "assets/images/film1.jpg",
    },
    {
      "judul": "Avengers Endgame",
      "gambar": "assets/images/film2.jpg",
    },
    {
      "judul": "Batman Dark",
      "gambar": "assets/images/film3.jpg",
    },
    {
      "judul": "Joker 2",
      "gambar": "assets/images/film4.jpg",
    },
    {
      "judul": "Marvel",
      "gambar": "assets/images/film2.jpg",
    },
    {
      "judul": "DC Movie",
      "gambar": "assets/images/film3.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,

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
          itemCount: daftarFilm.length,

          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.1,
          ),

          itemBuilder: (context, index) {
            return movieCard(
              context,
              daftarFilm[index]["judul"]!,
              daftarFilm[index]["gambar"]!,
            );
          },
        ),
      ),

      // NAVIGATION BAR
      bottomNavigationBar: Container(
        height: 65,
        color: const Color(0xff1f2a44),

        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.spaceAround,

          children: [
            navItem(
              icon: Icons.home,
              label: "Home",
              index: 0,
            ),

            navItem(
              icon: Icons.movie,
              label: "Movie",
              index: 1,
            ),

            navItem(
              icon: Icons.person,
              label: "Profile",
              index: 2,
            ),
          ],
        ),
      ),
    );
  }

  // ITEM NAVBAR
  Widget navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    bool isActive = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });

        if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
              const ProfilePage(),
            ),
          );
        }
      },

      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [
          Icon(
            icon,
            color: isActive
                ? Colors.white
                : Colors.white70,
          ),

          const SizedBox(height: 3),

          Text(
            label,

            style: TextStyle(
              color: isActive
                  ? Colors.white
                  : Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // CARD FILM
  Widget movieCard(
      BuildContext context,
      String title,
      String image,
      ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailMoviePage(
              movieName: title,
              imagePath: image,
            ),
          ),
        );
      },

      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [
          ClipRRect(
            borderRadius:
            BorderRadius.circular(8),

            child: Image.asset(
              image,
              height: 95,
              width: 70,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 6),

          SizedBox(
            width: 80,

            child: Text(
              title,
              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}