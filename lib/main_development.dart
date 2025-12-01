import 'package:flutter_way/app.dart';
import 'package:flutter_way/bootstrap.dart';

Future<void> main() async {
  await bootstrap(
    () => const App(
      appEnvironmentBanner: .development,
    ),
  );
}
