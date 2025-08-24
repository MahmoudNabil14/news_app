import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:news_app/layout/news_app/app_cubit/app_states.dart';
import 'package:news_app/layout/news_app/app_cubit/theme_cubit.dart';
import 'package:news_app/layout/news_app/cubit/cubit.dart';
import 'package:news_app/shared/bloc_observer.dart';
import 'package:news_app/shared/components/constants.dart';
import 'package:news_app/shared/network/local/cache_helper/cache_helper.dart';
import 'package:news_app/shared/network/shared/dio_helper.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import 'layout/news_app/news_layout.dart';

void main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize BLoC observer for debugging
  Bloc.observer = MyBlocObserver();
  
  // Initialize network and local storage
  DioHelper.init();
  await CacheHelper.init();
  
  // Get saved theme preference
  bool? isDark = CacheHelper.getBoolean(key: DARK_MODE_KEY);
  
  // Run the app with the saved theme preference
  runApp(MyApp(isDark ?? false));
}

class MyApp extends StatelessWidget {
  final bool isDark;
  
  const MyApp(this.isDark, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Theme management cubit
        BlocProvider(
          create: (context) => ThemeCubit()..toggleTheme(fromShared: isDark),
        ),
        // News data cubit
        BlocProvider(
          create: (context) => NewsCubit()..getBusiness(),
        ),
      ],
      child: BlocConsumer<ThemeCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          final themeCubit = ThemeCubit.get(context);
          
          return RefreshConfiguration(
            // Pull-to-refresh configuration
            headerBuilder: () => WaterDropMaterialHeader(color: Colors.orange),
            footerBuilder: () => ClassicFooter(),
            headerTriggerDistance: 80.0,
            springDescription: SpringDescription(stiffness: 170, damping: 16, mass: 1.9),
            maxOverScrollExtent: 100,
            maxUnderScrollExtent: 0,
            enableScrollWhenRefreshCompleted: true,
            enableLoadingWhenFailed: true,
            hideFooterWhenNotFull: false,
            enableBallisticLoad: true,
            
            child: MaterialApp(
              // Light theme configuration
              theme: ThemeData(
                primarySwatch: Colors.orange,
                scaffoldBackgroundColor: Colors.white,
                appBarTheme: AppBarTheme(
                  titleSpacing: 20.0,
                  titleTextStyle: TextStyle(
                    fontSize: 20.0,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  backwardsCompatibility: false,
                  systemOverlayStyle: SystemUiOverlayStyle(
                    statusBarColor: Colors.white,
                    statusBarIconBrightness: Brightness.dark,
                  ),
                  backgroundColor: Colors.white,
                  elevation: 0.0,
                  iconTheme: IconThemeData(
                    color: Colors.black
                  ),
                ),
                textTheme: TextTheme(
                  bodyText1: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.black
                  )
                ),
                bottomNavigationBarTheme: BottomNavigationBarThemeData(
                  selectedItemColor: Colors.orange,
                  unselectedItemColor: Colors.grey,
                  type: BottomNavigationBarType.fixed,
                  backgroundColor: Colors.white,
                ),
                cardColor: Colors.white,
              ),
              
              // Dark theme configuration
              darkTheme: ThemeData(
                primarySwatch: Colors.orange,
                primaryColor: Colors.white,
                inputDecorationTheme: InputDecorationTheme(
                  labelStyle: TextStyle(
                    color: Colors.white,
                  ),
                ),
                scaffoldBackgroundColor: HexColor('333739'),
                appBarTheme: AppBarTheme(
                  titleSpacing: 20.0,
                  titleTextStyle: TextStyle(
                    fontSize: 20.0,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  backwardsCompatibility: false,
                  systemOverlayStyle: SystemUiOverlayStyle(
                    statusBarColor: HexColor('333739'),
                    statusBarIconBrightness: Brightness.light,
                  ),
                  backgroundColor: HexColor('333739'),
                  elevation: 0.0,
                  iconTheme: IconThemeData(
                    color: Colors.white
                  ),
                ),
                iconTheme: IconThemeData(
                  color: Colors.white,
                ),
                textTheme: TextTheme(
                  bodyText1: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.white
                  )
                ),
                bottomNavigationBarTheme: BottomNavigationBarThemeData(
                  selectedItemColor: Colors.orange,
                  unselectedItemColor: Colors.grey,
                  type: BottomNavigationBarType.fixed,
                  backgroundColor: HexColor('333739'),
                ),
                cardColor: HexColor('444444'),
              ),
              
              // Use the theme mode from the ThemeCubit
              themeMode: themeCubit.themeMode,
              debugShowCheckedModeBanner: false,
              home: NewsApp(),
            ),
          );
        },
      ),
    );
  }
}
