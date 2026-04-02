import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/bloc/setting_bloc.dart';
import 'package:test/di.dart';
import 'package:test/generated/l10n.dart';
import 'package:test/local/shared_preferences_local.dart';
import 'package:test/router/app_router.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  await SharedPrefs().init();
  runApp(
    BlocProvider.value(
      value: getIt.get<SettingBloc>()..add(SettingEvent.initSetting()),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingBloc settingBloc = context.watch();
    return BlocBuilder<SettingBloc, SettingState>(
      builder: (context, state) {
        return MaterialApp.router(
          localizationsDelegates: [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          locale: Locale(settingBloc.state.isEnglish),
          routerConfig: AppRoutes().router,
          themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
        );
      },
    );
  }
}
