import 'package:mssql_connection/mssql_connection.dart';

class SqlServerService {
  // Alteração/Manutenção futura: Altere as credenciais do seu servidor SQL Server aqui
  static const String _host = "NOTE-41";
  static const String _database = "DBMicrodata_Timavo";
  static const String _user = "sa";
  static const String _password = "SIMERP";
  static const String _port = "1433";

  // Singleton/Instância única do plugin mssql_connection na memória
  static final MssqlConnection _mssqlConnection = MssqlConnection.getInstance();

  // Variável de controle para sabermos se o canal está ativo e pronto
  static bool _estaConectado = false;

  static Future<void> conectar() async {
    try {
      // Alteração: Evita refazer o aperto de mão com o banco se a conexão já estiver aberta e estável
      if (_estaConectado) {
        print("SQL Server já estava conectado. Reaproveitando instância...");
        return;
      }

      print("Iniciando tentativa de conexão com SQL Server via mssql_connection...");

      // Alteração: O método connect() retorna obrigatoriamente um bool (true se conectou com sucesso)
      bool resultado = await _mssqlConnection.connect(
        ip: _host,
        port: _port,
        databaseName: _database,
        username: _user,
        password: _password,
        timeoutInSeconds: 10, // Alteração: Reduzido para 10 segundos para o app não travar esperando rede fora do ar
      );

      // Alteração crucial: Se o pacote retornar falso, força a entrada no bloco 'catch' explicando o motivo
      if (!resultado) {
        throw Exception("O servidor recusou a conexão. Verifique se o IP $_host está acessível na rede e se a porta $_port está liberada no Firewall.");
      }

      _estaConectado = true;
      print("Conectado com sucesso total ao SQL Server!");

    } catch (e) {
      _estaConectado = false;
      print("Erro crítico no método conectar(): $e");
      // Repassa o erro para a tela interceptar e mostrar na tarja preta (SnackBar)
      rethrow;
    }
  }

  // Permite que qualquer tela puxe os métodos de Query (.getData) de forma limpa
  static MssqlConnection get banco => _mssqlConnection;
}