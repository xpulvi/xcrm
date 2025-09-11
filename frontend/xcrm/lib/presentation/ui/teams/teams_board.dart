import 'package:flutter/material.dart';
import 'package:xcrm/presentation/ui/teams/player_card.dart' hide Player;
import 'package:xcrm/presentation/ui/teams/team_column.dart';
import 'package:xcrm/presentation/ui/teams/unassigned_zone.dart';
import 'package:xcrm/data/services/faker_service.dart';
import 'player.dart';

class TeamsBoard extends StatefulWidget {
  const TeamsBoard({super.key});

  @override
  State<TeamsBoard> createState() => _TeamsBoardState();
}

class _TeamsBoardState extends State<TeamsBoard> {
  List<Player> teamA = [];
  List<Player> teamB = [];
  List<Player> unassigned = [];

  bool firstTime = true;

  @override
  void initState() {
    super.initState();
    // Popoliamo con 6 giocatori fake iniziali
    unassigned = List.generate(
      6,
      (_) => Player(
        id: UniqueKey().toString(),
        name: FakerService.instance.faker.person.firstName(),
      ),
    );
  }

  void assignRandomly() {
    unassigned.shuffle();
    List<Player> a = [], b = [];
    for (int i = 0; i < unassigned.length; i++) {
      (i % 2 == 0 ? a : b).add(unassigned[i]);
    }
    setState(() {
      teamA = a;
      teamB = b;
      unassigned.clear();
      firstTime = false;
    });
  }

  void movePlayer(Player player, String from, String to) {
    setState(() {
      if (from == "A") teamA.remove(player);
      if (from == "B") teamB.remove(player);
      if (from == "U") unassigned.remove(player);

      if (to == "A") teamA.add(player);
      if (to == "B") teamB.add(player);
      if (to == "U") unassigned.add(player);
    });
  }

  void addPlayer() {
    setState(() {
      unassigned.add(
        Player(
          id: UniqueKey().toString(),
          name: FakerService.instance.faker.person.firstName(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TeamColumn(
            teamName: "Squadra A",
            players: teamA,
            onPlayerMoved: (p) => movePlayer(p, "A", "U"),
          ),
        ),
        Expanded(
          child: UnassignedZone(
            players: unassigned,
            showRandomButton: firstTime,
            onRandomize: assignRandomly,
            onAddPlayer: addPlayer, // nuovo
            onMoveToA: (p) => movePlayer(p, "U", "A"),
            onMoveToB: (p) => movePlayer(p, "U", "B"),
          ),
        ),
        Expanded(
          child: TeamColumn(
            teamName: "Squadra B",
            players: teamB,
            onPlayerMoved: (p) => movePlayer(p, "B", "U"),
          ),
        ),
      ],
    );
  }
}
