import 'package:ayo_piknik/presentation/components/spaces.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:ayo_piknik/presentation/extensions/build_context_ext.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.primary,
        leading: const SizedBox.shrink(),
        title: const Text(
          "Profil Pengguna",
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
        actions: const [],
      ),
      body: ListView(
        children: [
          Container(
            height: 200,
            width: context.deviceWidth,
            decoration: const BoxDecoration(color: AppColors.primary),
            child: Column(
              children: [
                const SizedBox(height: 24),
                CircleAvatar(
                  radius: 36,
                  backgroundColor: AppColors.white.withOpacity(0.2),
                  child: const Icon(
                    Icons.person,
                    color: AppColors.white,
                    size: 50,
                  ),
                ),
                const SpaceHeight(24),
                const Text(
                  "Saiful fulan",
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
                const Text(
                  "fulan@flutter.com",
                  style: TextStyle(fontSize: 14.0, color: AppColors.white),
                ),
              ],
            ),
          ),
          _itemMenu(context, "Versi Aplikasi"),
          const SpaceHeight(4),
          _itemMenu(context, "Syarat dan Ketentuan Layanan"),
          const SpaceHeight(4),
          _itemMenu(context, "Kebijakan Privasi "),
          const SpaceHeight(4),
          _itemMenu(context, "Tentang Ayo Piknik"),
        ],
      ),
    );
  }

  Widget _itemMenu(BuildContext context, String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 28),
      width: context.deviceWidth,
      decoration: const BoxDecoration(color: AppColors.white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16.0, color: AppColors.grey),
          ),
          const Icon(Icons.arrow_forward_ios, color: AppColors.primary),
        ],
      ),
    );
  }
}
