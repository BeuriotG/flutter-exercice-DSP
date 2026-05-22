import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:new_app/theme/app_colors.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isHome;
  const NavBar({super.key, this.isHome = false});
  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: isHome
          ? null
          : SvgPicture.asset('assets/images/logo_navbar.svg', width: 100),
      centerTitle: true,
      backgroundColor: isHome ? Colors.transparent : AppColors.tertiary,
      actions: [
        Container(
          width: 40,
          height: 40,
          margin: EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: () => context.push('/user'),
            icon: Icon(Icons.person),
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
