import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../model/person.dart';
import 'action_button.dart';

class ProfileBottomSheet extends StatelessWidget {
  final Person person;

  const ProfileBottomSheet({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 30),

          Hero(
            tag: 'avatar_${person.id}',
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: kColorSecondary, width: 3),
                image: DecorationImage(
                  image: NetworkImage(person.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          Text(
            person.name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: kColorPrimary,
            ),
          ),
          Text(
            person.role.toUpperCase(),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: kColorAccent,
              letterSpacing: 1.2,
            ),
          ),

          const SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ActionButton(icon: Icons.chat_bubble_outline, label: "Message"),
              ActionButton(
                icon: Icons.call_outlined,
                label: "Call",
                isPrimary: true,
              ),
              ActionButton(icon: Icons.person_outline, label: "Profile"),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
