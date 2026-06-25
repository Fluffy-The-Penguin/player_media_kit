import 'package:go_router/go_router.dart';
import '../../screens/home_screen.dart';
import '../../screens/player_screen.dart';

GoRouter buildRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, __) => const HomeScreen(),
      ),
      GoRoute(
        path: '/player',
        pageBuilder: (context, state) {
          final url = state.uri.queryParameters['url'] ?? '';
          final title = state.uri.queryParameters['title'] ?? 'Playing';
          return CustomTransitionPage(
            key: state.pageKey,
            child: PlayerScreen(videoUrl: url, title: title),
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
            transitionsBuilder: (_, __, ___, child) => child,
          );
        },
      ),
    ],
  );
}
