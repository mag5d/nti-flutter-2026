import 'package:flutter/material.dart';

class Contact {
  final String name;
  final String phone;

  const Contact(this.name, this.phone);
}

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  static const _blue = Color(0xFF1193FF);
  static const _colors = [
    Color(0xFFF73264),
    Color(0xFFF52A83),
    Color(0xFFB522D0),
    Color(0xFF6A2FCB),
    Color(0xFF3B43CC),
    Color(0xFF1480F5),
    Color(0xFF0AA5F5),
    Color(0xFF009FCB),
    Color(0xFF009172),
    Color(0xFF52B43C),
  ];

  final List<Contact> _contacts = [
    const Contact('Mag5d', '0100 000 0001'),
    const Contact('Mohamed', '0100 000 0002'),
    const Contact('Mona ', '0100 000 0003'),
    const Contact('Omar', '0100 000 0004'),
    const Contact('Youssef', '0100 000 0005'),
    const Contact('Ali', '0100 000 0006'),
    const Contact('Mostafa', '0100 000 0007'),
    const Contact('Karim', '0100 000 0008'),
    const Contact('Hassan', '0100 000 0009'),
    const Contact('Ahmed', '0100 000 0010'),
  ];

  bool _searching = false;
  String _query = '';

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _addContact() async {
    var name = '';
    var phone = '';

    final contact = await showDialog<Contact>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add contact'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Name'),
              onChanged: (v) => name = v.trim(),
            ),
            TextField(
              decoration: const InputDecoration(labelText: 'Phone'),
              keyboardType: TextInputType.phone,
              onChanged: (v) => phone = v.trim(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (name.isEmpty || phone.isEmpty) return;
              Navigator.pop(context, Contact(name, phone));
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (contact != null && mounted) {
      setState(() => _contacts.add(contact));
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = _contacts
        .where((c) => c.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        drawer: const Drawer(
          child: SafeArea(
            child: ListTile(
              leading: Icon(Icons.contacts),
              title: Text('Contacts'),
            ),
          ),
        ),
        appBar: AppBar(
          backgroundColor: _blue,
          foregroundColor: Colors.white,
          centerTitle: true,
          title: _searching
              ? TextField(
                  autofocus: true,
                  style: const TextStyle(color: Colors.white),
                  cursorColor: Colors.white,
                  decoration: const InputDecoration(
                    hintText: 'Search...',
                    hintStyle: TextStyle(color: Colors.white70),
                    border: InputBorder.none,
                  ),
                  onChanged: (v) => setState(() => _query = v),
                )
              : const Text('Contact App'),
          actions: [
            IconButton(
              icon: Icon(_searching ? Icons.close : Icons.search),
              onPressed: () => setState(() {
                _searching = !_searching;
                _query = '';
              }),
            ),
            TextButton(
              onPressed: _addContact,
              child:
                  const Text('Add', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        body: ListView.separated(
          itemCount: list.length,
          separatorBuilder: (_, __) => const Divider(height: 1, indent: 72),
          itemBuilder: (context, i) {
            final contact = list[i];
            final color = _colors[_contacts.indexOf(contact) % _colors.length];
            return ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              leading: CircleAvatar(
                backgroundColor: color,
                foregroundColor: Colors.white,
                child: Text(contact.name.characters.first.toUpperCase()),
              ),
              title: Text(contact.name),
              subtitle: Text(contact.phone),
              trailing: IconButton(
                icon: const Icon(Icons.call),
                onPressed: () => _message('Calling ${contact.name}...'),
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _addContact,
          child: const Icon(Icons.person_add_alt_1),
        ),
      ),
    );
  }
}
