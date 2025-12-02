import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_way/feature/hello/presentation/navigation/hello_routes.dart';
import 'package:flutter_way/feature/list_example/presentation/navigation/list_example_routes.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final routeObserver = RouteObserver<PageRoute<dynamic>>();

final navigationRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: ListExampleRoute().path,
  debugLogDiagnostics: kDebugMode,
  observers: [routeObserver],
  redirect: (context, state) {},
  routes: [
    ...helloRoutes,
    ...listExampleRoutes,
  ],
);
