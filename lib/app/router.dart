import 'package:go_router/go_router.dart';

import '../features/home/home_screen.dart';

/// Central navigation graph. New features add a route here rather than
/// each screen managing its own `Navigator.push`.
final appRouter = GoRouter(
  routes: [GoRoute(path: '/', builder: (context, state) => const HomeScreen())],
);
