import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_app/theme/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:new_app/providers/bottom_navbar_provider.dart';

class FloatingButton extends StatelessWidget {
  const FloatingButton({super.key});
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: Colors.transparent,
      child: Container(
        width: 100,
        height: 100,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),

        child: InkWell(
          onTap: () {
            context.go('/');
            context.read<BottomNavbarProvider>().screenIndex = 0;
          },
          child: SvgPicture.asset('assets/images/heart.svg'),
        ),
      ),
    );
  }
}
