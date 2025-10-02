// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ayo_piknik/gen/assets.gen.dart';
import 'package:ayo_piknik/presentation/components/buttons.dart';
import 'package:ayo_piknik/presentation/components/spaces.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:ayo_piknik/presentation/extensions/build_context_ext.dart';
import 'package:ayo_piknik/presentation/extensions/string_ext.dart';
import 'package:ayo_piknik/presentation/order/models/order_model.dart';
import 'package:ayo_piknik/presentation/order/pages/detail_order_page.dart';
import 'package:flutter/material.dart';


class TransactionSuccessPage extends StatelessWidget {
  final OrderModel order;
  const TransactionSuccessPage({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.primary,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.white,
          ),
        ),
        title: const Text(
          "Transaksi Selesai",
          style: TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
        actions: const [],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
        height: 96,
        width: context.deviceWidth,
        decoration: const BoxDecoration(
          color: AppColors.white,
        ),
        child: Button.filled(
          height: 48,
          onPressed: () {
            context.push(DetailOrderPage(order: order));
          },
          fontSize: 14.0,
          label: 'Lihat Tiket',
        ),
      ),
      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 34,
            ),
            width: context.deviceWidth,
            decoration: const BoxDecoration(
              color: AppColors.white,
            ),
            child: Column(
              children: [
                Container(
                  height: 104,
                  width: 104,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xff9CA3AF).withOpacity(
                        0.3,
                      ),
                      width: 6,
                    ),
                  ),
                  child: Center(
                    child: Image.asset(
                      Assets.icons.check.path,
                      width: 54.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SpaceHeight(18),
                const Text(
                  "Adventure Fun Pass",
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textBlack2,
                  ),
                ),
                const Text(
                  "24 Des 2024 • 11:02",
                  style: TextStyle(
                    fontSize: 14.0,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SpaceHeight(12),
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 24,
              horizontal: 16,
            ),
            width: context.deviceWidth,
            decoration: const BoxDecoration(
              color: AppColors.white,
            ),
            child: const Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Metode Pembayaran",
                      style: TextStyle(
                        fontSize: 12.0,
                        color: AppColors.textBlack2,
                      ),
                    ),
                    Text(
                      "BCA Virtual Account",
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textBlack2,
                      ),
                    ),
                  ],
                ),
                SpaceHeight(8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "No. Pesanan",
                      style: TextStyle(
                        fontSize: 12.0,
                        color: AppColors.textBlack2,
                      ),
                    ),
                    Text(
                      "CWB - 123456789012",
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textBlack2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SpaceHeight(12),
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 24,
              horizontal: 16,
            ),
            width: context.deviceWidth,
            decoration: const BoxDecoration(
              color: AppColors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Pesanan",
                  style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textBlack2,
                  ),
                ),
                const SpaceHeight(22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "High Season - Adventure Fun Pass",
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textBlack2,
                          ),
                        ),
                        Text(
                          order.price.currencyFormatRpV2,
                          style: const TextStyle(
                            fontSize: 12.0,
                            color: AppColors.textBlack2,
                          ),
                        ),
                      ],
                    ),
                    const Text(
                      "3x",
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textBlack2,
                      ),
                    ),
                  ],
                ),
                const SpaceHeight(20),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total",
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textBlack2,
                      ),
                    ),
                    Text(
                      'Rp 360.000',
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textBlack2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
