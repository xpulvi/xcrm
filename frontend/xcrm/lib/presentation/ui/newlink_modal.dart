import 'package:flutter/material.dart';
import 'package:xcrm/data/repository/database_repository.dart';
import 'package:xcrm/presentation/styles/dimens.dart';
import 'package:xcrm/utils/utils.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

Future<bool?> showNewLinkModal({
  required BuildContext context,
  required VoidCallback actionOnSave,
}) async {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final linkController = TextEditingController();
  String? selectedCategory;
  final categories = ['Work', 'Life', 'Fun'];

  return WoltModalSheet.show<bool?>(
    context: context,
    showDragHandle: false,
    pageListBuilder: (context) {
      return [
        WoltModalSheetPage(
          navBarHeight: 48,
          topBarTitle: Text("Nuovo link"),
          isTopBarLayerAlwaysVisible: true,
          trailingNavBarWidget: IconButton(
            padding: const EdgeInsets.all(kPaddingSmall),
            icon: Icon(Icons.close),
            onPressed: Navigator.of(context).pop,
          ),
          child: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kPaddingBig,
                  vertical: kPaddingBig,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      gapH(kSpaceHuge),
                      TextFormField(
                        controller: titleController,
                        decoration: const InputDecoration(labelText: 'Title'),
                        keyboardType: TextInputType.text,
                      ),
                      gapH(kSpaceHuge),
                      TextFormField(
                        controller: linkController,
                        decoration: const InputDecoration(labelText: 'Url'),
                        keyboardType: TextInputType.url,
                      ),
                      gapH(kSpaceHuge),
                      DropdownButtonFormField<String>(
                        value: selectedCategory,
                        decoration: const InputDecoration(
                          labelText: 'Categoria',
                          border: OutlineInputBorder(),
                        ),
                        items: categories.map((String category) {
                          return DropdownMenuItem<String>(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedCategory = newValue;
                          });
                        },
                      ),
                      gapH(kSpaceHuge),
                      SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: FilledButton.tonal(
                          onPressed: () async {
                            await DatabaseRepository().insertLink(
                              title: titleController.text,
                              link: linkController.text,
                              category: selectedCategory!,
                              dateTime: DateTime.now(),
                            );
                            actionOnSave.call();
                            if (!context.mounted) return;
                            Navigator.of(context).pop();
                          },
                          child: const Text("Salva"),
                        ),
                      ),
                      gapH(kSpaceHuge),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ];
    },
    modalTypeBuilder: (_) => WoltModalType.bottomSheet(),
    barrierDismissible: true,
  );
}
