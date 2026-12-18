import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spark_studio/app/app.dart';
import 'package:spark_studio/features/workspace/presentation/widgets/block_editor_panel.dart';
import 'package:spark_studio/features/workspace/presentation/widgets/device_panel.dart';
import 'package:spark_studio/features/workspace/presentation/widgets/log_panel.dart';
import 'package:spark_studio/features/workspace/presentation/widgets/workspace_toolbar.dart';

void main() {
  Future<void> open(WidgetTester tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    await tester.pumpWidget(const ScratchDeskApp());
    await tester.pumpAndSettle();
  }

  testWidgets('宽屏显示代码，窄屏让出编辑空间，缩放后恢复', (tester) async {
    await open(tester);
    for (final size in const [
      Size(1280, 800),
      Size(800, 600),
      Size(680, 440),
      Size(520, 360),
      Size(1024, 640),
    ]) {
      await tester.binding.setSurfaceSize(size);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: size.toString());
      expect(
        find.byType(DevicePanel),
        size.width >= 1000 ? findsOneWidget : findsNothing,
      );
      expect(tester.getSize(find.byType(WorkspaceToolbar)).height, 56);
      expect(
        tester.getSize(find.byType(BlockEditorPanel)).width,
        greaterThan(500),
      );
    }
  });

  testWidgets('切换设备详情、端口和代码后收起面板，下载保持禁用', (tester) async {
    await open(tester);
    await tester.tap(find.text('连接设备'));
    await tester.pumpAndSettle();
    expect(find.text('USB 串口'), findsOneWidget);
    expect(find.text('蓝牙'), findsOneWidget);
    expect(
      tester
          .widget<ButtonStyleButton>(
            find.ancestor(
              of: find.text('下载并运行'),
              matching: find.byWidgetPredicate((w) => w is FilledButton),
            ),
          )
          .enabled,
      isFalse,
    );
    await tester.tap(find.text('端口数据'));
    await tester.pumpAndSettle();
    expect(find.text('连接设备后可查看端口数据'), findsOneWidget);
    await tester.tap(find.text('Python 代码'));
    await tester.pumpAndSettle();
    expect(find.text('只读示例'), findsOneWidget);
    await tester.tap(find.byTooltip('收起右侧面板'));
    await tester.pumpAndSettle();
    expect(find.byType(DevicePanel), findsNothing);
    await tester.tap(find.byTooltip('Python 代码'));
    await tester.pumpAndSettle();
    expect(find.byType(DevicePanel), findsOneWidget);
  });

  testWidgets('拖动面板，折叠日志并恢复默认布局', (tester) async {
    await open(tester);
    final panel = find.byType(DevicePanel);
    final log = find.byType(LogPanel);
    await tester.dragFrom(
      tester.getRect(panel).centerLeft + const Offset(2, 0),
      const Offset(-80, 0),
    );
    await tester.pumpAndSettle();
    expect(tester.getSize(panel).width, greaterThan(340));
    await tester.dragFrom(
      tester.getTopLeft(log) + const Offset(120, 2),
      const Offset(0, -60),
    );
    await tester.pumpAndSettle();
    expect(tester.getSize(log).height, greaterThan(156));
    await tester.tap(find.byTooltip('收起日志'));
    await tester.pumpAndSettle();
    expect(tester.getSize(log).height, 40);
    await tester.tap(find.text('编译输出'));
    await tester.pumpAndSettle();
    expect(find.text('暂无编译输出'), findsOneWidget);
    await tester.tap(find.byTooltip('恢复默认布局'));
    await tester.pumpAndSettle();
    expect(tester.getSize(panel).width, 340);
    expect(tester.getSize(log).height, 156);
  });

  testWidgets('项目重命名、清空日志和示例分类切换', (tester) async {
    await open(tester);
    await tester.tap(find.text('智能避障小车'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '小车演示');
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(find.text('小车演示'), findsOneWidget);
    expect(find.textContaining('项目已重命名'), findsOneWidget);
    await tester.tap(find.byTooltip('清空运行日志'));
    await tester.pumpAndSettle();
    expect(find.text('暂无运行日志'), findsOneWidget);
    await tester.tap(find.text('事件'));
    await tester.pumpAndSettle();
    expect(find.text('当按键按下'), findsOneWidget);
  });
}
