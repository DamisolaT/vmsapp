import 'package:device_preview/device_preview.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';
import 'package:vmsmobileapplication/provider/authentication/auth_controller.dart';
import 'package:vmsmobileapplication/provider/branches/branches_controller.dart';
import 'package:vmsmobileapplication/provider/dashboad/dashboard_controller.dart';
import 'package:vmsmobileapplication/provider/meetings/meetings_controller.dart';
import 'package:vmsmobileapplication/provider/profile/profile_controller.dart';
import 'package:vmsmobileapplication/routes/fadepage.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/splash_screen.dart';

class VMS extends StatefulWidget {
  const VMS({super.key});

  @override
  State<VMS> createState() => _VMSState();
}

class _VMSState extends State<VMS> {
  late OverlayEntry _overlayEntry;
  bool _isOverlayVisible = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {});

    _overlayEntry = _createOverlayEntry();
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => Positioned(
        top: 50.0,
        left: MediaQuery.of(context).size.width * 0.1,
        width: MediaQuery.of(context).size.width * 0.8,
        child: Material(
          elevation: 4.0,
          child: Column(
            children: [
              const ListTile(title: Text('Overlay Header')),
              ElevatedButton(
                onPressed: _hideOverlay,
                child: const Text('Hide Overlay'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _hideOverlay() {
    if (_isOverlayVisible) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _overlayEntry.remove();
          setState(() {
            _isOverlayVisible = false;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthController()),
          ChangeNotifierProvider(create: (_) => DashboardController()),
          ChangeNotifierProvider(create: (_) => BranchesController()),
          ChangeNotifierProvider(create: (_) => ProfileController()),
          ChangeNotifierProvider(create: (_) => MeetingsController()),
        ],
        child: ScreenUtilInit(
          designSize: const Size(430, 932),
          minTextAdapt: true,
          splitScreenMode: true,
          useInheritedMediaQuery: true,
          fontSizeResolver: FontSizeResolvers.height,
          builder: (BuildContext context, Widget? child) {
            return OverlaySupport(
              child: DevicePreview.appBuilder(
                context,
                MaterialApp(
                  title: 'VMS',
                  locale: DevicePreview.locale(context),
                  localizationsDelegates: const [
                    DefaultMaterialLocalizations.delegate,
                    DefaultCupertinoLocalizations.delegate,
                    DefaultWidgetsLocalizations.delegate,
                  ],
                  navigatorKey: navigatorKey,
                  debugShowCheckedModeBanner: false,
                  builder: (context, child) {
                    // EasyLoading remains wrapped inside
                    return EasyLoading.init()(context, child);
                  },
                  home: const Stack(children: [SplashScreen()]),
                  onGenerateRoute: (RouteSettings settings) {
                    final routes = namedRoutes(settings);
                    final WidgetBuilder? builder = routes[settings.name];
                    return FadePageRouteBuilder(
                      builder: builder!,
                      settings: settings,
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
