import 'package:notes_app_serverpod_client/notes_app_serverpod_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

class ClientService {
  static late final Client client;
  late String serverUrl;

  static void init() {
    const serverUrlFromEnv = String.fromEnvironment('SERVER_URL');
    final serverUrl = serverUrlFromEnv.isEmpty
        ? 'http://$localhost:8080/'
        : serverUrlFromEnv;

    client = Client(serverUrl)
      ..connectivityMonitor = FlutterConnectivityMonitor();
  }
}
