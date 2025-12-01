import 'package:flutter_way/core/di/core_di.dart';
import 'package:get_it/get_it.dart';

class DI {
  static Future<void> registerDependencies() async {
    CoreDI.registerDependencies();

    await GetIt.I.allReady();
  }
}
