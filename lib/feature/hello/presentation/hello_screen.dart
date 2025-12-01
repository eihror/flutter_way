import 'package:flutter_way/core/mixin/text_localization_mixin.dart';
import 'package:flutter/material.dart';

class HelloScreen extends StatelessWidget with TextLocalizationMixin {
  const HelloScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Text(
            textLocalization.helloWorld,
          ),
        ),
      ),
    );
  }
}
