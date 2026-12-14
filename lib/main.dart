import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: CoolieNo1App()));
}

class CoolieNo1App extends StatelessWidget {
  const CoolieNo1App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Coolie No. 1',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      routerConfig: appRouter,
    );
  }
}
