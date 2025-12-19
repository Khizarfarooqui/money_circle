import 'package:flutter/material.dart';
import 'package:financial_familia/utils/frequent_functions.dart';

class UnknownRoutePage extends StatelessWidget {
  const UnknownRoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: FrequentFunctions.centerText(text: 'UnknownRoute'));
  }
}
