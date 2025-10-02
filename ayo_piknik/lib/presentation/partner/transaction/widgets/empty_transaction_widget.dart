import 'package:ayo_piknik/gen/assets.gen.dart';
import 'package:ayo_piknik/presentation/components/spaces.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:flutter/material.dart';


class EmptyTransactionWidget extends StatelessWidget {
  const EmptyTransactionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            Assets.images.emptyTransaction.path,
            width: 193.0,
            fit: BoxFit.cover,
          ),
          SpaceHeight(4),
          Text(
            "Transaksi Masih Kosong",
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              color: AppColors.textBlack2,
            ),
          ),
          SpaceHeight(4),
          Text(
            "Tingkatkan peluang Anda dengan promosi atau diskon spesial",
            style: TextStyle(
              fontSize: 14.0,
              color: AppColors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
