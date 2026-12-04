import 'package:flutter/material.dart';
import 'package:flutter_example/assets/maestra_colors.dart';
import 'package:flutter_example/view/push_info_page/widgets/info_block.dart';

class PushInfoPage extends StatelessWidget {

  const PushInfoPage({super.key, required this.link, required this.payload});
  final String link;
  final dynamic payload;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MaestraColors.backgroundColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InfoBlock(link: link, payload: payload),
          ],
        ),
      ),
    );
  }
}