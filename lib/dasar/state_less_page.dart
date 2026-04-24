import 'package:flutter/material.dart';

class StateLessPage extends StatelessWidget {
  const StateLessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar (
      title : Text ('halaman state less'),
        backgroundColor: Colors.black12,
      ),
      body: Center(child: Text('bersiaplahh')),
    );
  }
}
