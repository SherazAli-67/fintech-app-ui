import 'package:fintech_app_ui/presentation/providers/home_provider.dart';
import 'package:fintech_app_ui/presentation/screens/home_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.home.routeName,
  routes: [
    GoRoute(
      path: NamedRoutes.home.routeName,
      builder: (ctx, state)=> ChangeNotifierProvider(
        create: (_)=> HomeProvider(),
        child: const HomeScreen(),
      ),
    ),
  ],
);

enum NamedRoutes {
  home('/home');

  final String routeName;
  const NamedRoutes(this.routeName);
}
