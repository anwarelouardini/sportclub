import 'package:flutter/material.dart';

class TeamCard extends StatelessWidget {
  final String name;
  final String stadium;
  final String year;
  final String badge;

  const TeamCard({
    super.key,
    required this.name,
    required this.stadium,
    required this.year,
    required this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: const Color(0xFFEAF4F6),
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.network(
                badge,
                errorBuilder: (context, error, stack) =>
                    const Icon(Icons.shield_outlined),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    stadium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF48606A),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              year,
              style: const TextStyle(fontSize: 15, color: Color(0xFF0B6E7E)),
            ),
          ],
        ),
      ),
    );
  }
}
