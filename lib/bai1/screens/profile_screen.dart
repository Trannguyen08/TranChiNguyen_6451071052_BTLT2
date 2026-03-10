import 'package:flutter/material.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/edit_profile_button.dart';
import '../widgets/profile_info.dart';
import '../utils/profile_constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppConstants.appBarTitle),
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
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Icon(Icons.account_circle),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const ProfileAvatar(
              imageUrl: AppConstants.avatarUrl,
              radius: 60,
            ),
            const SizedBox(height: 20),
            ProfileInfo(
              name: AppConstants.userName,
              email: AppConstants.userEmail,
            ),
            const SizedBox(height: 24),
            EditProfileButton(
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

