import 'package:flutter/material.dart';
import 'package:xcrm/data/repository/database.dart';
import 'package:xcrm/data/repository/database_repository.dart';
import 'package:xcrm/presentation/ui/newlink_modal.dart';

/*
* Copia del link
* Aperta della pagina del link
*/

class FormDbPage extends StatefulWidget {
  const FormDbPage({super.key});

  @override
  State<FormDbPage> createState() => _FormDbPageState();
}

class _FormDbPageState extends State<FormDbPage> {
  List<LinkStorageData> links = [];

  Future<void> _sync() async {
    final fetchedLinks = await DatabaseRepository().getAllLinks();
    setState(() {
      links = fetchedLinks;
    });
  }

  Future<void> _insertLink() async {
    showNewLinkModal(context: context, actionOnSave: _sync);
  }

  Future<void> _deleteLink(int id) async {
    bool confirmDelete = await _showConfirmDeleteDialog(context: context);
    if (!confirmDelete) return;

    await DatabaseRepository().deleteLink(id);
    _sync();
  }

  Future<bool> _showConfirmDeleteDialog({required BuildContext context}) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog.adaptive(
        title: const Text('Eliminazione link'),
        content: const Text('Sei sicuro di voler eliminare questo link?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Annulla'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            child: const Text('Si, elimina'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteAllLinks() async {
    await DatabaseRepository().clearLinks();
    _sync();
  }

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Database Page'),
        actions: [
          IconButton(
            onPressed: _deleteAllLinks,
            icon: Icon(Icons.delete_forever),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(onPressed: _sync, icon: Icon(Icons.refresh)),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: links.length,
        itemBuilder: (context, index) {
          final link = links[index];
          return ListTile(
            leading: Icon(Icons.language),
            title: Text(link.title),
            subtitle: Text(link.link),
            onLongPress: () => _deleteLink(link.id),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _insertLink,
        child: const Icon(Icons.add),
      ),
    );
  }
}
