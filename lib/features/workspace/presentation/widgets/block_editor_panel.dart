import 'package:material_ui/material_ui.dart';

/// 仅用于验证桌面布局。接入 WebView 时由原编辑器统一提供分类、积木和画布。
class BlockEditorPanel extends StatelessWidget {
  const BlockEditorPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, bounds) => Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (bounds.maxWidth >= 580) const _SampleToolbox(),
          const Expanded(child: _SampleCanvas()),
        ],
      ),
    );
  }
}

class _SampleToolbox extends StatefulWidget {
  const _SampleToolbox();

  @override
  State<_SampleToolbox> createState() => _SampleToolboxState();
}

class _SampleToolboxState extends State<_SampleToolbox> {
  static const groups = [
    ('事件', Color(0xFFFFBA08), ['当程序启动', '当按键按下']),
    (
      '运动',
      Color(0xFF2563EB),
      ['前进  50 %', '后退  50 %', '左转  90 度', '右转  90 度', '设置速度  60', '停止运动'],
    ),
    ('控制', Color(0xFFF79413), ['重复执行', '等待  1  秒', '如果 … 那么']),
    ('传感器', Color(0xFF00A9B5), ['超声波距离 (cm)', '检测到颜色']),
    ('运算', Color(0xFF2BB673), ['随机数  1 到 10', '取整']),
    ('变量', Color(0xFFF97352), ['设置变量', '改变变量']),
    ('自定义', Color(0xFFDB52AC), ['定义积木']),
  ];
  int selected = 1;

  @override
  Widget build(BuildContext context) {
    final (name, color, blocks) = groups[selected];
    final theme = Theme.of(context);
    return Row(
      children: [
        SizedBox(
          width: 92,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
            children: [
              for (var i = 0; i < groups.length; i++)
                ListTile(
                  dense: true,
                  selected: i == selected,
                  selectedTileColor: const Color(0xFFE9F1FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                  minLeadingWidth: 12,
                  horizontalTitleGap: 6,
                  leading: CircleAvatar(
                    radius: 6,
                    backgroundColor: groups[i].$2,
                  ),
                  title: Text(
                    groups[i].$1,
                    style: const TextStyle(fontSize: 13),
                  ),
                  onTap: () => setState(() => selected = i),
                ),
            ],
          ),
        ),
        Container(
          width: 170,
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            border: Border.symmetric(
              vertical: BorderSide(color: theme.colorScheme.outline),
            ),
          ),
          child: ListView(
            key: ValueKey(name),
            padding: const EdgeInsets.all(14),
            children: [
              Text(name, style: theme.textTheme.titleMedium),
              for (final block in blocks)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(top: 16),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Text(
                      block,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SampleCanvas extends StatefulWidget {
  const _SampleCanvas();

  @override
  State<_SampleCanvas> createState() => _SampleCanvasState();
}

class _SampleCanvasState extends State<_SampleCanvas> {
  int zoom = 100;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        const Positioned.fill(child: CustomPaint(painter: _GridPainter())),
        Positioned.fill(
          bottom: 44,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: 344,
                height: 332,
                child: Transform.scale(
                  scale: zoom / 100,
                  child: const CustomPaint(painter: _ExampleProgram()),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 10,
          right: 12,
          child: Material(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Theme.of(context).colorScheme.outline),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                IconButton(
                  tooltip: '缩小',
                  icon: const Icon(Icons.remove, size: 17),
                  onPressed: zoom <= 60
                      ? null
                      : () => setState(() => zoom -= 20),
                ),
                TextButton(
                  onPressed: () => setState(() => zoom = 100),
                  child: Text('$zoom%'),
                ),
                IconButton(
                  tooltip: '放大',
                  icon: const Icon(Icons.add, size: 17),
                  onPressed: zoom >= 160
                      ? null
                      : () => setState(() => zoom += 20),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final dot = Paint()..color = const Color(0xFFC6D7F2);
    for (double x = 10; x < size.width; x += 20) {
      for (double y = 10; y < size.height; y += 20) {
        canvas.drawCircle(Offset(x, y), 1, dot);
      }
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}

// 静态示意图，无拖拽、吸附或代码生成逻辑。
class _ExampleProgram extends CustomPainter {
  const _ExampleProgram();

  @override
  void paint(Canvas canvas, Size size) {
    void block(
      double x,
      double y,
      double w,
      double h,
      int color, [
      String label = '',
    ]) {
      final shape = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y, w, h),
        const Radius.circular(7),
      );
      canvas.drawRRect(shape, Paint()..color = Color(color));
      if (label.isEmpty) return;
      final text = TextPainter(
        text: TextSpan(
          text: label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      text.paint(canvas, Offset(x + 12, y + (h - text.height) / 2));
      text.dispose();
    }

    const orange = 0xFFFF9917;
    const blue = 0xFF2563EB;
    final hat = Path()
      ..moveTo(0, 12)
      ..quadraticBezierTo(40, -17, 85, 12)
      ..lineTo(0, 24)
      ..close();
    canvas.drawPath(hat, Paint()..color = const Color(0xFFFFB800));
    block(0, 10, 132, 36, 0xFFFFB800, '当程序启动');
    block(0, 46, 18, 286, orange);
    block(0, 46, 162, 36, orange, '重复执行');
    block(16, 80, 18, 230, orange);
    block(16, 80, 328, 46, orange, '如果');
    block(284, 80, 60, 46, orange, '那么');
    block(68, 86, 219, 34, 0xFF29AF6D);
    block(216, 86, 65, 34, 0xFF29AF6D, '< 15');
    block(74, 89, 143, 28, 0xFF009DAD, '超声波距离 (cm)');
    block(32, 126, 110, 40, blue, '停止运动');
    block(50, 160, 28, 12, blue);
    block(32, 167, 136, 40, blue, '右转   90   度');
    block(16, 207, 328, 42, orange, '否则');
    block(32, 249, 136, 40, blue, '前进   50   %');
    block(16, 289, 328, 21, orange);
    block(0, 310, 162, 22, orange);
  }

  @override
  bool shouldRepaint(_ExampleProgram oldDelegate) => false;
}
