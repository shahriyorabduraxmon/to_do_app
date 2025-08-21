import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app/core/extension/size_extension.dart';
import 'package:to_do_app/core/utils/system_bar.dart';
import 'package:to_do_app/features/main/presentation/controller/bloc/main_bloc.dart';
import 'assets/app_theme.dart';
import 'core/navigation/app_routs.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SystemBar.setOverlayStyle();
    initial();
  }

  void initial() {
    SizeConfig().init(context);
  }
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => MainBloc()..add(GetTasksEvent())),
      ],
      child: MaterialApp.router(
        title: 'to_do_app',
        debugShowCheckedModeBanner: false,
        theme: appThemeData,
        routerConfig: AppRouts.router,
        builder: (context, child) {
          return child!;
        },
      ),
    );
  }
}
