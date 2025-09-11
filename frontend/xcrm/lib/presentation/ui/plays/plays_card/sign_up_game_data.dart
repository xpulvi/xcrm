class EventData {
  final String? name;
  final String nation;
  final String city;
  final String street;
  final String streetNumber;
  final String streetUrl;
  final String imageUrl;
  final DateTime dateTime;
  final int minPlayers;
  final int? maxPlayers;
  final bool isFullField; // true = tutto campo, false = metà campo
  final String shareLink;
  final bool isPaid;
  final double? price; // null se gratuito
  final int confirmedPlayers;

  EventData({
    this.name,
    required this.nation,
    required this.city,
    required this.street,
    required this.streetNumber,
    required this.streetUrl,
    required this.imageUrl,
    required this.dateTime,
    required this.minPlayers,
    this.maxPlayers,
    required this.isFullField,
    required this.shareLink,
    required this.isPaid,
    this.price,
    required this.confirmedPlayers,
  });
}
