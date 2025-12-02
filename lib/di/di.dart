import 'package:flutter_way/core/di/core_di.dart';
import 'package:flutter_way/feature/list_example/di/list_example_di.dart';
import 'package:get_it/get_it.dart';

class DI {
  static Future<void> registerDependencies() async {
    CoreDI.registerDependencies();
    ListExampleDI.registerDependencies();

    await GetIt.I.allReady();
  }
}
