import 'package:flutter/material.dart';

class BuscaController extends ChangeNotifier {
  // O TextEditingController fica guardado aqui dentro agora
  final TextEditingController textController = TextEditingController();

  bool _estaCarregando = false;
  bool get estaCarregando => _estaCarregando;

  // Função genérica que aceita qualquer query SQL que você quiser passar
  Future<void> executarBusca(Future<void> Function(String termo) querySQL) async {
    final termoDeBusca = textController.text.trim();

    if (termoDeBusca.isEmpty) return;

    _estaCarregando = true;
    notifyListeners(); // Avisa a tela para se desenhar novamente (mostra o loading)

    try {
      // Executa a consulta SQL personalizada que a tela enviou
      await querySQL(termoDeBusca);
    } catch (erro) {
      print('Erro na busca controlada: $erro');
    } finally {
      _estaCarregando = false;
      notifyListeners(); // Avisa a tela que terminou (esconde o loading)
    }
  }

  // Lembrar de limpar o controlador quando não for mais usado
  void liberar() {
    textController.dispose();
  }
}