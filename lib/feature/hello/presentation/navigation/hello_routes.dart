import 'package:flutter_way/feature/hello/presentation/hello_screen.dart';
import 'package:flutter_way/navigation/app_route.dart';
import 'package:go_router/go_router.dart';

final class HelloRoute extends AppRoute {
  HelloRoute() : super(path: '/');
}

final List<RouteBase> helloRoutes = [
  GoRoute(
    path: HelloRoute().path,
    builder: (context, state) => const HelloScreen(),
  ),
];
