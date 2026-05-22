import 'package:flutter/material.dart';
import 'package:new_app/pages/home_page.dart';
import 'package:new_app/widgets/shared/floating_button.dart';
import 'package:new_app/widgets/shared/nav_bar.dart';
import 'package:new_app/widgets/shared/bottom_nav_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: NavBar(isHome: true),
      extendBodyBehindAppBar: true,
      body: HomePage(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingButton(),
      bottomNavigationBar: BottomNavBar(),
    );
  }
}
