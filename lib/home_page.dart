import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test/bloc/setting_bloc.dart';
import 'package:test/generated/l10n.dart';
import 'package:test/local/shared_preferences_local.dart';
import 'package:test/router/app_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String name = "";

  @override
  Widget build(BuildContext context) {
    final SettingBloc settingBloc = context.read();
    return Scaffold(
      appBar: AppBar(title: Text("My APP"), backgroundColor: Colors.red),
      body: Center(
        child: BlocBuilder<SettingBloc, SettingState>(
          buildWhen: (previous, current) =>
              previous.isEnglish != current.isEnglish,
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(S.current.hello, style: TextStyle(fontSize: 50)),
                ElevatedButton(
                  onPressed: () {
                    settingBloc.add(SettingEvent.setIsEnglish());
                  },
                  child: Text("Settheme"),
                ),
                ElevatedButton(
                  onPressed: () {
                    name = SharedPrefs().getName() ?? "";
                    setState(() {});
                  },
                  child: Text("getname"),
                ),

                ElevatedButton(
                  onPressed: () {
                    context.push(AppRouteConstant.detailPage);
                  },
                  child: Text("Push to Detail"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
