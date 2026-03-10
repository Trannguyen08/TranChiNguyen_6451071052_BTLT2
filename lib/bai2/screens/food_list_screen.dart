import 'package:flutter/material.dart';
import '../widgets/food_card.dart';
import '../utils/food_constants.dart';

class FoodListScreen extends StatelessWidget {
  const FoodListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A3A6B),
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppConstants.appBarTitle,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Trần Chí Nguyên - 6451071052',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: AppConstants.foodList.length,
        itemBuilder: (context, index) {
          return FoodCard(food: AppConstants.foodList[index]);
        },
      ),
    );
  }
}

