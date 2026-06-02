import 'package:flutter/material.dart';
import 'package:simlivros/telas/lancamentos_entrada.dart';
import 'package:simlivros/telas/lancamentos_saida.dart';
import 'package:simlivros/telas/lancamentocte.dart';
import 'package:simlivros/telas/tela_principal.dart';


class AppRoutes {
  // 1. Definição dos nomes das rotas como constantes (evita erros de digitação)
  static const String home = '/';
  static const String entradas = '/entradas';
  static const String saida = '/saidas';
  static const String cte = '/cte';

  // 2. Lógica de geração das rotas
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const PaginaInicial());


      case entradas:
        return MaterialPageRoute(builder: (_) => const LancamentosEntrada());

      case saida:
        return MaterialPageRoute(builder: (_) => const LancamentosSaida());

      case cte:
        return MaterialPageRoute(builder: (_) => const Lancamentocte());

    // Rota padrão de erro (caso tente ir para uma rota que não existe)
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Rota não encontrada: ${settings.name}'),
            ),
          ),
        );
    }
  }
}