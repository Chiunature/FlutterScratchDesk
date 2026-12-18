import 'package:material_ui/material_ui.dart';

import '../features/workspace/presentation/pages/workspace_page.dart';
import 'theme/app_theme.dart';

class ScratchDeskApp extends StatelessWidget {
  const ScratchDeskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spark Studio',
      theme: AppTheme.light,
      home: const WorkspacePage(),
    );
  }
}
