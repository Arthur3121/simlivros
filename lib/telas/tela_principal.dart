import 'package:flutter/material.dart';
import 'package:simlivros/widget/gaveta_principal.dart';

class PaginaInicial extends StatefulWidget {
  const PaginaInicial({super.key});

  @override
  State<PaginaInicial> createState() => _PaginaInicialState();
}

class _PaginaInicialState extends State<PaginaInicial> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'SIMLivros'
              ,
          style:
          TextStyle(
            color: Colors.black
          ),
        ),
      ),
    drawer:
    GavetaPrincipal()
    );
  }
}
