import 'package:material_ui/material_ui.dart';

class WorkspaceToolbar extends StatelessWidget {
  const WorkspaceToolbar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(bottom: BorderSide(color: colors.outline)),
      ),
      child: Text('顶部工具栏', style: theme.textTheme.titleMedium),
    );
  }
}
