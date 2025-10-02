import 'package:ayo_piknik/gen/assets.gen.dart';
import 'package:ayo_piknik/presentation/components/spaces.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:flutter/material.dart';


class EmptyTicketWidget extends StatelessWidget {
  const EmptyTicketWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            Assets.images.emptyTicket.path,
            width: 193.0,
            fit: BoxFit.cover,
          ),
          SpaceHeight(4),
          Text(
            "Belum ada tiket yang tersedia",
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              color: AppColors.textBlack2,
            ),
          ),
          SpaceHeight(4),
          Text(
            "Buat daftar tiket atraksi Anda sekarang untuk menarik lebih banyak pengunjung!",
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
