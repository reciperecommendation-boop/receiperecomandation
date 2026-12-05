import 'package:flutter/material.dart';
import 'recipe.dart';

class Home extends StatefulWidget {
  final String name;

  const Home({super.key, this.name = 'user'});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String selectedMeal = '';
  String selectedDifficulty = 'All';

  bool changeBackground = false;

  Widget mealButton(String meal) {
    final bool selected = selectedMeal == meal;

    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: selected
              ? const Color(0xFF86543D)
              : const Color(0xFFF1E7DE),
          foregroundColor:
          selected ? Colors.white : Colors.brown.shade900,
          padding: const EdgeInsets.all(10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () {
          setState(() {
            selectedMeal = selected ? '' : meal;
          });
        },
        child: Column(
          children: [
            Image.asset(
              'assets/${meal.toLowerCase()}.JPG',
              width: 130,
              height: 80,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 8),
            Text(meal),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const heading = TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
    );

    final showBreakfast =
        selectedMeal == 'Breakfast' &&
            (selectedDifficulty == 'All' ||
                selectedDifficulty == 'Easy');

    final showLunch =
        selectedMeal == 'Lunch' &&
            (selectedDifficulty == 'All' ||
                selectedDifficulty == 'Medium');

    final showChicken =
        selectedMeal == 'Dinner' &&
            (selectedDifficulty == 'All' ||
                selectedDifficulty == 'Hard');

    final showCake =
        selectedMeal == 'Dessert' &&
            (selectedDifficulty == 'All' ||
                selectedDifficulty == 'Easy');

    return Scaffold(
      backgroundColor: changeBackground
          ? const Color(0xFFF1E7DE)
          : const Color(0xFFFBF8F3),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: 360,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome, ${widget.name}! 👋',
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF362820),
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text('What would you like to cook?'),

                  const SizedBox(height: 24),

                  // Background Checkbox
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Change background color'),
                    value: changeBackground,
                    activeColor: const Color(0xFF86543D),
                    onChanged: (value) {
                      setState(() {
                        changeBackground = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 15),

                  // Difficulty Dropdown
                  const Text(
                    'Choose difficulty level',
                    style: heading,
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    value: selectedDifficulty,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'All',
                        child: Text('All Levels'),
                      ),
                      DropdownMenuItem(
                        value: 'Easy',
                        child: Text('Easy'),
                      ),
                      DropdownMenuItem(
                        value: 'Medium',
                        child: Text('Medium'),
                      ),
                      DropdownMenuItem(
                        value: 'Hard',
                        child: Text('Hard'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedDifficulty = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 24),

                  const Text('Choose a meal', style: heading),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      mealButton('Breakfast'),
                      const SizedBox(width: 10),
                      mealButton('Lunch'),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      mealButton('Dinner'),
                      const SizedBox(width: 10),
                      mealButton('Dessert'),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Breakfast Recipe
                  if (showBreakfast)
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const Recipe(
                              title: 'Avocado Toast',
                              difficulty: 'Easy',
                              ingredients:
                              '2 slices of bread\n'
                                  '1 ripe avocado\n'
                                  'Salt and pepper\n'
                                  '1 teaspoon lemon juice',
                              preparation:
                              '1. Toast the bread.\n'
                                  '2. Mash the avocado.\n'
                                  '3. Add salt, pepper and lemon juice.\n'
                                  '4. Spread the avocado on the toast.',
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Avocado Toast - Easy',
                      ),
                    ),

                  // Lunch Recipe
                  if (showLunch)
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const Recipe(
                              title: 'Chicken with Rice and Vegetables',
                              difficulty: 'Medium',
                              ingredients:
                              '1 chicken breast\n'
                                  '1/2 cup uncooked rice\n'
                                  '1 cup mixed vegetables\n'
                                  '1 tablespoon olive oil\n'
                                  'Salt and pepper',
                              preparation:
                              '1. Cook the rice in water.\n'
                                  '2. Season the chicken with salt and pepper.\n'
                                  '3. Brush with oil and grill until fully cooked.\n'
                                  '4. Steam the vegetables.\n'
                                  '5. Serve the chicken with rice and vegetables.',
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Chicken with Rice - Medium',
                      ),
                    ),

                  // Dinner Recipe
                  if (showChicken)
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const Recipe(
                              title: 'Grilled Chicken',
                              difficulty: 'Hard',
                              ingredients:
                              '1 chicken breast\n'
                                  '1 tablespoon olive oil\n'
                                  'Salt and pepper',
                              preparation:
                              '1. Season the chicken.\n'
                                  '2. Brush with olive oil.\n'
                                  '3. Grill until fully cooked.',
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Grilled Chicken - Hard',
                      ),
                    ),

                  // Dessert Recipe
                  if (showCake)
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const Recipe(
                              title: 'Chocolate Cake',
                              difficulty: 'Easy',
                              ingredients:
                              '1 cup flour\n'
                                  '1/2 cup sugar\n'
                                  '1/4 cup cocoa\n'
                                  '1 teaspoon baking powder\n'
                                  '1/2 cup milk\n'
                                  '1 egg\n'
                                  '1/4 cup oil',
                              preparation:
                              '1. Mix the dry ingredients.\n'
                                  '2. Add milk, egg and oil. Mix well.\n'
                                  '3. Pour into a greased cake pan.\n'
                                  '4. Bake at 180 C for about 25 minutes, until a toothpick comes out clean.',
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Chocolate Cake - Easy',
                      ),
                    ),

                  if (selectedMeal.isNotEmpty &&
                      !showBreakfast &&
                      !showLunch &&
                      !showChicken &&
                      !showCake)
                    const Text('No recipes found.'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}