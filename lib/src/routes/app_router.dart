import 'package:go_router/go_router.dart';
import 'package:praposalapp/src/templates/templates_page.dart';
import 'package:praposalapp/src/editor/editor_page.dart';
import 'package:praposalapp/src/auth/login_page.dart';
import 'package:praposalapp/src/dashboard/dashboard_page.dart';
import 'package:praposalapp/src/landing/landing_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const LandingPage()),
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: '/templates',
      builder: (context, state) => const TemplatesPage(),
    ),
    GoRoute(
      path: '/editor/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'];
        return EditorPage(id: id);
      },
    ),
  ],
);
