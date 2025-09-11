import 'package:flutter/material.dart';

class TournamentView extends StatelessWidget {
  final List<List<String>> rounds = [
    // Quarti di finale
    ['Team A', 'Team H'],
    ['Team B', 'Team G'],
    ['Team C', 'Team F'],
    ['Team D', 'Team E'],
    // Semifinali (placeholder)
    ['', ''],
    ['', ''],
    // Finale (placeholder)
    ['', ''],
  ];

  TournamentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Playoff')),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(children: _buildBracket()),
        ),
      ),
    );
  }

  List<Widget> _buildBracket() {
    List<Widget> columns = [];

    // Quarti, semifinali, finale...
    for (int round = 0; round < 3; round++) {
      int matches = rounds.length ~/ (1 << round + 1);
      List<Widget> matchWidgets = [];

      for (int match = 0; match < matches; match++) {
        int index = match + (round * 2);

        matchWidgets.add(_buildMatch(rounds[index][0], rounds[index][1]));

        if (match < matches - 1) {
          matchWidgets.add(const SizedBox(height: 40));
        }
      }

      columns.add(
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: matchWidgets,
        ),
      );

      if (round < 2) {
        columns.add(const SizedBox(width: 40));
      }
    }

    return columns;
  }

  Widget _buildMatch(String team1, String team2) {
    return Column(
      children: [
        _buildTeamBox(team1),
        const SizedBox(height: 10),
        _buildTeamBox(team2),
      ],
    );
  }

  Widget _buildTeamBox(String name) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueAccent),
        borderRadius: BorderRadius.circular(8),
        color: name.isEmpty
            ? Colors.grey[300]
            : const Color.fromARGB(255, 10, 9, 9),
      ),
      child: Text(
        name.isEmpty ? 'TBD' : name,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}
