import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/app_cubit/app_states.dart';
import 'package:news_app/layout/news_app/app_cubit/theme_cubit.dart';

/// Settings screen for the app
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ThemeCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        final themeCubit = ThemeCubit.get(context);
        
        return Scaffold(
          appBar: AppBar(
            title: Text('Settings'),
            elevation: 1.0,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Appearance section
                  _buildSectionHeader(context, 'Appearance'),
                  SizedBox(height: 16.0),
                  
                  // Dark mode toggle
                  _buildSettingCard(
                    context,
                    title: 'Dark Mode',
                    subtitle: 'Toggle between light and dark theme',
                    icon: Icons.dark_mode,
                    trailing: Switch(
                      value: themeCubit.isDark,
                      activeColor: Colors.orange,
                      onChanged: (_) => themeCubit.toggleTheme(),
                    ),
                  ),
                  SizedBox(height: 24.0),
                  
                  // About section
                  _buildSectionHeader(context, 'About'),
                  SizedBox(height: 16.0),
                  
                  // App info
                  _buildSettingCard(
                    context,
                    title: 'News App',
                    subtitle: 'Version 1.0.0',
                    icon: Icons.info_outline,
                  ),
                  
                  // Info card
                  SizedBox(height: 24.0),
                  _buildInfoCard(
                    context, 
                    themeCubit.isDark,
                    'You can also toggle dark mode by tapping the brightness icon in the app bar.',
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  
  /// Builds a section header with the given title
  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.headline6?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  
  /// Builds a settings card with the given parameters
  Widget _buildSettingCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    Widget? trailing,
  }) {
    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        title: Text(
          title,
          style: Theme.of(context).textTheme.subtitle1?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            subtitle,
            style: Theme.of(context).textTheme.caption,
          ),
        ),
        leading: CircleAvatar(
          backgroundColor: Colors.orange.withOpacity(0.2),
          child: Icon(
            icon,
            color: Colors.orange,
          ),
        ),
        trailing: trailing,
      ),
    );
  }
  
  /// Builds an info card with the given message
  Widget _buildInfoCard(BuildContext context, bool isDark, String message) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: isDark ? Colors.orange.withOpacity(0.2) : Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: Colors.orange.withOpacity(0.3),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: Colors.orange,
              ),
              SizedBox(width: 8.0),
              Text(
                'Tip',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.0),
          Text(
            message,
            style: Theme.of(context).textTheme.bodyText2,
          ),
        ],
      ),
    );
  }
}
