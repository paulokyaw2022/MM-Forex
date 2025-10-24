import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../model/currency_model.dart';
import '../services/api_services.dart';
import 'package:http/http.dart' as http;

class ForexProvider extends ChangeNotifier {
  Map<String, String> currencies = {};
  List<LatestRate> latestRates = [];
  bool loading = false;
  String? error;


  final String currenciesUrl = 'https://forex.cbm.gov.mm/api/currencies';
  final String latestUrl = 'https://forex.cbm.gov.mm/api/latest';


  Future<void> fetchAll() async {
    loading = true;
    error = null;
    notifyListeners();


    try {
      final currencyRes = await http.get(Uri.parse(currenciesUrl));
      final latestRes = await http.get(Uri.parse(latestUrl));


      if (currencyRes.statusCode == 200 && latestRes.statusCode == 200) {
        final Map<String, dynamic> currencyData = json.decode(currencyRes.body)['currencies'];
        currencies = currencyData.map((k, v) => MapEntry(k, v.toString()));


        final Map<String, dynamic> latestData = Map<String, dynamic>.from(json.decode(latestRes.body)['rates']);
        latestRates = latestData.entries.map((e) {
          double value = double.tryParse('${e.value}') ?? 0.0;
          //double sellValue = double.tryParse('${e.value}') ?? 0.0;
          return LatestRate(code: e.key, buying: value, selling: 0.0);
        }).toList();
      } else {
        throw Exception('Failed to fetch data');
      }
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}