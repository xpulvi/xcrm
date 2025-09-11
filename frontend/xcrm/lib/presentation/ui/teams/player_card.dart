import 'package:flutter/material.dart';
import 'player.dart';

class PlayerCard extends StatelessWidget {
  final Player player;
  final bool draggable;

  const PlayerCard({super.key, required this.player, this.draggable = false});

  @override
  Widget build(BuildContext context) {
    Widget content = Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(player.name), // ora usa player.name
      ),
    );

    if (draggable) {
      return Draggable<Player>(
        data: player,
        feedback: Material(child: content),
        childWhenDragging: Opacity(opacity: 0.5, child: content),
        child: content,
      );
    } else {
      return content;
    }
  }
}
