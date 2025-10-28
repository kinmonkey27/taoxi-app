import 'package:flutter/material.dart';

class CustomNumberKeyboard {
  /// 显示键盘
  static OverlayEntry? show({
    required BuildContext context,
    required Function(String) onKeyPress, // 按下数字或 .
    required VoidCallback onDelete, // 删除
    required VoidCallback onConfirm, // 确认付款
  }) {
    final overlayEntry = OverlayEntry(
      builder: (ctx) => _KeyboardView(
        onKeyPress: onKeyPress,
        onDelete: onDelete,
        onConfirm: onConfirm,
      ),
    );

    Overlay.of(context).insert(overlayEntry);
    return overlayEntry;
  }
}

class _KeyboardView extends StatelessWidget {
  final Function(String) onKeyPress;
  final VoidCallback onDelete;
  final VoidCallback onConfirm;

  const _KeyboardView({
    required this.onKeyPress,
    required this.onDelete,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final keyWidth = (width - 40) / 4; // 4列，留边距
    final keyHeight = keyWidth / 1.8;

    return Positioned(
      bottom: 0,
      width: width,
      child: Material(
        child: Container(
          color: Colors.grey[200],
          padding: EdgeInsets.only(bottom: 30),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                // 数字区
                Expanded(
                  child: Column(
                    children: [
                      GridView.count(
                        crossAxisCount: 3,
                        childAspectRatio: 1.8,
                        padding: EdgeInsets.all(8),
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        children: List.generate(9, (i) {
                          final num = (i + 1).toString();
                          return _buildKey(num, () => onKeyPress(num));
                        }),
                      ),
                      // 0 和 .
                      Row(
                        children: [
                          Expanded(
                            child: _buildKey(
                              '0',
                              () => onKeyPress('0'),
                              height: keyHeight,
                              margin: EdgeInsets.symmetric(horizontal: 8),
                            ),
                          ),
                          _buildKey('.', () => onKeyPress('.'),
                              width: keyWidth, height: keyHeight),
                          SizedBox(width: 8),
                        ],
                      ),
                    ],
                  ),
                ),
                // 右侧按钮：删除 + 付款
                Column(
                  children: [
                    SizedBox(height: 8),
                    _buildIconButton(
                        Icons.backspace, onDelete, keyWidth, keyHeight),
                    SizedBox(height: 8),
                    _buildConfirmButton(
                        onConfirm, keyWidth, keyHeight * 3 + 16),
                  ],
                ),
                SizedBox(width: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKey(String label, VoidCallback onTap,
      {EdgeInsets? margin, double? width, double? height}) {
    return Container(
      margin: margin ?? EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: width,
          height: height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(label,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
        ),
      ),
    );
  }

  Widget _buildIconButton(
      IconData icon, VoidCallback onTap, double width, double height) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(icon, size: 24),
      ),
    );
  }

  Widget _buildConfirmButton(VoidCallback onTap, double width, double height) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Color(0xff3154f6),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          "付款",
          style: TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
