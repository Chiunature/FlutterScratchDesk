import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

enum InspectorTab {
  python('Python 代码', Icons.code),
  device('设备详情', Icons.memory),
  ports('端口数据', Icons.monitor_heart_outlined);

  const InspectorTab(this.label, this.icon);
  final String label;
  final IconData icon;
}

class DevicePanel extends StatelessWidget {
  const DevicePanel({
    super.key,
    required this.tab,
    required this.onSelect,
    required this.onClose,
    required this.onResize,
  });

  final InspectorTab tab;
  final ValueChanged<InspectorTab> onSelect;
  final VoidCallback onClose;
  final ValueChanged<double> onResize;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFF),
            border: Border(left: BorderSide(color: colors.outline)),
          ),
          child: Column(
            children: [
              Container(
                height: 44,
                padding: const EdgeInsets.only(left: 8, right: 4),
                decoration: BoxDecoration(
                  color: colors.surface,
                  border: Border(bottom: BorderSide(color: colors.outline)),
                ),
                child: Row(
                  children: [
                    for (final item in InspectorTab.values)
                      Expanded(
                        child: InkWell(
                          onTap: () => onSelect(item),
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: tab == item
                                      ? colors.primary
                                      : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                item.label,
                                style: TextStyle(
                                  color: tab == item
                                      ? colors.primary
                                      : colors.onSurface,
                                  fontWeight: tab == item
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    IconButton(
                      tooltip: '收起右侧面板',
                      onPressed: onClose,
                      icon: const Icon(Icons.keyboard_double_arrow_right),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: switch (tab) {
                  InspectorTab.python => const _PythonPreview(),
                  InspectorTab.device => const _DeviceDetails(),
                  InspectorTab.ports => const Center(
                    child: Text('连接设备后可查看端口数据'),
                  ),
                },
              ),
            ],
          ),
        ),
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: 7,
          child: MouseRegion(
            cursor: SystemMouseCursors.resizeColumn,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onHorizontalDragUpdate: (event) => onResize(event.delta.dx),
            ),
          ),
        ),
      ],
    );
  }
}

class _DeviceDetails extends StatelessWidget {
  const _DeviceDetails();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text('设备未连接', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        const Text('当前为界面预览，硬件通信尚未接入。'),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: null,
          icon: const Icon(Icons.usb),
          label: const Text('USB 串口'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: null,
          icon: const Icon(Icons.bluetooth),
          label: const Text('蓝牙'),
        ),
      ],
    );
  }
}

class _PythonPreview extends StatelessWidget {
  const _PythonPreview();

  static const code = '''from spark import robot

while True:
    if robot.distance() < 15:
        robot.stop()
        robot.turn_right(90)
    else:
        robot.forward(50)''';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 10, 16),
      children: [
        Row(
          children: [
            Text('只读示例', style: theme.textTheme.bodySmall),
            const Spacer(),
            IconButton(
              tooltip: '复制示例代码',
              icon: const Icon(Icons.copy_outlined, size: 17),
              onPressed: () async {
                await Clipboard.setData(const ClipboardData(text: code));
                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('已复制示例代码')));
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Text(
                List.generate(code.split('\n').length, (i) => i + 1).join('\n'),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 13,
                  height: 1.85,
                ),
              ),
              const SelectableText(
                code,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 13,
                  height: 1.85,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
