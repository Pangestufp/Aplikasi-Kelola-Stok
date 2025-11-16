import 'dart:io';
import 'package:aplikasiinventorytokopulaubaru/app/services/ApiService.dart';
import 'package:aplikasiinventorytokopulaubaru/shared/endpoints/EndPoints.dart';

class ReturService {
  final ApiService _apiService = ApiService();

  Future<List<dynamic>> getAllRetur() async {
    final response = await _apiService.getRequest(EndPoints.returGetAll);
    if (response.isNotEmpty) {
      return response;
    }
    return [];
  }

  Future<Map<String, dynamic>?> tambahRetur(Map<String, dynamic> body) async {
    final response = await _apiService.postRequest(EndPoints.returCreate, body);
    if (response.isNotEmpty) {
      return response.first;
    }
    return null;
  }



}
