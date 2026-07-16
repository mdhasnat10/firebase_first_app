class FootballMatch {

  final String id;
  final String team1Nmae;
  final String team2Nmae;
  final int team1Score;
  final int team2Score;
  final String winnerTeam;
  final bool isRunning;

  FootballMatch({

    required this.id,
    required this.team1Nmae,
    required this.team2Nmae,
    required this.team1Score,
    required this.team2Score,
    required this.winnerTeam,
    required this.isRunning});

  factory FootballMatch.fromJson(String docId, Map<String, dynamic> jsonData){
    return FootballMatch(id: docId, team1Nmae: jsonData['team1_name'],
        team2Nmae: jsonData['team2_name'],
        team1Score: jsonData['team1_score'],
        team2Score: jsonData['team2_score'],
        winnerTeam: jsonData['winner_team'],
        isRunning: jsonData['is_running']);
  }

}

