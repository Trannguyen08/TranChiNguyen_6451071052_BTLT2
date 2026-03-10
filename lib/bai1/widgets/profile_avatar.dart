import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String imageUrl;
  final double radius;

  const ProfileAvatar({
    super.key,
    required this.imageUrl,
    this.radius = 50,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundImage: NetworkImage(imageUrl),
      backgroundColor: Colors.grey[200],
      onBackgroundImageError: (_, __) {},
      child: imageUrl.isEmpty
          ? Icon(Icons.person, size: radius, color: Colors.grey)
          : null,
    );
  }
}

