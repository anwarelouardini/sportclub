import 'package:flutter/material.dart';
import 'package:sportclub/widgets/info_card.dart';

class ProfilePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 300,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Image.asset(
                  'assets/images/stade.png',
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
                const Positioned(
                  bottom: 0,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      backgroundImage: AssetImage('assets/images/avatar.png'),
                      radius: 55,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "Anwar EL OUARDINI",
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'BarlowCondensed',
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "Supporter",
            style: TextStyle(color: Color(0xFF48606A), fontSize: 16),
          ),
          const SizedBox(height: 20),
          const InfoCard(
            icon: Icons.shield_outlined,
            label: "Club préféré",
            value: "Real Madrid",
          ),
          const InfoCard(
            icon: Icons.sports_soccer,
            label: "Poste",
            value: "Milieu",
          ),
          const InfoCard(
            icon: Icons.email_outlined,
            label: "Email",
            value: "elouardinianwar@example.com",
          ),
        ],
      ),
    );
  }
}
