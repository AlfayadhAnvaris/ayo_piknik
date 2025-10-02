import 'package:ayo_piknik/gen/assets.gen.dart';
import 'package:ayo_piknik/presentation/components/spaces.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:ayo_piknik/presentation/explore/models/destination_model.dart';
import 'package:ayo_piknik/presentation/explore/models/ticket_model.dart';
import 'package:ayo_piknik/presentation/extensions/build_context_ext.dart';
import 'package:ayo_piknik/presentation/partner/ticket/pages/add_ticket_page.dart';
import 'package:ayo_piknik/presentation/partner/ticket/widgets/card_ticket_partner.dart';
import 'package:ayo_piknik/presentation/partner/ticket/widgets/empty_ticket_widget.dart';
import 'package:flutter/material.dart';


class TicketPartnerPage extends StatelessWidget {
  const TicketPartnerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<DestinationModel> destinations = [
      DestinationModel(
        name: "Water Splash Day Pass",
        image: Assets.images.waterSplash.path,
        price: "150000",
        priceDiscount: "",
        location: "Bandung",
        review: "8.8/10",
        ticktes: [
          TicketModel(
            title: "Full Day Access",
            category: "Dewasa",
            price: "150000",
            priceDiscount: "200000",
          ),
          TicketModel(
            title: "Full Day Access",
            category: "Anak",
            price: "100000",
            priceDiscount: "150000",
          ),
          TicketModel(
            title: "Full Day Access",
            category: "Pelajar/Mahasiswa",
            price: "120000",
            priceDiscount: "160000",
          ),
        ],
      ),
      DestinationModel(
        name: "Adventure Park Yogyakarta",
        image: Assets.images.adventure.path,
        price: "120000", // Harga tiket dewasa tanpa diskon
        priceDiscount: "150000", // Harga asli sebelum diskon
        location:
            "Hutan Pinus Kawasan Wisata Kaliurang, Kab Sleman, DI Yogyakarta",
        review: "4.5/5", // Rating lebih umum dalam sistem berbasis bintang
        ticktes: [
          TicketModel(
            title: "Adventure Park - Full Day Pass (Dewasa)",
            category: "Dewasa",
            price: "120000", // Harga tiket dewasa
            priceDiscount: "150000", // Harga asli dewasa sebelum diskon
          ),
          TicketModel(
            title: "Adventure Park - Full Day Pass (Pelajar)",
            category: "Pelajar/Mahasiswa (dengan Kartu Pelajar)",
            price: "100000", // Harga tiket pelajar
            priceDiscount: "130000", // Harga asli pelajar sebelum diskon
          ),
          TicketModel(
            title: "Adventure Park - Full Day Pass (Anak)",
            category: "Anak-anak (di bawah 12 tahun)",
            price: "80000", // Harga tiket anak
            priceDiscount: "100000", // Harga asli anak sebelum diskon
          ),
        ],
      ),
      DestinationModel(
        name: "Jungle Explore Ticket",
        image: Assets.images.jungleExploler.path,
        price: "50000",
        priceDiscount: "70000",
        location: "Malang",
        review: "8.8/10",
        ticktes: [
          TicketModel(
            title: "Explorer Pass",
            category: "Dewasa",
            price: "50000",
            priceDiscount: "70000",
          ),
          TicketModel(
            title: "Explorer Pass",
            category: "Anak",
            price: "35000",
            priceDiscount: "50000",
          ),
          TicketModel(
            title: "Explorer Pass",
            category: "Pelajar/Mahasiswa",
            price: "40000",
            priceDiscount: "60000",
          ),
        ],
      ),
    ];
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Kelola Tiket",
          style: TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () {
              context.push(AddTicketPage());
            },
            child: Container(
              height: 24,
              width: 24,
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(4.0),
              ),
              child: const Center(
                child: Icon(
                  Icons.add,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
          SpaceWidth(16)
        ],
      ),
      body: destinations.isEmpty
          ? EmptyTicketWidget()
          : ListView.builder(
              itemCount: destinations.length,
              itemBuilder: (BuildContext context, int index) {
                return CardTicketPartner(model: destinations[index]);
              },
            ),
    );
  }
}
