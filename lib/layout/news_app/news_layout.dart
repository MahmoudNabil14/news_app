import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/app_cubit/theme_cubit.dart';
import 'package:news_app/layout/news_app/cubit/cubit.dart';
import 'package:news_app/layout/news_app/cubit/states.dart';
import 'package:news_app/modules/search/search_screen.dart';
import 'package:news_app/modules/settings/settings_screen.dart';
import 'package:news_app/shared/components/components.dart';

/// Main News App layout widget
class NewsApp extends StatelessWidget {
  const NewsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (context, state) {},
      builder: (context, state) {
        final newsCubit = NewsCubit.get(context);
        final themeCubit = ThemeCubit.get(context);
        
        return Scaffold(
          appBar: AppBar(
            title: Text('News App'),
            actions: [
              // Search button
              IconButton(
                onPressed: () => navigateTo(context, SearchScreen()),
                icon: Icon(Icons.search),
                tooltip: 'Search',
              ),
              
              // Theme toggle button
              IconButton(
                onPressed: () => themeCubit.toggleTheme(),
                icon: Icon(themeCubit.themeIcon),
                tooltip: themeCubit.themeTooltip,
              ),
              
              // Settings button
              IconButton(
                onPressed: () => navigateTo(context, SettingsScreen()),
                icon: Icon(Icons.settings),
                tooltip: 'Settings',
              ),
            ],
          ),
          
          // Main content area - shows the selected tab's screen
          body: newsCubit.screens[newsCubit.currentIndex],
          
          // Bottom navigation
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: newsCubit.currentIndex,
            onTap: (index) => newsCubit.changeBottomNavBar(index),
            items: newsCubit.bottomItems,
          ),
        );
      },
    );
  }
}
