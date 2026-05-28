import 'package:flutter/material.dart';

class DetailMoviePage extends StatelessWidget {
  final String movieName;
  final String imagePath;

  const DetailMoviePage({
    super.key,
    required this.movieName,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        backgroundColor: Colors.white,

        iconTheme: const IconThemeData(
          color: Colors.black,
        ),

        centerTitle: true,

        title: Text(
          movieName,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),

              child: Image.asset(
                imagePath,
                width: 220,
                height: 320,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              movieName,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,

                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 15,
                ),
              ),

              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "$movieName berhasil dipilih",
                    ),
                  ),
                );
              },

              child: const Text(
                "Play",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}