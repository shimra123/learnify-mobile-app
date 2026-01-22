import 'package:learnify_project03/core/common/app/providers/tab_navigator.dart';
import 'package:learnify_project03/core/common/views/persistent_view.dart';
import 'package:learnify_project03/core/services/injection_container.dart';
import 'package:learnify_project03/src/chat/presentation/cubit/chat_cubit.dart';
import 'package:learnify_project03/src/chat/presentation/views/groups_view.dart';
import 'package:learnify_project03/src/course/features/videos/presentation/cubit/video_cubit.dart';
import 'package:learnify_project03/src/course/presentation/cubit/course_cubit.dart';
import 'package:learnify_project03/src/course/presentation/lead/leaders.dart';
import 'package:learnify_project03/src/home/presentation/views/home_view.dart';
import 'package:learnify_project03/src/notifications/presentation/cubit/notification_cubit.dart';
import 'package:learnify_project03/src/profile/presentation/views/profile_view.dart';
import 'package:learnify_project03/src/quick_access/presentation/providers/quick_access_tab_controller.dart';
import 'package:learnify_project03/src/quick_access/presentation/views/quick_access_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class DashboardController extends ChangeNotifier {
  List<int> _indexHistory = [0];
  final List<Widget> _screens = [
    ChangeNotifierProvider(
      create:
          (_) => TabNavigator(
            TabItem(
              child: MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => sl<CourseCubit>()),
                  BlocProvider(create: (_) => sl<VideoCubit>()),
                  BlocProvider.value(value: sl<NotificationCubit>()),
                ],
                child: const HomeView(),
              ),
            ),
          ),
      child: const PersistentView(),
    ),
    // 1 - Materials
    ChangeNotifierProvider(
      create:
          (_) => TabNavigator(
            TabItem(
              child: BlocProvider(
                create: (context) => sl<CourseCubit>(),
                child: ChangeNotifierProvider(
                  create: (_) => QuickAccessTabController(),
                  child: const QuickAccessView(),
                ),
              ),
            ),
          ),
      child: const PersistentView(),
    ),
    // 2 -  Leaders
    ChangeNotifierProvider(
      create: (_) => TabNavigator(TabItem(child: const LeaderboardScreen())),
      child: const PersistentView(),
    ),
    // 3 - Chat
    ChangeNotifierProvider(
      create:
          (_) => TabNavigator(
            TabItem(
              child: BlocProvider(
                create: (_) => sl<ChatCubit>(),
                child: const GroupsView(),
              ),
            ),
          ),
      child: const PersistentView(),
    ),
    // 4 - Profile
    ChangeNotifierProvider(
      create: (_) => TabNavigator(TabItem(child: const ProfileView())),
      child: const PersistentView(),
    ),
  ];

  List<Widget> get screens => _screens;
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void changeIndex(int index) {
    if (_currentIndex == index) return;
    _currentIndex = index;
    _indexHistory.add(index);
    notifyListeners();
  }

  void goBack() {
    if (_indexHistory.length == 1) return;
    _indexHistory.removeLast();
    _currentIndex = _indexHistory.last;
    notifyListeners();
  }

  void resetIndex() {
    _indexHistory = [0];
    _currentIndex = 0;
    notifyListeners();
  }
}
