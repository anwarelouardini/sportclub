<div align="center">

<img src="assets/images/stade.png" alt="Stade" width="100%">

# ⚽ SportClub

**L'application mobile du supporter : profil, clubs de Ligue 1 et calcul de points.**

![Flutter](https://img.shields.io/badge/Flutter-3.50-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.14-0175C2?logo=dart&logoColor=white)
![API](https://img.shields.io/badge/API-TheSportsDB-0B6E7E)
![Version](https://img.shields.io/badge/version-1.0.0-FFC83D)

[Aperçu](#-aperçu) •
[Fonctionnalités](#-fonctionnalités) •
[Installation](#-installation) •
[Architecture](#-architecture)

</div>

---

## 📱 Aperçu

### Profil et navigation

<table align="center">
  <tr>
    <th>Profil</th>
    <th>Menu latéral</th>
    <th>À propos</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/profil.png" width="250" alt="Page profil"></td>
    <td><img src="docs/screenshots/menu.png" width="250" alt="Menu latéral"></td>
    <td><img src="docs/screenshots/a-propos.png" width="250" alt="Boîte À propos"></td>
  </tr>
</table>

### Clubs de Ligue 1

<table align="center">
  <tr>
    <th>Liste des clubs</th>
    <th>Recherche</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/clubs.png" width="250" alt="Liste des clubs"></td>
    <td><img src="docs/screenshots/recherche.png" width="250" alt="Recherche d'un club"></td>
  </tr>
  <tr>
    <th>Aucun résultat</th>
    <th>Erreur réseau</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/recherche-vide.png" width="250" alt="Aucun club trouvé"></td>
    <td><img src="docs/screenshots/erreur-reseau.png" width="250" alt="Erreur de chargement"></td>
  </tr>
</table>

### Classement

<table align="center">
  <tr>
    <th>Formulaire</th>
    <th>Validation</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/classement.png" width="250" alt="Formulaire vide"></td>
    <td><img src="docs/screenshots/erreurs.png" width="250" alt="Champs obligatoires"></td>
  </tr>
  <tr>
    <th>Objectif atteint ✅</th>
    <th>Objectif non atteint ❌</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/objectif-atteint.png" width="250" alt="Objectif atteint"></td>
    <td><img src="docs/screenshots/objectif-non-atteint.png" width="250" alt="Objectif non atteint"></td>
  </tr>
</table>

---

## ✨ Fonctionnalités

| Écran | Ce qu'il fait |
|---|---|
| 👤 **Profil** | Photo superposée à une bannière de stade, club préféré, poste et email |
| 🛡️ **Clubs** | Clubs de Ligue 1 chargés depuis [TheSportsDB](https://www.thesportsdb.com) : logo, stade, année de fondation |
| 🔍 **Recherche** | Filtrage instantané par nom, sans tenir compte de la casse |
| 📶 **Robustesse** | Indicateur de chargement, délai maximal de 15 s, message d'erreur et bouton *Réessayer* |
| 📊 **Classement** | Calcul des matchs joués, des points et de la moyenne, comparés à un objectif |
| 🕘 **Historique** | Les 5 derniers calculs, conservés tant que l'application reste ouverte |
| 🧭 **Navigation** | Barre inférieure et menu latéral synchronisés |

### 🧮 Règle de calcul

```
points  = 3 × victoires + nuls
moyenne = points / (victoires + nuls + défaites)
```

Chaque champ doit contenir un nombre positif ou nul, et le total des matchs ne peut pas être 0.

---

## 🚀 Installation

**Prérequis :** Flutter (SDK Dart `^3.14.3`) et un simulateur, un émulateur ou un appareil.

```bash
# depuis la racine du projet
flutter pub get
flutter run
```

Pour afficher le matricule dans « À propos », fournissez-le au lancement :

```bash
flutter run --dart-define=MATRICULE=votre_matricule
```

Une connexion Internet est nécessaire pour l'écran **Clubs**.

---

## 🗂 Architecture

```
lib/
├── main.dart               # Application, AppBar et navigation
├── models/
│   └── team.dart           # Modèle Team (fromJson)
├── screens/
│   ├── profile_page.dart   # Profil du supporter
│   ├── club_page.dart      # Appel API, recherche, états d'erreur
│   └── classement_page.dart# Formulaire, calcul, historique
└── widgets/
    ├── app_drawer.dart     # Menu latéral et « À propos »
    ├── info_card.dart      # Carte d'information du profil
    └── team_card.dart      # Carte d'un club
```

**API utilisée**

```
GET https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=French%20Ligue%201
```

---

## 🎨 Charte graphique

| Rôle | Couleur |
|---|---|
| Primaire | ![#0B6E7E](https://img.shields.io/badge/-%230B6E7E-0B6E7E) |
| Fond des cartes | ![#EAF4F6](https://img.shields.io/badge/-%23EAF4F6-EAF4F6) |
| Texte secondaire | ![#48606A](https://img.shields.io/badge/-%2348606A-48606A) |
| Erreur | ![#B3261E](https://img.shields.io/badge/-%23B3261E-B3261E) |

Police des titres : **Barlow Condensed**.

---

<div align="center">

Réalisé par **Anwar EL OUARDINI**, projet de développement mobile (2A GI), Université Mundiapolis.

</div>
