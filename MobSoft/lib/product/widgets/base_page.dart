import 'package:flutter/material.dart';
import 'custom_app_bar.dart';
import 'custom_drawer.dart';

class BasePage extends StatelessWidget {
  final String title;
  final Widget content;
  final FloatingActionButton? floatingActionButton;

  const BasePage({
    super.key, 
    required this.title, 
    required this.content,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C2C2C),
      appBar: CustomAppBar(
        title: title,
        showDrawerButton: true,
      ),
      drawer: const CustomDrawer(),
      floatingActionButton: floatingActionButton,
      body: content,
    );
  }
} 