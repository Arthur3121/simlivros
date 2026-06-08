import 'package:flutter/material.dart';
import 'package:simlivros/conexao_banco.dart';
import 'package:simlivros/widget/campo_pesquisa.dart';
import 'dart:convert'; // ADICIONADO: Necessário para converter o texto do banco em JSON

class LancamentosEntrada extends StatefulWidget {
  const LancamentosEntrada({super.key});

  @override
  State<LancamentosEntrada> createState() => _LancamentosEntradaState();
}

class _LancamentosEntradaState extends State<LancamentosEntrada> {
  // 1. Instancia o controlador que criamos no arquivo separado
  final BuscaController _buscaController = BuscaController();

  @override
  void initState() {
    super.initState();
    // Faz a tela escutar as mudanças do controlador (como o estado de carregando)
    _buscaController.addListener(_atualizarTela);
  }

  @override
  void dispose() {
    // Importante: limpa o listener e o controller da memória ao fechar a tela
    _buscaController.removeListener(_atualizarTela);
    _buscaController.liberar();
    super.dispose();
  }

  void _atualizarTela() {
    setState(() {});
  }

  // ===========================================================================
  // 2. AQUI FICA O SEU SELECT DO SQL SERVER ADAPTADO PARA WINDOWS
  // ===========================================================================
  Future<void> _consultarSqlServer(String termo) async {
    final ehNumero = int.tryParse(termo) != null;
    String queryCompleta = "";

    // DICA: Ajuste o nome das tabelas/colunas abaixo conforme o seu banco real do SQL Server
    if (ehNumero) {
      queryCompleta = "SELECT * FROM Liv_Entradas WHERE Documento like '%$termo%'";
    } else {
      queryCompleta = "SELECT * FROM Liv_Entradas WHERE fornecedor LIKE '%$termo%'";
    }

    print('Enviando para o SQL Server: $queryCompleta');

    try {
      // 1. Abre a conexão usando o novo serviço estável do Windows
      await SqlServerService.conectar();

      // 2. CORRIGIDO: Executa a query usando o método 'getData' do mssql_connection
      String resultadoJson = await SqlServerService.banco.getData(queryCompleta);

      // 3. CORRIGIDO: Converte a String de texto puro do banco para um Mapa estruturado do Dart
      final Map<String, dynamic> dadosMapeados = jsonDecode(resultadoJson);

      // O pacote mssql_connection organiza o retorno em chaves. Pegamos a chave 'rows' que são as linhas.
      List<dynamic> linhasDoBanco = dadosMapeados['rows'] ?? [];

      // 4. PRINT DA VITÓRIA: Aqui vão aparecer as linhas verdadeiras da sua tabela
      print('DADOS REAIS DO SQL SERVER: $linhasDoBanco');

    } catch (e) {
      print('Erro ao conectar ou rodar no SQL Server: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Falha na consulta ao banco: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Entradas'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- CAMPO DE TEXTO ---
            TextField(
              controller: _buscaController.textController, // Usa o controller que está lá no arquivo separado
              decoration: InputDecoration(
                labelText: 'Pesquisar Entrada',
                hintText: 'Digite o número do documento ou fornecedor',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                // Botão de "X" para limpar o campo
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => _buscaController.textController.clear(),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // --- BOTÃO DE BUSCA ---
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                // Se estiver carregando, desabilita o botão (null). Se não, roda a busca.
                onPressed: _buscaController.estaCarregando
                    ? null
                    : () => _buscaController.executarBusca(_consultarSqlServer), // Passa o seu SELECT aqui
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
                child: _buscaController.estaCarregando
                    ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(color: Colors.white),
                )
                    : const Text(
                  'Buscar no Banco',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}