import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:new_app/pages/user_page.dart';
import 'package:new_app/theme/app_colors.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        centerTitle: true,
        backgroundColor: AppColors.tertiary,
        title: SvgPicture.asset('assets/images/logo_navbar.svg', width: 100),
      ),
      body: const UserPage(),
    );
  }
}
