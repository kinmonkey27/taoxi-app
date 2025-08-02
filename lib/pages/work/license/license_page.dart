import 'package:flutter/material.dart';

class LicensePage extends StatelessWidget {
  const LicensePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('营业资质'),
      ),
      body: SingleChildScrollView(
        child: Image.asset(
          'assets/images/license.png',
          width: double.infinity,
        ),
      ),
    );
  }
}
