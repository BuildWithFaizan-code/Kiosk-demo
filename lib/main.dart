import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kiosksft_hotel/core/database/local_database.dart';
import 'package:kiosksft_hotel/core/theme/app_theme.dart';
import 'package:kiosksft_hotel/core/widgets/kiosk_web_frame.dart';
import 'package:kiosksft_hotel/features/checkin/data/repositories/checkin_repository_impl.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/bloc/checkin_bloc.dart';
import 'package:kiosksft_hotel/features/checkin/presentation/pages/checkin_flow_page.dart';
import 'package:kiosksft_hotel/features/welcome/data/repositories/welcome_repository_impl.dart';
import 'package:kiosksft_hotel/features/welcome/presentation/bloc/welcome_bloc.dart';
import 'package:window_manager/window_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SQLite database (Web IndexedDB / Native FFI)
  await LocalDatabase.database;

  // Guard window_manager calls for native desktop platforms only
  if (!kIsWeb) {
    if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
      await windowManager.ensureInitialized();
      WindowOptions windowOptions = const WindowOptions(
        size: Size(540, 960), // Half scale of 1080x1920 portrait for dev testing
        minimumSize: Size(360, 640),
        center: true,
        title: "EZinn Kiosk Console",
        titleBarStyle: TitleBarStyle.normal,
      );
      await windowManager.waitUntilReadyToShow(windowOptions, () async {
        await windowManager.show();
        await windowManager.focus();
      });
    }
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<WelcomeRepositoryImpl>(
          create: (context) => WelcomeRepositoryImpl(),
        ),
        RepositoryProvider<CheckinRepositoryImpl>(
          create: (context) => CheckinRepositoryImpl(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<WelcomeBloc>(
            create: (context) => WelcomeBloc(
              welcomeRepository: context.read<WelcomeRepositoryImpl>(),
            ),
          ),
          BlocProvider<CheckinBloc>(
            create: (context) => CheckinBloc(
              checkinRepository: context.read<CheckinRepositoryImpl>(),
            ),
          ),
        ],
        child: MaterialApp(
          title: "EZinn Kiosk",
          theme: AppTheme.themeData,
          debugShowCheckedModeBanner: false,
          builder: (context, child) {
            return KioskWebFrame(child: child ?? const SizedBox.shrink());
          },
          home: const CheckinFlowPage(),
        ),
      ),
    );
  }
}
