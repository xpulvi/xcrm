import 'package:flutter/material.dart';
import 'player_card.dart' hide Player;
import 'player.dart';

class UnassignedZone extends StatelessWidget {
  final List<Player> players;
  final bool showRandomButton;
  final VoidCallback onRandomize;
  final VoidCallback onAddPlayer; // <-- aggiunto
  final ValueChanged<Player> onMoveToA;
  final ValueChanged<Player> onMoveToB;

  const UnassignedZone({
    super.key,
    required this.players,
    required this.showRandomButton,
    required this.onRandomize,
    required this.onAddPlayer, // <-- aggiunto
    required this.onMoveToA,
    required this.onMoveToB,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showRandomButton)
          ElevatedButton(onPressed: onRandomize, child: const Text("Casuale")),
        ElevatedButton(
          onPressed: onAddPlayer,
          child: const Text("Aggiungi Giocatore"),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: DragTarget<Player>(
            onAcceptWithDetails: (details) {
              // Qui decidi se spostare automaticamente o no
            },
            builder: (context, candidateData, rejectedData) => Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView(
                children: players
                    .map((p) => PlayerCard(player: p, draggable: true))
                    .toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
