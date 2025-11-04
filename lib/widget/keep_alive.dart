import 'package:flutter/material.dart';

class KeepAliveWrapper extends StatelessWidget {
  final Widget child;
  const KeepAliveWrapper({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return _KeepAliveHandle(child: child);
  }
}

class _KeepAliveHandle extends StatefulWidget {
  final Widget child;
  const _KeepAliveHandle({required this.child});

  @override
  State<_KeepAliveHandle> createState() => _KeepAliveHandleState();
}

class _KeepAliveHandleState extends State<_KeepAliveHandle>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }

  @override
  bool get wantKeepAlive => true;
}
