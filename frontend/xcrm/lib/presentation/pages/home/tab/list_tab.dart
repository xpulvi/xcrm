import 'package:flutter/material.dart';
import 'package:xcrm/data/services/faker_service.dart';
import 'package:xcrm/presentation/ui/avatar_view.dart';
import 'package:xcrm/utils/utils.dart';

class ListTab extends StatelessWidget {
  const ListTab({super.key});

  @override
  Widget build(BuildContext context) {
    final faker = FakerService.instance.faker;
    return ListView.builder(
      itemBuilder: (context, i) {
        return ListTile(
          leading: AvatarView(seed: createHashedString("$i")),
          title: Text("${faker.person.name()} ${faker.person.lastName()}"),
          subtitle: Text(faker.company.name()),
        );
      },
      itemCount: 20,
    );
  }
}
