import 'package:flutter/material.dart';
import 'player_card.dart' hide Player;
import './player.dart'; // <-- importa la classe Player

class TeamColumn extends StatelessWidget {
  final String teamName;
  final List<Player> players;
  final ValueChanged<Player> onPlayerMoved;

  const TeamColumn({
    super.key,
    required this.teamName,
    required this.players,
    required this.onPlayerMoved,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(teamName, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Expanded(
          child: DragTarget<Player>(
            onAcceptWithDetails: (details) {
              onPlayerMoved(details.data);
            },
            builder: (context, candidateData, rejectedData) => Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                border: Border.all(color: Colors.blue),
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
