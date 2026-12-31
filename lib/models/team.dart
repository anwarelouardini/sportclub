class Team {
  final String name;
  final String stadium;
  final String year;
  final String badge;

  const Team({
    required this.name,
    required this.stadium,
    required this.year,
    required this.badge,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      name: json['strTeam'] ?? '',
      stadium: json['strStadium'] ?? '',
      year: json['intFormedYear'] ?? '',
      badge: json['strBadge'] ?? '',
    );
  }
}
