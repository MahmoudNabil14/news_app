import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/layout/news_app/cubit/states.dart';
import 'package:news_app/modules/business/business_screen.dart';
import 'package:news_app/modules/health/health_screen.dart';
import 'package:news_app/modules/science/science_screen.dart';
import 'package:news_app/modules/search/search_screen.dart';
import 'package:news_app/modules/settings/settings_screen.dart';
import 'package:news_app/modules/sports/sports_screen.dart';
import 'package:news_app/shared/components/constants.dart';
import 'package:news_app/shared/network/shared/dio_helper.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class NewsCubit extends Cubit<NewsStates>
{
  NewsCubit(): super(NewsInitialState());
  static NewsCubit get(context)=>BlocProvider.of(context);

  RefreshController busiRefreshController = RefreshController(initialRefresh: false);
  RefreshController sporRefreshController = RefreshController(initialRefresh: false);
  RefreshController scieRefreshController = RefreshController(initialRefresh: false);
  RefreshController healRefreshController = RefreshController(initialRefresh: false);

  int currentIndex = 0 ;

  List<BottomNavigationBarItem> bottomItems = [
    BottomNavigationBarItem(
      icon: Icon(Icons.business),
      label: 'Business'
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.sports),
      label: 'Sports'
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.science),
      label: 'Science'
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.medical_services_rounded),
      label: 'Health'
    ),
  ];

  List<Widget>screens = [
    BusinessScreen(),
    SportsScreen(),
    ScienceScreen(),
    HealthScreen(),
  ];

  List<dynamic> business = [];
  List<dynamic> sports = [];
  List<dynamic> science = [];
  List<dynamic> health = [];
  List<dynamic> search = [];

  /// Change the selected bottom navigation bar tab
  void changeBottomNavBar(int index) {
    currentIndex = index;
    
    // Load data for the selected tab if not already loaded
    switch (index) {
      case 1:
        getSports();
        break;
      case 2:
        getScience();
        break;
      case 3:
        getHealth();
        break;
    }
    
    emit(NewsBottomNavBarState());
  }

  /// Fetch business news articles
  Future<void> getBusiness() async {
    emit(NewsGetBusinessLoadingState());
    
    try {
      final response = await DioHelper.getData(
        url: 'v2/top-headlines', 
        query: {
          'country': DEFAULT_COUNTRY,
          'category': 'business',
          'apiKey': NEWS_API_KEY,
        }
      );
      
      business = response.data['articles'];
      emit(NewsGetBusinessSuccessState());
    } catch (error) {
      print('Error fetching business news: ${error.toString()}');
      emit(NewsGetBusinessErrorState(error.toString()));
    }
  }
  
  /// Fetch sports news articles
  Future<void> getSports() async {
    emit(NewsGetSportsLoadingState());
    
    if (sports.isEmpty) {
      try {
        final response = await DioHelper.getData(
          url: 'v2/top-headlines', 
          query: {
            'country': DEFAULT_COUNTRY,
            'category': 'sports',
            'apiKey': NEWS_API_KEY,
          }
        );
        
        sports = response.data['articles'];
        emit(NewsGetSportsSuccessState());
      } catch (error) {
        print('Error fetching sports news: ${error.toString()}');
        emit(NewsGetSportsErrorState(error.toString()));
      }
    } else {
      emit(NewsGetSportsSuccessState());
    }
  }
  
  /// Fetch science news articles
  Future<void> getScience() async {
    emit(NewsGetScienceLoadingState());
    
    if (science.isEmpty) {
      try {
        final response = await DioHelper.getData(
          url: 'v2/top-headlines', 
          query: {
            'country': DEFAULT_COUNTRY,
            'category': 'science',
            'apiKey': NEWS_API_KEY,
          }
        );
        
        science = response.data['articles'];
        emit(NewsGetScienceSuccessState());
      } catch (error) {
        print('Error fetching science news: ${error.toString()}');
        emit(NewsGetScienceErrorState(error.toString()));
      }
    } else {
      emit(NewsGetScienceSuccessState());
    }
  }
  
  /// Fetch health news articles
  Future<void> getHealth() async {
    emit(NewsGetHealthLoadingState());
    
    if (health.isEmpty) {
      try {
        final response = await DioHelper.getData(
          url: 'v2/top-headlines', 
          query: {
            'country': DEFAULT_COUNTRY,
            'category': 'health',
            'apiKey': NEWS_API_KEY,
          }
        );
        
        health = response.data['articles'];
        emit(NewsGetHealthSuccessState());
      } catch (error) {
        print('Error fetching health news: ${error.toString()}');
        emit(NewsGetHealthErrorState(error.toString()));
      }
    } else {
      emit(NewsGetHealthSuccessState());
    }
  }
  /// Search for news articles by query
  Future<void> getSearch(String query) async {
    if (query.isNotEmpty) {
      emit(NewsGetSearchLoadingState());
      
      try {
        final response = await DioHelper.getData(
          url: 'v2/everything', 
          query: {
            'q': query,
            'apiKey': NEWS_API_KEY,
          }
        );
        
        search = response.data['articles'];
        emit(NewsGetSearchSuccessState());
      } catch (error) {
        print('Error searching news: ${error.toString()}');
        emit(NewsGetSearchErrorState(error.toString()));
      }
    } else {
      // Clear search results if query is empty
      search = [];
      emit(NewsGetSearchSuccessState());
    }
  }
  /// Handle pull-to-refresh action
  Future<void> onRefresh() async {
    // Simulate network delay for better UX
    await Future.delayed(Duration(milliseconds: 1000));
    
    switch (currentIndex) {
      case 0: // Business
        business = [];
        BusinessScreen.business_list = [];
        await getBusiness();
        emit(NewsRefreshBusinessState());
        busiRefreshController.refreshCompleted();
        break;
        
      case 1: // Sports
        sports = [];
        SportsScreen.sports_list = [];
        await getSports();
        emit(NewsRefreshSportsState());
        sporRefreshController.refreshCompleted();
        break;
        
      case 2: // Science
        science = [];
        ScienceScreen.science_list = [];
        await getScience();
        emit(NewsRefreshScienceState());
        scieRefreshController.refreshCompleted();
        break;
        
      case 3: // Health
        health = [];
        HealthScreen.health_list = [];
        await getHealth();
        emit(NewsRefreshHealthState());
        healRefreshController.refreshCompleted();
        break;
    }
  }

  /// Handle loading more data (pagination)
  Future<void> onLoading() async {
    // Simulate network delay for better UX
    await Future.delayed(Duration(milliseconds: 1000));
    
    // Complete loading for the current tab
    switch (currentIndex) {
      case 0:
        busiRefreshController.loadComplete();
        break;
      case 1:
        sporRefreshController.loadComplete();
        break;
      case 2:
        scieRefreshController.loadComplete();
        break;
      case 3:
        healRefreshController.loadComplete();
        break;
    }
    
    // Note: This is where you would implement pagination logic
    // by loading more articles for the current category
  }
  }
