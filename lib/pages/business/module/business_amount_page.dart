import 'package:boss_im/components/divider.dart';
import 'package:boss_im/components/keyboard.dart';
import 'package:boss_im/routes/app_pages.dart';
import '../business_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BusinessAmountPage extends StatefulWidget {
  @override
  _BusinessAmountPageState createState() => _BusinessAmountPageState();
}

class _BusinessAmountPageState extends State<BusinessAmountPage> {
  final logic = Get.find<BusinessLogic>();

  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode(); // ← 新增
  OverlayEntry? _keyboardEntry;

  // 校验输入是否合法（中间状态也允许，如 "1."）
  bool _isValid(String value) {
    if (value.isEmpty) return true;
    if (value.startsWith('.') || value == '.' || value.startsWith('00'))
      return false;
    return RegExp(r'^\d+(\.\d{0,2})?$|^0$').hasMatch(value);
  }

  // 提交时校验完整金额
  bool _isComplete(String value) {
    return RegExp(r'^(0|[1-9]\d*)(\.\d{1,2})?$|^[1-9]\d*$').hasMatch(value);
  }

  // 打开键盘
  void _openKeyboard() {
    if (_keyboardEntry != null) return;
    _keyboardEntry = CustomNumberKeyboard.show(
      context: context,
      onKeyPress: (value) {
        String newValue = _controller.text + value;
        if (_isValid(newValue)) {
          setState(() {
            _controller.text = newValue;
            _keepCursorAtEnd();
          });
        }
      },
      onDelete: () {
        if (_controller.text.isNotEmpty) {
          setState(() {
            _controller.text =
                _controller.text.substring(0, _controller.text.length - 1);
            _keepCursorAtEnd();
          });
        }
      },
      onConfirm: () {
        final text = _controller.text;
        logic.payAmount.value = double.parse(_controller.text);
        if (text.isNotEmpty && _isComplete(text)) {
          print("提交金额: ${logic.payAmount.value}");
          _closeKeyboard();
          Get.toNamed(AppRoutes.businessPayPage);
          logic.getBalance();
          logic.getDiscount();
        }
      },
    );
  }

  // 关闭键盘
  void _closeKeyboard() {
    if (_keyboardEntry != null) {
      _keyboardEntry!.remove();
      _keyboardEntry = null;
    }
  }

  // 光标保持在末尾
  void _keepCursorAtEnd() {
    final len = _controller.text.length;
    _controller.selection = TextSelection.collapsed(offset: len);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus(); // 请求焦点
      _openKeyboard();
    });
  }

  @override
  void dispose() {
    _closeKeyboard();
    _focusNode.dispose(); // 记得释放
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_keyboardEntry != null) {
          _closeKeyboard();
          Get.back();
        }
        return true; // 键盘已关，允许返回
      },
      child: GestureDetector(
        onTap: _closeKeyboard, // 点空白关闭键盘
        child: Scaffold(
          appBar: AppBar(
            title: Text("付款"),
          ),
          body: Column(
            children: [
              SizedBox(height: 26),
              Text('转账给 尊藤艺术电影酒店(滨江长河店）'),
              SizedBox(height: 26),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(15),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(title: Text('转账金额')),
                      TextField(
                        controller: _controller,
                        focusNode: _focusNode, // ✅ 绑定焦点
                        readOnly: true,
                        showCursor: true,
                        style: TextStyle(
                            fontSize: 32,
                            color: Colors.black,
                            fontWeight: FontWeight.w500),

                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.currency_yen,
                            color: Colors.black,
                          ),
                          border:
                              OutlineInputBorder(borderSide: BorderSide.none),
                        ),
                        onTap: _openKeyboard,
                      ),
                      DividerLine(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
