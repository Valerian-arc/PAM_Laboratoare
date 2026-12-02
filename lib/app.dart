import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/di/injection.dart';
import 'core/theme/app_colors.dart';
import 'presentation/providers/course_overview_provider.dart';
import 'presentation/providers/home_provider.dart';
import 'presentation/providers/navigation_provider.dart';
import 'presentation/screens/main_navigation_screen.dart';

class LearningApp extends StatelessWidget {
  final AppDependencies dependencies;

  const LearningApp({super.key, required this.dependencies});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(
          create: (_) => HomeProvider(dependencies.getHomeFeed)..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => CourseOverviewProvider(
            dependencies.getCourseDetails,
            dependencies.enrollInCourse,
          )..load(),
        ),
      ],
      child: MaterialApp(
        title: 'Learning App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Poppins',
          scaffoldBackgroundColor: AppColors.homeBackground,
          primaryColor: AppColors.primaryBlue,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primaryBlue,
            primary: AppColors.primaryBlue,
            secondary: AppColors.accentOrange,
          ),
        ),
        home: const MainNavigationScreen(),
      ),
    );
  }
}
