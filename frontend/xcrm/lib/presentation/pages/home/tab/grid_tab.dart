import 'package:flutter/material.dart';
import 'package:xcrm/data/services/faker_service.dart';
import 'package:xcrm/presentation/styles/dimens.dart';
import 'package:xcrm/presentation/ui/avatar_view.dart';
import 'package:xcrm/utils/utils.dart';

class GridTab extends StatelessWidget {
  const GridTab({super.key});

  @override
  Widget build(BuildContext context) {
    final faker = FakerService.instance.faker;
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: .9,
      ),
      itemCount: 20,
      itemBuilder: (context, i) {
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(kRadiusMain),
          ),
          margin: const EdgeInsets.all(kMarginSmall),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AvatarView(seed: createHashedString("ciccio$i")),
              Text("${faker.person.name()} ${faker.person.lastName()}"),
              Text(faker.company.name()),
            ],
          ),
        );
      },
    );
  }
}
