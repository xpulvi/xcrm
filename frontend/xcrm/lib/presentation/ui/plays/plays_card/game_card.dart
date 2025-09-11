import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'sign_up_game_data.dart';

class GameCard extends StatelessWidget {
  final EventData eventData;

  const GameCard({super.key, required this.eventData});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final postiRimasti =
        (eventData.maxPlayers ?? 9999) - eventData.confirmedPlayers;
    final costoPerGiocatore = eventData.isPaid && eventData.confirmedPlayers > 0
        ? (eventData.price! / eventData.confirmedPlayers).toStringAsFixed(2)
        : null;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;

        return Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          color: isDark ? Colors.grey[850] : Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Immagine
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.network(
                  eventData.imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (eventData.name != null)
                      Text(eventData.name!, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),

                    // 🗺️ Luogo
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 16,
                          color: Colors.red,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text("${eventData.city}, ${eventData.nation}"),
                        ),
                      ],
                    ),
                    Text("${eventData.street}, ${eventData.streetNumber}"),
                    GestureDetector(
                      onTap: () => launchUrl(Uri.parse(eventData.streetUrl)),
                      child: const Text(
                        "📍 Apri mappa",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // 📅 Data e ora
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 16),
                        const SizedBox(width: 4),
                        Text(_formatDate(eventData.dateTime)),
                        const SizedBox(width: 16),
                        const Icon(Icons.access_time, size: 16),
                        const SizedBox(width: 4),
                        Text(_formatTime(eventData.dateTime)),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // 👥 Giocatori
                    Row(
                      children: [
                        const Icon(Icons.people, size: 16),
                        const SizedBox(width: 4),
                        Text("Min: ${eventData.minPlayers}"),
                        if (eventData.maxPlayers != null)
                          Text(" / Max: ${eventData.maxPlayers}"),
                        const SizedBox(width: 8),
                        _buildPostiBadge(postiRimasti),
                      ],
                    ),

                    // 🏀 Campo
                    Row(
                      children: [
                        const Text("Campo: "),
                        Icon(
                          eventData.isFullField
                              ? Icons.sports_basketball
                              : Icons.sports,
                          color: eventData.isFullField
                              ? Colors.green
                              : Colors.orange,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          eventData.isFullField ? "Tutto campo" : "Mezzo campo",
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // 💰 Costo
                    eventData.isPaid
                        ? Text(
                            "💶 Prezzo totale: €${eventData.price!.toStringAsFixed(2)}\n"
                            "💸 Per giocatore: €$costoPerGiocatore",
                          )
                        : const Text("✅ Gratuito"),

                    const SizedBox(height: 8),

                    // 🔗 Condividi + Iscriviti
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton.icon(
                          icon: const Icon(Icons.share),
                          label: const Text("Condividi"),
                          onPressed: () =>
                              launchUrl(Uri.parse(eventData.shareLink)),
                        ),
                        ElevatedButton(
                          onPressed: postiRimasti > 0
                              ? () {
                                  /* TODO: logica iscrizione */
                                }
                              : null,
                          child: const Text("Iscriviti"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPostiBadge(int postiRimasti) {
    Color color = postiRimasti > 5
        ? Colors.green
        : (postiRimasti > 0 ? Colors.orange : Colors.red);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        "$postiRimasti posti",
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }

  String _formatDate(DateTime dateTime) =>
      "${dateTime.day}/${dateTime.month}/${dateTime.year}";

  String _formatTime(DateTime dateTime) =>
      "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";
}
