import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelect;

  const AppDrawer({
    super.key,
    required this.currentIndex,
    required this.onSelect,
  });

  static const bleu = Color(0xFF0B6E7E);

  Widget lien(BuildContext context, IconData icone, String titre, int page) {
    return ListTile(
      leading: Icon(icone),
      title: Text(titre),
      selected: currentIndex == page,
      selectedColor: bleu,
      selectedTileColor: const Color(0xFFEAF4F6),
      onTap: () {
        Navigator.pop(context); // ferme le Drawer
        onSelect(page); // affiche la page
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: bleu),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('assets/images/avatar.png'),
            ),
            accountName: Text('Anwar El Ouardini'),
            accountEmail: Text('email@exemple.ma'), // le même que dans Profil
          ),
          lien(context, Icons.person_outline, 'Profil', 0),
          lien(context, Icons.shield_outlined, 'Clubs', 1),
          lien(context, Icons.leaderboard_outlined, 'Classement', 2),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('À propos'),
            onTap: () {
              Navigator.pop(context);
              showAboutDialog(
                context: context,
                applicationName: 'SportClub',
                applicationVersion: '1.0.0',
                children: const [
                  Text('Nom : EL OUARDINI Anwar'),
                  Text(
                    'Matricule : '
                    '${String.fromEnvironment('MATRICULE', defaultValue: '••••••••')}',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
