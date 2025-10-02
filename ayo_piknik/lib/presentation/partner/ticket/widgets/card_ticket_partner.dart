// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ayo_piknik/presentation/components/spaces.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:ayo_piknik/presentation/explore/models/destination_model.dart';
import 'package:ayo_piknik/presentation/extensions/build_context_ext.dart';
import 'package:ayo_piknik/presentation/extensions/string_ext.dart';
import 'package:flutter/material.dart';


class CardTicketPartner extends StatelessWidget {
  final DestinationModel model;
  const CardTicketPartner({
    Key? key,
    required this.model,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      width: context.deviceWidth,
      decoration: const BoxDecoration(
        color: AppColors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(
                  8,
                ),
                child: Image.asset(
                  model.image,
                  width: 67.0,
                  height: 67.0,
                  fit: BoxFit.cover,
                ),
              ),
              const SpaceWidth(
                10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.name,
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textBlack2,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        text: '',
                        style: DefaultTextStyle.of(context).style,
                        children: const <TextSpan>[
                          TextSpan(
                            text: '8.8/10',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.0,
                              color: AppColors.primary,
                            ),
                          ),
                          TextSpan(
                            text: '(78)',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.0,
                              color: Color(
                                0xff687176,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SpaceHeight(
                16,
              ),
            ],
          ),
          const SpaceHeight(16),
          Row(
            children: [
              const Text(
                "SKU TKT-WKND-001",
                style: TextStyle(
                  fontSize: 12.0,
                  color: Color(0xff687176),
                ),
              ),
              const SpaceWidth(4),
              const Spacer(),
              RichText(
                text: TextSpan(
                  text: '',
                  style: DefaultTextStyle.of(context).style,
                  children: <TextSpan>[
                    TextSpan(
                      text: model.price.currencyFormatRpV2,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.0,
                        color: AppColors.orange,
                      ),
                    ),
                    TextSpan(
                      text: '/pax',
                      style: TextStyle(
                        fontSize: 12.0,
                        color: Color(
                          0xff687176,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
