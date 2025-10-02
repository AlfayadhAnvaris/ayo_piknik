// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ayo_piknik/presentation/components/spaces.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:ayo_piknik/presentation/explore/models/ticket_model.dart';
import 'package:ayo_piknik/presentation/extensions/build_context_ext.dart';
import 'package:ayo_piknik/presentation/extensions/string_ext.dart';
import 'package:ayo_piknik/presentation/partner/transaction/pages/ticket_status_page.dart';
import 'package:flutter/material.dart';

class CardTransactionPartner extends StatelessWidget {
  final TicketModel ticket;
  const CardTransactionPartner({
    Key? key,
    required this.ticket,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(TicketStatusPage(
          isSuccess: ticket.isSuccess ?? false,
        ));
      },
      child: Container(
        width: context.deviceWidth,
        padding: const EdgeInsets.all(20.0),
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border(
            bottom: BorderSide(
              color: Color(
                0xffE9F0F7,
              ),
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ticket.title,
                    style: TextStyle(
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textBlack2,
                    ),
                  ),
                  SpaceHeight(4),
                  Text(
                    'CWB-20241201-0001',
                    style: TextStyle(
                      fontSize: 12.0,
                      color: AppColors.textBlack2,
                    ),
                  ),
                ],
              ),
            ),
            SpaceWidth(16),
            Text(
              ticket.price.currencyFormatRpV2,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.orange,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
