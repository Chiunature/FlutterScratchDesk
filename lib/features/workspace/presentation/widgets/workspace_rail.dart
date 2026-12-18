import 'package:material_ui/material_ui.dart';

import 'device_panel.dart';

class WorkspaceRail extends StatelessWidget {
  const WorkspaceRail({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.onToggleLog,
  });

  final InspectorTab? selected;
  final ValueChanged<InspectorTab> onSelect;
  final VoidCallback onToggleLog;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 56,
      padding: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        border: Border(right: BorderSide(color: colors.outline)),
      ),
      child: Column(
        spacing: 8,
        children: [
          for (final tab in [
            InspectorTab.device,
            InspectorTab.ports,
            InspectorTab.python,
          ])
            IconButton(
              tooltip: tab.label,
              icon: Icon(tab.icon),
              style: IconButton.styleFrom(
                fixedSize: const Size.square(40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor: selected == tab
                    ? colors.primary.withValues(alpha: .1)
                    : null,
                foregroundColor: selected == tab
                    ? colors.primary
                    : colors.onSurface,
              ),
              onPressed: () => onSelect(tab),
            ),
          IconButton(
            tooltip: '切换日志面板',
            onPressed: onToggleLog,
            icon: const Icon(Icons.terminal),
          ),
        ],
      ),
    );
  }
}
