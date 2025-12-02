import 'package:flutter_way/feature/list_example/presentation/list_example_page.dart';
import 'package:flutter_way/navigation/app_route.dart';
import 'package:go_router/go_router.dart';

final class ListExampleRoute extends AppRoute {
  ListExampleRoute() : super(path: '/list');
}

final List<RouteBase> listExampleRoutes = [
  GoRoute(
    path: ListExampleRoute().path,
    builder: (context, state) => const ListExamplePage(),
  ),
];
