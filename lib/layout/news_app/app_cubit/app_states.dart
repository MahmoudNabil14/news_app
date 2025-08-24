/// Base class for all app states
abstract class AppStates {}

/// Initial state when the app starts
class AppInitialState extends AppStates {}

/// State when the theme changes
class AppChangeThemeState extends AppStates {}

// Legacy states - kept for backward compatibility
class AppChangeBottomNavIndexState extends AppStates {}
class AppCreateDatabaseState extends AppStates {}
class AppInsertDatabaseState extends AppStates {}
class AppGetDatabaseState extends AppStates {}
class AppUpdateDatabaseState extends AppStates {}
class AppDeleteDatabaseState extends AppStates {}
class AppChangeBottomSheetState extends AppStates {}
class AppChangeTasksState extends AppStates {}
class AppChangeStatus extends AppStates {}
class AppChangeAppThemeStatus extends AppStates {}
