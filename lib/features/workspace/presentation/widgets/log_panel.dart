import 'package:material_ui/material_ui.dart';

class LogPanel extends StatefulWidget {
  const LogPanel({
    super.key,
    required this.expanded,
    required this.messages,
    required this.onToggle,
    required this.onClear,
    required this.onResize,
  });

  final bool expanded;
  final List<String> messages;
  final VoidCallback onToggle;
  final VoidCallback onClear;
  final ValueChanged<double> onResize;

  @override
  State<LogPanel> createState() => _LogPanelState();
}

class _LogPanelState extends State<LogPanel> {
  static const _tabs = ['运行日志', '编译输出', '问题'];
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        MouseRegion(
          cursor: widget.expanded
              ? SystemMouseCursors.resizeRow
              : MouseCursor.defer,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragUpdate: widget.expanded
                ? (event) => widget.onResize(event.delta.dy)
                : null,
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: colors.outline)),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 34,
          child: Row(
            children: [
              const SizedBox(width: 12),
              for (var i = 0; i < _tabs.length; i++)
                InkWell(
                  onTap: () {
                    setState(() => _index = i);
                    if (!widget.expanded) widget.onToggle();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: i == _index
                              ? colors.primary
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(
                      _tabs[i],
                      style: TextStyle(
                        color: i == _index ? colors.primary : colors.onSurface,
                      ),
                    ),
                  ),
                ),
              const Spacer(),
              IconButton(
                tooltip: '清空运行日志',
                onPressed: _index == 0 && widget.messages.isNotEmpty
                    ? widget.onClear
                    : null,
                icon: const Icon(Icons.delete_outline, size: 18),
              ),
              IconButton(
                tooltip: widget.expanded ? '收起日志' : '展开日志',
                onPressed: widget.onToggle,
                icon: Icon(
                  widget.expanded ? Icons.expand_more : Icons.expand_less,
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),
        if (widget.expanded)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              children: [
                if (_index == 0 && widget.messages.isNotEmpty)
                  for (final message in widget.messages.reversed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        spacing: 10,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: colors.primary,
                            size: 16,
                          ),
                          Expanded(child: Text(message)),
                        ],
                      ),
                    )
                else
                  Text(
                    ['暂无运行日志', '暂无编译输出', '暂无问题'][_index],
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
