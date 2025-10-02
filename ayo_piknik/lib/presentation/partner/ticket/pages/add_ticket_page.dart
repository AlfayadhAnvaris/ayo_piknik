import 'package:ayo_piknik/gen/assets.gen.dart';
import 'package:ayo_piknik/presentation/components/custom_text_field.dart';
import 'package:ayo_piknik/presentation/components/image_picker_widget.dart';
import 'package:ayo_piknik/presentation/components/spaces.dart';
import 'package:ayo_piknik/presentation/constants/colors.dart';
import 'package:flutter/material.dart';

class AddTicketPage extends StatefulWidget {
  const AddTicketPage({super.key});

  @override
  State<AddTicketPage> createState() => _AddTicketPageState();
}

class _AddTicketPageState extends State<AddTicketPage> {
  TextEditingController? nameTicketController;
  TextEditingController? descriptionController;
  TextEditingController? priceController;
  TextEditingController? skuController;
  @override
  void initState() {
    nameTicketController =
        TextEditingController(text: 'Tiket Jatim Park 1 + Museum Tubuh');
    descriptionController = TextEditingController(text: 'Masukkan Deskripsi');
    priceController = TextEditingController(text: 'Masukkan Harga');
    skuController = TextEditingController(text: 'SKU TKT-WKND-001');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
            "Tambah Tiket",
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
          centerTitle: true,
          actions: [],
        ),
        body: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            CustomTextField(
              prefixIcon: Image.asset(
                Assets.icons.ticket.path,
                width: 10.0,
                height: 10.0,
              ),
              borderColor: AppColors.grey,
              showLabel: true,
              controller: nameTicketController!,
              label: 'Nama Tiket',
            ),
            SpaceHeight(
              16,
            ),
            ImagePickerWidget(
              label: 'Gambar',
              onChanged: (file) {},
            ),
            SpaceHeight(
              16,
            ),
            CustomTextField(
              prefixIcon: Image.asset(
                Assets.icons.clipboardText.path,
                width: 10.0,
                height: 10.0,
              ),
              borderColor: AppColors.grey,
              showLabel: true,
              controller: TextEditingController(text: 'Kategori'),
              suffixIcon:
                  Icon(Icons.keyboard_arrow_down, color: AppColors.grey),
              label: 'Kategori',
            ),
            SpaceHeight(
              16,
            ),
            CustomTextField(
              prefixIcon: Image.asset(
                Assets.icons.clipboardText.path,
                width: 10.0,
                height: 10.0,
              ),
              borderColor: AppColors.grey,
              showLabel: true,
              controller: descriptionController!,
              label: 'Deskripsi',
              maxLines: 4,
            ),
            SpaceHeight(
              16,
            ),
            CustomTextField(
              prefixIcon: Image.asset(
                Assets.icons.moneys.path,
                width: 10.0,
                height: 10.0,
              ),
              borderColor: AppColors.grey,
              showLabel: true,
              controller: priceController!,
              label: 'Harga',
            ),
            SpaceHeight(
              16,
            ),
            CustomTextField(
              prefixIcon: Image.asset(
                Assets.icons.moneys.path,
                width: 10.0,
                height: 10.0,
              ),
              borderColor: AppColors.grey,
              showLabel: true,
              controller: TextEditingController(text: 'Tanggal Berlaku'),
              label: 'Tanggal Berlaku',
            ),
            SpaceHeight(
              16,
            ),
            CustomTextField(
              prefixIcon: Image.asset(
                Assets.icons.task.path,
                width: 10.0,
                height: 10.0,
              ),
              borderColor: AppColors.grey,
              showLabel: true,
              controller: skuController!,
              label: 'SKU',
            ),
            SpaceHeight(
              16,
            ),
          ],
        ));
  }
}
