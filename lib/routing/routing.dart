import 'package:fintech_app_ui/presentation/providers/home_provider.dart';
import 'package:fintech_app_ui/presentation/providers/send_money_provider.dart';
import 'package:fintech_app_ui/presentation/screens/home_screen.dart';
import 'package:fintech_app_ui/presentation/screens/send_money_screen.dart';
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
    GoRoute(
      path: NamedRoutes.sendMoney.routeName,
      builder: (ctx, state)=> ChangeNotifierProvider(
        create: (_)=> SendMoneyProvider(),
        child: const SendMoneyScreen(),
      ),
    ),
  ],
);

enum NamedRoutes {
  home('/home'),
  sendMoney('/send-money');

  final String routeName;
  const NamedRoutes(this.routeName);
}
