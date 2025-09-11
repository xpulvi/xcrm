import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:xcrm/domain/models/cocktail.dart';
import 'package:xcrm/presentation/styles/dimens.dart';
import 'package:xcrm/utils/utils.dart';

class SingleCocktailPage extends StatelessWidget {
  const SingleCocktailPage({super.key, required this.cocktail});

  final Cocktail cocktail;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(kPaddingMain),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ExtendedImage.network(
              cocktail.strDrinkThumb!,
              width: getScreenWidth(context) * .8,
            ),
            gapH(kSpaceHuge),
            Text(
              cocktail.strDrink!,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            gapH(kSpaceHuge),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: getScreenWidth(context) * 0.05,
              ),
              child: Text(cocktail.strInstructionsIT!),
            ),
          ],
        ),
      ),
    );
  }
}
