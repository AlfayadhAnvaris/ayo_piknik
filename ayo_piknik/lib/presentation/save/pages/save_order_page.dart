import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:ayo_piknik/presentation/save/widgets/card_save_order.dart';
import 'package:flutter/material.dart';

class SaveOrderPage extends StatelessWidget {
  const SaveOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.lightBackground,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: AppColors.primary,
          leading: const SizedBox.shrink(),
          title: const Text(
            "Daftar Simpan",
            style: TextStyle(
              fontSize: 18.0,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
          actions: const [],
        ),
        body: ListView(
          children: const [
            CardSaveOrder(),
          ],
        ));
  }
}
