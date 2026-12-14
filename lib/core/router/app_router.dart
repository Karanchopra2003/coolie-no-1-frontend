import 'package:go_router/go_router.dart';

import '../../features/authentication/presentation/screens/welcome_screen.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        return WelcomeScreen(
          onCreateAccount: () {},
          onSignIn: () {
            context.push('/login');
          },
        );
      },
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) {
        return LoginScreen(
          onBack: () {
            context.pop();
          },
          onSendOtp: (mobile) {},
          onSignIn: (identifier, password) {},
          onForgotPassword: () {},
          onRegister: () {},
        );
      },
    ),
  ],
);
