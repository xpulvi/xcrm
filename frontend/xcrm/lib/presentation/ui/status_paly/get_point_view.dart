import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GetPointView extends StatefulWidget {
  const GetPointView({super.key});

  @override
  State<GetPointView> createState() => _GetPointViewState();
}

class _GetPointViewState extends State<GetPointView> {
  int teamAPoints = 0;
  int teamBPoints = 0;
  int teamAFouls = 0;
  int teamBFouls = 0;

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  // Carica i dati da SharedPreferences
  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      teamAPoints = prefs.getInt('teamAPoints') ?? 0;
      teamBPoints = prefs.getInt('teamBPoints') ?? 0;
      teamAFouls = prefs.getInt('teamAFouls') ?? 0;
      teamBFouls = prefs.getInt('teamBFouls') ?? 0;
    });
  }

  // Widget riutilizzabile per mostrare i dati di una squadra
  Widget buildTeamSummary(String team, int points, int fouls) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Team $team',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Points: $points',
          style: const TextStyle(fontSize: 18, color: Colors.white),
        ),
        Text(
          'Fouls: $fouls',
          style: const TextStyle(fontSize: 18, color: Colors.redAccent),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // UI principale
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E11),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E0E11),
        elevation: 0,
        title: const Text(
          'Score Recap',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: const BackButton(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTeamSummary('A', teamAPoints, teamAFouls),
            buildTeamSummary('B', teamBPoints, teamBFouls),
          ],
        ),
      ),

      // "Placeholder"
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: const Color(0xFF1A1A1D), // leggermente diverso dal background
        child: const Text(
          '📋 Qui in futuro comparirà la lista dei giocatori che hanno segnato.',
          style: TextStyle(color: Colors.white54),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
