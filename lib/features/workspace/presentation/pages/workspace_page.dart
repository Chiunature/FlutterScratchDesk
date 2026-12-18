import 'package:material_ui/material_ui.dart';

import '../widgets/workspace_toolbar.dart';

class WorkspacePage extends StatelessWidget {
  const WorkspacePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const WorkspaceToolbar(),
          Expanded(
            child: (Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 240,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    border: Border(right: BorderSide(color: colors.outline)),
                  ),
                  child: Text('设备管理', style: theme.textTheme.titleMedium),
                ),
                Expanded(
                  child: ColoredBox(
                    color: colors.primaryContainer,
                    child: Center(
                      child: Text('积木编辑器', style: theme.textTheme.bodyMedium),
                    ),
                  ),
                ),
              ],
            )),
          ),
          Container(
            height: 160,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border(top: BorderSide(color: colors.outline)),
            ),
            child: Text('底部日志栏', style: theme.textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
