import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:xcrm/data/repository/cocktail_repository.dart';
import 'package:xcrm/domain/models/cocktail.dart';
import 'package:xcrm/presentation/pages/single_cocktail.dart';
import 'package:xcrm/presentation/styles/dimens.dart';

class ListFutureTab extends StatefulWidget {
  const ListFutureTab({super.key});

  @override
  State<ListFutureTab> createState() => _ListFutureTabState();
}

class _ListFutureTabState extends State<ListFutureTab> {
  late final Future<List<Cocktail>?> _cocktailListFuture;

  @override
  void initState() {
    super.initState();
    //Con questa Future vado a prendere contemporaneamente le due liste di WorkCenterResponse che
    //  sono tutti i departments e tutte i work centers
    _cocktailListFuture = CocktailRepository().fetchRandomCocktailList();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Cocktail>?>(
      future: _cocktailListFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final cocktail = snapshot.data![index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: kPaddingMain,
                    vertical: kPaddingSmall,
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(kPaddingSmall),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SingleCocktailPage(cocktail: cocktail),
                      ),
                    ),
                    leading: ExtendedImage.network(
                      cocktail.strDrinkThumb!,
                      width: 72,
                      height: 72,
                    ),
                    title: Text(cocktail.strDrink!),
                    subtitle: Text(
                      cocktail.strCategory!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ),
                );
              },
            );
          } else {
            return const Center(child: Text("Errore"));
          }
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
