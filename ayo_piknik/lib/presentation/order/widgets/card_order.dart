// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ayo_piknik/presentation/components/spaces.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:ayo_piknik/presentation/extensions/build_context_ext.dart';
import 'package:ayo_piknik/presentation/extensions/string_ext.dart';
import 'package:ayo_piknik/presentation/order/models/order_model.dart';
import 'package:ayo_piknik/presentation/order/pages/transaction_success_page.dart';
import 'package:flutter/material.dart';

import '../pages/detail_order_page.dart';

class CardOrder extends StatelessWidget {
  final OrderModel order;
  const CardOrder({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        order.status == 'Selesai'
            ? context.push(TransactionSuccessPage(order: order))
            : context.push(DetailOrderPage(order: order));
      },
      child: Container(
          width: context.deviceWidth,
          padding: const EdgeInsets.all(16.0),
          decoration: const BoxDecoration(
            color: AppColors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    order.ticket,
                    style: const TextStyle(
                      fontSize: 10.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.grey,
                    ),
                  ),
                  Text(
                    order.date,
                    style: const TextStyle(
                      fontSize: 10.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
              const SpaceHeight(12),
              Text(
                order.destination,
                style: const TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack2,
                ),
              ),
              const SpaceHeight(12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    order.price.currencyFormatRpV2,
                    style: const TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textBlack2,
                    ),
                  ),
                  Text(
                    order.status,
                    style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                      color: order.status == 'Selesai'
                          ? AppColors.orange
                          : AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          )),
    );
  }
}
