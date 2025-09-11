// Import dei pacchetti necessari
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Widget principale, di tipo Stateful perché dobbiamo gestire stato (punti e falli)
class SetPointView extends StatefulWidget {
  const SetPointView({super.key});

  @override
  State<SetPointView> createState() => _SetPointViewState();
}

// Classe di stato, qui teniamo traccia dei punti e falli delle due squadre
class _SetPointViewState extends State<SetPointView> {
  // Inizializziamo i valori a 0
  int teamAPoints = 0;
  int teamBPoints = 0;
  int teamAFouls = 0;
  int teamBFouls = 0;

  // Quando il widget viene creato, carichiamo i dati salvati
  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  // Carica i dati salvati in SharedPreferences
  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      teamAPoints = prefs.getInt('teamAPoints') ?? 0;
      teamBPoints = prefs.getInt('teamBPoints') ?? 0;
      teamAFouls = prefs.getInt('teamAFouls') ?? 0;
      teamBFouls = prefs.getInt('teamBFouls') ?? 0;
    });
  }

  // Salva i dati attuali in SharedPreferences
  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('teamAPoints', teamAPoints);
    await prefs.setInt('teamBPoints', teamBPoints);
    await prefs.setInt('teamAFouls', teamAFouls);
    await prefs.setInt('teamBFouls', teamBFouls);
  }

  // Aggiunge punti a una squadra
  void _addPoints(String team, int points) {
    setState(() {
      if (team == 'A') {
        teamAPoints += points;
      } else {
        teamBPoints += points;
      }
    });
    _saveData();
  }

  // Aggiunge un fallo a una squadra
  void _addFoul(String team) {
    setState(() {
      if (team == 'A') {
        teamAFouls += 1;
      } else {
        teamBFouls += 1;
      }
    });
    _saveData();
  }

  // Reset totale dei punti e falli
  void _resetGame() {
    setState(() {
      teamAPoints = 0;
      teamBPoints = 0;
      teamAFouls = 0;
      teamBFouls = 0;
    });
    _saveData();
  }

  // Costruisce la sezione visiva di una squadra (titolo, punti, falli, bottoni)
  Widget buildTeamSection(
    String teamName,
    int points,
    int fouls,
    void Function(int) onAdd,
    VoidCallback onFoul,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Titolo squadra
        Text(
          'Team $teamName',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        // Box nero con punti e falli
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black,
            border: Border.all(color: Colors.white12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Points', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 5),
              Text(
                '$points',
                style: const TextStyle(
                  fontSize: 32,
                  color: Color.fromARGB(255, 255, 255, 255),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Fouls: $fouls',
                style: const TextStyle(color: Colors.redAccent),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        // Bottoni +1 e +2
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () => onAdd(1),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: const StadiumBorder(),
              ),
              child: const Text('+1'),
            ),
            ElevatedButton(
              onPressed: () => onAdd(2),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: const StadiumBorder(),
              ),
              child: const Text('+2'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Bottone +3
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => onAdd(3),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: const StadiumBorder(),
            ),
            child: const Text('+3'),
          ),
        ),
        const SizedBox(height: 10),
        // Bottone Foul
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onFoul,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[800],
              shape: const StadiumBorder(),
            ),
            child: const Text('Foul'),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // Costruzione dell'intera schermata
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E11),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E0E11),
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        title: const Text(
          'Score Tracker',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          // Pulsante per resettare tutto (fine partita)
          IconButton(
            onPressed: _resetGame,
            icon: const Icon(Icons.stop_circle, color: Colors.white),
            tooltip: 'Fine partita',
          ),
          // TODO Pulsante rivincita con stese squadre
          IconButton.outlined(
            onPressed: () {
              print('rivincita premuto');
            },
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'Rivincita',
            style: ButtonStyle(
              side: WidgetStateProperty.all(
                BorderSide(color: Colors.transparent),
              ),
            ),
          ),
          // TODO Pulsante new partita
          IconButton.outlined(
            onPressed: () {
              print('new partita premuto');
            },
            icon: const Icon(Icons.play_arrow, color: Colors.white),
            tooltip: 'nuova partita',
            style: ButtonStyle(
              side: WidgetStateProperty.all(
                BorderSide(color: Colors.transparent),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Sezione Team A
              buildTeamSection(
                'A',
                teamAPoints,
                teamAFouls,
                (p) => _addPoints('A', p),
                () => _addFoul('A'),
              ),
              // Sezione Team B
              buildTeamSection(
                'B',
                teamBPoints,
                teamBFouls,
                (p) => _addPoints('B', p),
                () => _addFoul('B'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
