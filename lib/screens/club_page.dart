import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/team.dart';
import '../widgets/team_card.dart';

class ClubsPage extends StatefulWidget {
  const ClubsPage({super.key});

  @override
  State<ClubsPage> createState() => _ClubsPageState();
}

class _ClubsPageState extends State<ClubsPage> {
  List<Team> teams = [];
  String recherche = '';
  bool chargement = true;
  bool erreur = false;

  @override
  void initState() {
    super.initState();
    chargerClubs();
  }

  Future<void> chargerClubs() async {
    setState(() {
      chargement = true;
      erreur = false;
    });

    try {
      final response = await http
          .get(
            Uri.parse(
              'https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=French%20Ligue%201',
            ),
          )
          .timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) throw Exception('Erreur serveur');

      final List items = jsonDecode(response.body)['teams'] ?? [];
      if (!mounted) return;
      setState(() {
        teams = items.map((json) => Team.fromJson(json)).toList();
        chargement = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        erreur = true;
        chargement = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (chargement) {
      return const Center(child: CircularProgressIndicator());
    }

    if (erreur) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 64, color: Color(0xFF0B6E7E)),
            const SizedBox(height: 16),
            const Text(
              'Impossible de charger les clubs',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: chargerClubs,
              icon: const Icon(Icons.refresh),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    final resultats = teams
        .where((t) => t.name.toLowerCase().contains(recherche.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          child: TextField(
            onChanged: (texte) => setState(() => recherche = texte),
            decoration: InputDecoration(
              hintText: 'Rechercher...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        Expanded(
          child: resultats.isEmpty
              ? const Center(child: Text('Aucun club trouvé'))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: resultats.length,
                  itemBuilder: (context, i) {
                    final team = resultats[i];
                    return TeamCard(
                      name: team.name,
                      stadium: team.stadium,
                      year: team.year,
                      badge: team.badge,
                    );
                  },
                ),
        ),
      ],
    );
  }
}
