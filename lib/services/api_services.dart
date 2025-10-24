import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/currency_model.dart';

class ApiService {
  final http.Client client;
  ApiService({http.Client? client}) : client = client ?? http.Client();


  final String latestUrl = 'https://forex.cbm.gov.mm/api/latest';
  final String currenciesUrl = 'https://forex.cbm.gov.mm/api/currencies';


  // Future<List<Currency>> fetchCurrencies() async {
  //   final res = await client.get(Uri.parse(currenciesUrl));
  //   if (res.statusCode == 200) {
  //     final jsonData = json.decode(res.body);
  //     final List data = (jsonData is Map ? (jsonData['data'] ?? []) : jsonData) as List;
  //     return data.map((e) => Currency.fromJson(Map<String, dynamic>.from(e))).toList();
  //   } else {
  //     throw Exception('Failed to load currencies: ${res.statusCode}');
  //   }
  // }
  //
  //
  // Future<LatestRates> fetchLatest() async {
  //   final res = await client.get(Uri.parse(latestUrl));
  //   if (res.statusCode == 200) {
  //     final jsonData = json.decode(res.body);
  //     if (jsonData is Map) {
  //       final Map<String, dynamic> mapData = Map<String, dynamic>.from(jsonData);
  //       return LatestRates.fromJson(mapData);
  //     }
  //     throw Exception('Unexpected latest response shape');
  //   } else {
  //     throw Exception('Failed to load latest rates: ${res.statusCode}');
  //   }
  // }
}