import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'core/di/di.dart';
import 'core/config/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/6_search_tab/bloc/search_bloc.dart';
import 'features/6_search_tab/view/search_tab_screen.dart';
import 'features/home_screen/home_screen.dart';
import 'features/authentication/presentation/auth_cubite/lang/cubite/lan_cubit.dart';

final getIt = GetIt.instance;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  runApp(
    BlocProvider(
      create: (context) => LanCubit(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movies App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      themeMode: ThemeMode.dark,
      locale: context.watch<LanCubit>().state,
      routes: {
        AppRoutes.homeScreen: (context) => const HomeScreen(),


        AppRoutes.searchTab: (context) => BlocProvider(
          create: (context) => getIt<SearchBloc>(),
          child: const SearchTabScreen(),
        ),
      },
      initialRoute: AppRoutes.homeScreen,
    );
  }
}