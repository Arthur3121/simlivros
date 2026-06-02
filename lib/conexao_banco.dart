import 'package:sql_conn/sql_conn.dart';

class SqlServerService {
  // Configurações do seu servidor SQL Server
  static const String _host = "NOTE-41";
  static const String _database = "DBMicrodata_Timavo";
  static const String _user = "sa";
  static const String _password = "SIMERP";
  static const int _port = 1433;

  // Como o pacote exige um 'connectionId' criado por você para identificar a sessão:
  static const String _connectionId = "simlivros_session";

  static Future<void> conectar() async {
    try {
      print("Conectando ao SQL Server...");

      // Passando exatamente os parâmetros nomeados obrigatórios que a sua versão exige
      bool conectado = await SqlConn.connect(
        connectionId: _connectionId,
        host: _host,
        port: _port,
        database: _database,
        username: _user,
        password: _password,
      );

      print("Conectado com sucesso? $conectado");
    } catch (e) {
      print("Erro ao conectar no SQL Server: $e");
      rethrow;
    }
  }

  static Future<void> desconectar() async {
    try {
      // Passa o ID estável criado para fechar a conexão correta
      await SqlConn.disconnect(_connectionId);
      print("Desconectado do SQL Server.");
    } catch (e) {
      print("Erro ao desconectar: $e");
    }
  }
}