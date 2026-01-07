import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:vmsmobileapplication/vms.dart';




void main() async {
  runApp(DevicePreview(enabled: !kReleaseMode, builder: (context) => VMS()));
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(390, 800),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       useInheritedMediaQuery: false,
//       fontSizeResolver: FontSizeResolvers.height,
//       child: MultiProvider(
//         providers: [
//           ChangeNotifierProvider(create: (_) => AuthenticationProvider()),
//         ],
//         child: MaterialApp(
//           title: 'Flutter Demo',
//           debugShowCheckedModeBanner: false,
//           theme: ThemeData(
//             appBarTheme: const AppBarTheme(
//               scrolledUnderElevation: 0,
//               elevation: 0,
//             ),
//             useMaterial3: true,
//           ),
//           navigatorKey: AppRouter.navKey,
//           onGenerateRoute: AppRouter.onGenerateRoute,
//           initialRoute: AppRouteStrings.base,
//         ),
//       ),
//     );
//   }
// }
