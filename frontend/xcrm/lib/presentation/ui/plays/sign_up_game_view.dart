import 'package:flutter/material.dart';

import './plays_card/sign_up_game_data.dart';
import './plays_card/game_card.dart';

class SignUpGameView extends StatelessWidget {
  const SignUpGameView({super.key});

  @override
  Widget build(BuildContext context) {
    // Esempio di lista mock di partite
    final games = [
      EventData(
        name: "Partita Amatoriale",
        nation: "Italia",
        city: "Roma",
        street: "Via del Corso",
        streetNumber: "45",
        streetUrl: "https://maps.google.com",
        imageUrl:
            "https://igglnvouiwhtidchlstt.supabase.co/storage/v1/object/sign/images/products/5/front_8e17255e-f9af-415d-8891-8e4d81bf67f9.png?token=eyJraWQiOiJzdG9yYWdlLXVybC1zaWduaW5nLWtleV8zMmUyYzRmOC05ZDIzLTQzNjEtOWVmZC03Nzk1Y2E1MWQzYzgiLCJhbGciOiJIUzI1NiJ9.eyJ1cmwiOiJpbWFnZXMvcHJvZHVjdHMvNS9mcm9udF84ZTE3MjU1ZS1mOWFmLTQxNWQtODg5MS04ZTRkODFiZjY3ZjkucG5nIiwiaWF0IjoxNzU0NDEyMzY4LCJleHAiOjE3ODU5NDgzNjh9.3ry6fdw_yCCDU0NiHXVODsO6ikol3igECv8VgeLbw1w",
        dateTime: DateTime.now().add(const Duration(days: 3)),
        minPlayers: 6,
        maxPlayers: 10,
        isFullField: true,
        shareLink: "https://example.com/evento1",
        isPaid: false,
        price: null,
        confirmedPlayers: 5,
      ),
      // Aggiungi altre partite qui
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Iscriviti a una partita")),
      body: ListView.builder(
        itemCount: games.length,
        itemBuilder: (context, index) => GameCard(eventData: games[index]),
      ),
    );
  }
}
