import 'package:flutter/material.dart';

class ClassementPage extends StatefulWidget {
  const ClassementPage({super.key});

  @override
  State<ClassementPage> createState() => _ClassementPageState();
}

class _ClassementPageState extends State<ClassementPage> {
  static const bleu = Color(0xFF0B6E7E);

  // static : l'historique reste quand on change d'onglet
  static final List<String> historique = [];

  final victoiresCtrl = TextEditingController();
  final nulsCtrl = TextEditingController();
  final defaitesCtrl = TextEditingController();
  final objectifCtrl = TextEditingController();

  String? erreurVictoires;
  String? erreurNuls;
  String? erreurDefaites;
  String? erreurObjectif;
  String? erreurTotal;

  double? matchs;
  double? points;
  double? moyenne;
  String message = '';

  @override
  void dispose() {
    victoiresCtrl.dispose();
    nulsCtrl.dispose();
    defaitesCtrl.dispose();
    objectifCtrl.dispose();
    super.dispose();
  }

  // Renvoie le message d'erreur, ou null si la saisie est valide
  String? verifier(String texte) {
    if (texte.trim().isEmpty) return 'Ce champ est obligatoire';
    final nombre = double.tryParse(texte.trim());
    if (nombre == null || !nombre.isFinite) return 'Entrez un nombre';
    if (nombre < 0) return 'Entrez un nombre positif ou 0';
    return null;
  }

  // 15.0 devient "15"
  String formater(double n) => n % 1 == 0 ? n.toStringAsFixed(0) : n.toString();

  void calculer() {
    setState(() {
      matchs = null; // efface l'ancien résultat
      erreurTotal = null;
      erreurVictoires = verifier(victoiresCtrl.text);
      erreurNuls = verifier(nulsCtrl.text);
      erreurDefaites = verifier(defaitesCtrl.text);
      erreurObjectif = verifier(objectifCtrl.text);

      if (erreurVictoires != null ||
          erreurNuls != null ||
          erreurDefaites != null ||
          erreurObjectif != null) {
        return;
      }

      final victoires = double.parse(victoiresCtrl.text.trim());
      final nuls = double.parse(nulsCtrl.text.trim());
      final defaites = double.parse(defaitesCtrl.text.trim());
      final objectif = double.parse(objectifCtrl.text.trim());

      final total = victoires + nuls + defaites;
      if (total == 0) {
        erreurTotal = 'Le nombre total de matchs ne peut pas être 0';
        return;
      }

      final pts = victoires * 3 + nuls;
      final moy = pts / total;

      matchs = total;
      points = pts;
      moyenne = moy;
      message = pts >= objectif ? 'Objectif atteint' : 'Objectif non atteint';

      historique.insert(
        0,
        '${formater(victoires)} V, ${formater(nuls)} N, '
        '${formater(defaites)} D : ${formater(pts)} pts, '
        'moyenne ${moy.toStringAsFixed(2).replaceAll('.', ',')}',
      );
      if (historique.length > 5) historique.removeLast();
    });
  }

  Widget champ(String label, TextEditingController ctrl, String? erreur) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: ctrl,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          errorText: erreur,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget resultat(String label, String valeur) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: Color(0xFF48606A)),
          ),
          Text(
            valeur,
            style: const TextStyle(
              fontFamily: 'BarlowCondensed',
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: bleu,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final atteint = message == 'Objectif atteint';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          champ('Victoires', victoiresCtrl, erreurVictoires),
          champ('Matchs nuls', nulsCtrl, erreurNuls),
          champ('Défaites', defaitesCtrl, erreurDefaites),
          champ('Objectif (points)', objectifCtrl, erreurObjectif),
          ElevatedButton(
            onPressed: calculer,
            style: ElevatedButton.styleFrom(
              backgroundColor: bleu,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Calculer'),
          ),
          if (erreurTotal != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                erreurTotal!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFFB3261E)),
              ),
            ),
          if (matchs != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                resultat('Matchs', formater(matchs!)),
                resultat('Points', formater(points!)),
                resultat(
                  'Moyenne',
                  moyenne!.toStringAsFixed(2).replaceAll('.', ','),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: atteint ? bleu : const Color(0xFFB3261E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Card(
            elevation: 0,
            margin: EdgeInsets.zero,
            color: const Color(0xFFEAF4F6),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Historique',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () => setState(() => historique.clear()),
                        child: const Text('Effacer'),
                      ),
                    ],
                  ),
                  if (historique.isEmpty) const Text('Aucun calcul'),
                  for (final ligne in historique)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Text(ligne),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
