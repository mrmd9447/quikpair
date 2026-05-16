// lib/main.dart - Application entry point
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quikpair/config/theme/app_theme.dart';
import 'package:quikpair/config/router/app_router.dart';
import 'package:quikpair/core/services/local_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.init();
  runApp(
    const ProviderScope(
      child: QuikpairApp(),
    ),
  );
}

class QuikpairApp extends ConsumerWidget {
  const QuikpairApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = AppRouter.router;
    final isDarkMode = ref.watch(themeProvider);

    return MaterialApp.router(
      title: 'Quikpair - Repair Shop Management',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}

// Theme provider
final themeProvider = StateProvider<bool>((ref) => false);
