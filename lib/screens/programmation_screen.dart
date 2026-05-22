import 'package:flutter/material.dart';
import 'package:new_app/pages/programmation_page.dart';
import 'package:new_app/widgets/shared/floating_button.dart';
import 'package:new_app/widgets/shared/nav_bar.dart';
import 'package:new_app/widgets/shared/bottom_nav_bar.dart';

class ProgrammationScreen extends StatelessWidget {
  const ProgrammationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: NavBar(),
      body: ProgrammationPage(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingButton(),
      bottomNavigationBar: BottomNavBar(),
    );
  }
}
