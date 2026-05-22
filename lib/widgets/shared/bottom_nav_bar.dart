import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:new_app/providers/bottom_navbar_provider.dart';
import 'package:new_app/theme/app_colors.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(color: AppColors.tertiary),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              context.go('/programmation');
              context.read<BottomNavbarProvider>().screenIndex = 1;
            },
            child: Column(
              spacing: 3,
              children: [
                Container(
                  width: 50,
                  height: 2,
                  color: context.watch<BottomNavbarProvider>().screenIndex == 1
                      ? AppColors.primary
                      : Colors.transparent,
                ),
                Icon(Icons.music_note, size: 35, color: Colors.white),
                Text(
                  'PROG',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              log('billets tapped');
              context.read<BottomNavbarProvider>().screenIndex = 2;
            },
            child: Column(
              spacing: 3,
              children: [
                Container(
                  width: 50,
                  height: 2,
                  color: context.watch<BottomNavbarProvider>().screenIndex == 2
                      ? AppColors.primary
                      : Colors.transparent,
                ),
                Icon(Icons.confirmation_num, size: 35, color: Colors.white),
                Text(
                  'BILLETS',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          SizedBox(width: 100),
          InkWell(
            onTap: () {
              log('edito tapped');
              context.read<BottomNavbarProvider>().screenIndex = 3;
            },
            child: Column(
              spacing: 3,
              children: [
                Container(
                  width: 50,
                  height: 2,
                  color: context.watch<BottomNavbarProvider>().screenIndex == 3
                      ? AppColors.primary
                      : Colors.transparent,
                ),
                Icon(Icons.edit_document, size: 35, color: Colors.white),
                Text(
                  'EDITO',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              log('menu tapped');
              context.read<BottomNavbarProvider>().screenIndex = 4;
            },
            child: Column(
              spacing: 3,
              children: [
                Container(
                  width: 50,
                  height: 2,
                  color: context.watch<BottomNavbarProvider>().screenIndex == 4
                      ? AppColors.primary
                      : Colors.transparent,
                ),
                Icon(Icons.menu, size: 35, color: Colors.white),
                Text(
                  'MENU',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
