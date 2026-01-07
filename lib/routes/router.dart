
import 'package:flutter/material.dart';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Map<String, WidgetBuilder> namedRoutes(RouteSettings setting) => {
  // 'splash_screen': (BuildContext context) => const SplashScreen(),
  // 'signin': (BuildContext context) => const SignInScreen(),
  // 'login': (BuildContext context) => const LoginPage(),
  // 'otp': (BuildContext context) => const OTPPage(),
  // 'home': (BuildContext context) => const HomePage(),
};

Map<String, WidgetBuilder> _routes = {
  // 'splash_screen': (BuildContext context) => const SplashPage(),
  // 'signup': (BuildContext context) => const SignUpPage(),
  // 'login': (BuildContext context) => const LoginPage(),
  // 'otp': (BuildContext context) => const OTPPage(),
  // 'home': (BuildContext context) => const HomePage(),
};

Map<String, WidgetBuilder> get routes => _routes;

void navigateToPage(BuildContext context, Widget page) {
  Navigator.push(
    context,
    PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        return SlideTransition(position: offsetAnimation, child: child);
      },
    ),
  );
}

void navigateToPageOutOfNavBar(BuildContext context, Widget page) {
  Navigator.of(
    context,
    rootNavigator: true,
  ).push(MaterialPageRoute(builder: (context) => page));
}

void navigateToNextPageWithoutHistory(BuildContext context, String page) {
  Navigator.pushReplacementNamed(context, page);
}

void backNavigator(BuildContext context) {
  Navigator.pop(context);
}