import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';

class AvatarView extends StatelessWidget {
  const AvatarView({super.key, required this.seed});

  final String seed;

  Future<String> _getAvatarUrl() async {
    return "https://api.dicebear.com/9.x/dylan/png?seed=$seed";
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _getAvatarUrl(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done &&
            snapshot.data != null) {
          return CircleAvatar(
            backgroundColor: Colors.white,
            foregroundImage: ExtendedNetworkImageProvider(snapshot.data!),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
