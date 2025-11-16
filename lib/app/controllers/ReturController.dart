import 'package:aplikasiinventorytokopulaubaru/app/services/BarangService.dart';
import 'package:aplikasiinventorytokopulaubaru/app/services/ReturService.dart';
import 'package:aplikasiinventorytokopulaubaru/app/services/SupplierService.dart';
import 'package:aplikasiinventorytokopulaubaru/app/services/TipeService.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReturController extends GetxController {
  final BarangService _barangService = BarangService();
  final SupplierService _supplierService = SupplierService();
  final TipeService _tipeService = TipeService();
  final ReturService _returService = ReturService();
  var barangList = <dynamic>[].obs;
  var supplierList = <dynamic>[].obs;
  var tipeList = <dynamic>[].obs;

  var returList = <dynamic>[].obs;
  var filteredList = <dynamic>[].obs;
  var isLoading = false.obs;


  @override
  void onInit() {
    super.onInit();
    fetchRetur();
  }

  Future<void> fetchRetur() async {
    try {
      isLoading.value = true;
      final suppliers = await _supplierService.getAllSupplier();
      supplierList.assignAll(suppliers);

      final barangs = await _barangService.getAllBarangWithPrice();
      barangList.assignAll(barangs);
      filteredList.assignAll(barangs);

      final tipes = await _tipeService.getAlltipe();
      tipeList.assignAll(tipes);

      final returs = await _returService.getAllRetur();
      returList.assignAll(returs);

    } finally {
      isLoading.value = false;
    }
  }

  void searchBarang(String query) {
    if (query.isEmpty) {
      filteredList.assignAll(barangList);
    } else {
      filteredList.assignAll(
        barangList.where((u) {
          final data = "${u['namatext']}${u['namakategori']}${u['deskripsi']}".toLowerCase();
          return data.contains(query.toLowerCase());
        }).toList(),
      );
    }
  }


  var selectedid_supplier = Rxn<int>();
  var selectedid_barang = Rxn<int>();
  var selectedid_tipe = Rxn<int>();

  final hargaController = TextEditingController();
  final jumlahController = TextEditingController();

  Future<void> tambahRetur() async {
    isLoading.value = true;
    final body = {
      "id_supplier":selectedid_supplier.value,
      "id_barang":selectedid_barang.value,
      "id_tipe":selectedid_tipe.value,
      "hargarefund":hargaController.text,
      "jumlah":jumlahController.text,
    };

    print(body);

    try {
      final result = await _returService.tambahRetur(body);

      if (result != null && result is Map<String, dynamic>) {
        await fetchRetur();
        hargaController.text = "";
        jumlahController.text = "";
        final message = result['message'] ?? "Retur berhasil ditambahkan";
        Get.back();
        Get.snackbar(
          "Notifikasi",
          message,
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          "Error",
          "Gagal menambahkan Retur",
          snackPosition: SnackPosition.BOTTOM,
        );
      }

    } finally {
      isLoading.value = false;
    }
  }


  void setFormData(Map<String, dynamic> data) {
    selectedid_barang.value = data['id_barang'] ?? "";
  }


}