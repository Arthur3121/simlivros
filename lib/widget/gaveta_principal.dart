import 'package:flutter/material.dart';
import 'package:simlivros/rotas.dart';
import 'package:simlivros/widget/lista_gaveta.dart';


class GavetaPrincipal extends StatefulWidget {
  const GavetaPrincipal({super.key});

  @override
  State<GavetaPrincipal> createState() => _GavetaPrincipalState();
}

class _GavetaPrincipalState extends State<GavetaPrincipal> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Menu SIMLivros',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),

          // --- MENU CADASTROS ---
          ExpansionTile(
            leading: const Icon(Icons.assignment), // Ícone principal
            title: const Text('Cadastros'),
            children: [
              ListTile(
                leading: const Icon(Icons.person_add),
                title: const Text('Clientes'),
                onTap: () {
                  // Lógica para abrir a tela de Clientes
                  Navigator.pop(context); // Fecha o drawer
                },
              ),
              ListTile(
                leading: const Icon(Icons.shopping_bag),
                title: const Text('Produtos'),
                onTap: () {
                  // Lógica para abrir a tela de Produtos
                  Navigator.pop(context);
                },
              ),
            ],
          ),

          // --- MENU MOVIMENTAÇÕES ---
          ExpansionTile(
            leading: const Icon(Icons.swap_horiz), // Ícone principal
            title: const Text('Movimentações'),
            children: [
              ListaGaveta(
                  leading: const Icon(Icons.arrow_upward),
                  title: 'Lançamentos de Entrada',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.entradas);
                  }

              ),
              ListaGaveta(
                  leading: const Icon(Icons.arrow_downward),
                  title: 'Lançamentos de Saída',
                  onTap: (){}
              ),
              ExpansionTile(title: Text('Arquivos NF-E (XML)'),
                  children: [
                    ListaGaveta(
                        leading: const Icon(Icons.add_circle),
                        title: 'Importação do Arquivos (Entrada)',
                        onTap: (){}
                    ),
                    ListaGaveta(
                        leading: const Icon(Icons.add_circle),
                        title: 'Importação do Arquivos (Saída)',
                        onTap: (){}
                    )
                  ],
              ),
              ExpansionTile(title:
              Text('Arquivos CT-e (XML)'),
              children: [
                ListaGaveta(
                    leading:  Icon(Icons.fire_truck_rounded),
                    title: 'Importação de arquivo',
                    onTap: (){})
              ],
              )

            ],
          ),


          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Configurações'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}