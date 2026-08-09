import 'package:flutter/material.dart';
import 'package:smart_todo/app/di/injection_container.dart' as di;
import 'package:smart_todo/app/router/app_router.dart';
import 'package:smart_todo/app/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const SmartTodoApp());
}

class SmartTodoApp extends StatelessWidget {
  const SmartTodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Smart Todo',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
    
  }
}
