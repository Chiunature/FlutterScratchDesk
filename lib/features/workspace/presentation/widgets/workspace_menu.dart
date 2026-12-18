import 'package:material_ui/material_ui.dart';

class WorkspaceMenu extends StatelessWidget {
  const WorkspaceMenu({
    super.key,
    required this.compact,
    required this.title,
    required this.onRename,
    required this.onToggleLog,
    required this.onTogglePanel,
    required this.onReset,
  });

  final bool compact;
  final String title;
  final ValueChanged<String> onRename;
  final VoidCallback onToggleLog;
  final VoidCallback onTogglePanel;
  final VoidCallback onReset;

  Future<void> _rename(BuildContext context) async {
    var name = title;
    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        void submit() {
          if (name.trim().isNotEmpty) Navigator.pop(context, name.trim());
        }

        return AlertDialog(
          title: const Text('重命名项目'),
          content: TextFormField(
            initialValue: title,
            autofocus: true,
            maxLength: 40,
            onChanged: (value) => name = value,
            onFieldSubmitted: (_) => submit(),
            decoration: const InputDecoration(hintText: '请输入项目名称'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
            FilledButton(onPressed: submit, child: const Text('确定')),
          ],
        );
      },
    );
    if (result != null && result != title) onRename(result);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.outline)),
      ),
      child: Row(
        children: [
          Icon(Icons.bolt_rounded, color: colors.primary, size: 30),
          Text('Spark Studio', style: theme.textTheme.titleMedium),
          const SizedBox(width: 14),
          MenuBar(
            style: const MenuStyle(
              elevation: WidgetStatePropertyAll(0),
              padding: WidgetStatePropertyAll(EdgeInsets.zero),
              backgroundColor: WidgetStatePropertyAll(Colors.transparent),
            ),
            children: [
              SubmenuButton(
                menuChildren: [
                  const MenuItemButton(child: Text('新建')),
                  const MenuItemButton(child: Text('打开…')),
                  const MenuItemButton(child: Text('保存')),
                  MenuItemButton(
                    onPressed: () => _rename(context),
                    child: const Text('重命名项目'),
                  ),
                ],
                child: const Text('文件'),
              ),
              const SubmenuButton(
                menuChildren: [
                  MenuItemButton(child: Text('撤销')),
                  MenuItemButton(child: Text('重做')),
                ],
                child: Text('编辑'),
              ),
              SubmenuButton(
                menuChildren: [
                  MenuItemButton(
                    onPressed: onTogglePanel,
                    child: const Text('切换右侧面板'),
                  ),
                  MenuItemButton(
                    onPressed: onToggleLog,
                    child: const Text('切换日志面板'),
                  ),
                  MenuItemButton(
                    onPressed: onReset,
                    child: const Text('恢复默认布局'),
                  ),
                ],
                child: const Text('视图'),
              ),
              SubmenuButton(
                menuChildren: [
                  MenuItemButton(
                    onPressed: () => showAboutDialog(
                      context: context,
                      applicationName: 'Spark Studio',
                      children: const [Text('当前是布局预览。积木编辑、文件保存和硬件通信尚未接入。')],
                    ),
                    child: const Text('关于 Spark Studio'),
                  ),
                ],
                child: const Text('帮助'),
              ),
            ],
          ),
          Expanded(
            child: Center(
              child: TextButton(
                onPressed: () => _rename(context),
                style: TextButton.styleFrom(foregroundColor: colors.onSurface),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    Flexible(
                      child: Text(title, overflow: TextOverflow.ellipsis),
                    ),
                    const Icon(Icons.edit_outlined, size: 15),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: !compact ? 330 : 8),
          IconButton(
            tooltip: '恢复默认布局',
            icon: const Icon(Icons.dashboard_customize_outlined),
            onPressed: onReset,
          ),
        ],
      ),
    );
  }
}
