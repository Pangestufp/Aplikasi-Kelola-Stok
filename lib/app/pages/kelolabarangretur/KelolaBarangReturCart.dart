import 'package:aplikasiinventorytokopulaubaru/app/controllers/ReturController.dart';
import 'package:aplikasiinventorytokopulaubaru/shared/endpoints/EndPoints.dart';
import 'package:aplikasiinventorytokopulaubaru/shared/styles/Styles.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class KelolaBarangReturCart extends GetView<ReturController> {
  const KelolaBarangReturCart({super.key});


  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    controller.setFormData(Get.arguments);

      controller.selectedid_tipe.value = null;
    return Scaffold(
        appBar: Styles.bar("Menambahkan Retur"),
        body:
        Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                buildDetailTable(Get.arguments),
                Center(
                  child: CachedNetworkImage(
                    imageUrl: "${EndPoints.imageUrl}${Get.arguments['imagepath']}",
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const SizedBox(
                      width: 200,
                      height: 200,
                      child: Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (context, url, error) =>
                    const Icon(Icons.broken_image, size: 48, color: Colors.grey),
                  ),

                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int>(
                  decoration: Styles.dropdownDecoration("Supplier"),
                  value: controller.selectedid_supplier.value,
                  items: controller.supplierList.map((s) {
                    return DropdownMenuItem<int>(
                      value: s['id_supplier'],
                      child: Text("${s['namasupplier']} (${s['namaperusahaan']}) ", style: TextStyle(fontSize: 14)),
                    );
                  }).toList(),
                  onChanged: (val) {
                    controller.selectedid_supplier.value = val!;
                  },
                ),
                const SizedBox(height: 10),
                Obx(() => DropdownButtonFormField<int>(
                  decoration: Styles.dropdownDecoration("Tipe"),
                  value: controller.selectedid_tipe.value,
                  items: controller.tipeList.map((s) {
                    return DropdownMenuItem<int>(
                      value: s['id_tipe'],
                      child: Text(s['namatipe']),
                    );
                  }).toList(),
                  onChanged: (val) {
                    controller.selectedid_tipe.value = val!;
                  },
                )),
                const SizedBox(height: 10),

                Obx(() {
                  if (controller.selectedid_tipe.value == 1) {
                    return TextFormField(
                      controller: controller.hargaController,
                      keyboardType: TextInputType.number,
                      decoration: Styles.underlineInput("Harga Barang di Refund"),
                    );
                  }
                  return SizedBox.shrink();
                }),
                const SizedBox(height: 10),
                if (controller.selectedid_tipe.value == 1)
                  TextFormField(
                    controller: controller.hargaController,
                    keyboardType: TextInputType.number,
                    decoration: Styles.underlineInput("Harga Barang di Refund"),
                  ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: controller.jumlahController,
                  keyboardType: TextInputType.number,
                  decoration: Styles.underlineInput("Jumlah"),
                  validator: (value) =>
                  value == null || value.isEmpty ? "Jumlah wajib diisi" : null,
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar:
        Padding(padding: EdgeInsets.all(20),
          child: Obx(
                () => ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Styles.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: controller.isLoading.value
                  ? null
                  : () {
                if (_formKey.currentState?.validate() ?? false) {
                  controller.tambahRetur();
                }
              },
              child: controller.isLoading.value
                  ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text("Menyimpan..."),
                ],
              )
                  : Text("Simpan"),
            ),
          ),
        )
    );
  }
}

Widget buildDetailTable(Map<String, dynamic> user) {
  return Table(
    columnWidths: const {
      0: IntrinsicColumnWidth(),
      1: FixedColumnWidth(20),
      2: FlexColumnWidth(),
    },
    defaultVerticalAlignment: TableCellVerticalAlignment.top,
    children: [
      buildDetailRow("Deskripsi", user['deskripsi']),
      buildDetailRow("Brand", user['namabrand']),
      buildDetailRow("Subkategori", user['namasubkategori']),
      buildDetailRow("Ukuran", "${user['ukuran']} ${user['namasatuan']}"),
      buildDetailRow("Harga", "${Styles.formatMoneyRp(user['hargabeli'])}"),
      buildDetailRow("Stok", "${user['stok']}"),
      buildDetailRow("Foto", ""),
    ],
  );
}

TableRow buildDetailRow(String label, String? value) {
  return TableRow(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      const Padding(
        padding: EdgeInsets.symmetric(vertical: 8.0),
        child: Text("  :  "),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          value ?? "-",
          style: const TextStyle(fontSize: 16),
        ),
      ),
    ],
  );
}
