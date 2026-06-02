import 'package:flutter/material.dart';

class ListaGaveta extends StatelessWidget {
  final Widget leading;
  final String title;
  final VoidCallback onTap;

  const ListaGaveta({
    super.key,
    required this.leading,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: leading,
      title: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
      onTap: () {

        Navigator.pop(context);

        onTap();
      },
    );
  }
}