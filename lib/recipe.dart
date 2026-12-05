import 'package:flutter/material.dart';

class Recipe extends StatelessWidget {
  final String title;
  final String ingredients;
  final String preparation;
  final String difficulty;

  const Recipe({
    super.key,
    required this.title,
    required this.ingredients,
    required this.preparation,
    required this.difficulty,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF8F3),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF1E7DE),
        foregroundColor: const Color(0xFF362820),
        centerTitle: true,
        title: Text(
          title,
          style: const TextStyle(
            fontFamily: 'Arial',
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            width: 360,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  title == 'Avocado Toast'
                      ? 'assets/breakfast.JPG'
                      : title == 'Chicken with Rice and Vegetables'
                      ? 'assets/lunch.JPG'
                      : title == 'Grilled Chicken'
                      ? 'assets/dinner.JPG'
                      : 'assets/dessert.JPG',
                  width: 360,
                  height: 200,
                  fit: BoxFit.cover,
                ),

                const SizedBox(height: 20),

                Text(
                  'Difficulty: $difficulty',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF86543D),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Ingredients',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF86543D),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  ingredients,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.8,
                    color: Color(0xFF362820),
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  'Preparation',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF86543D),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  preparation,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.8,
                    color: Color(0xFF362820),
                  ),
                ),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF86543D),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      'Back',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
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