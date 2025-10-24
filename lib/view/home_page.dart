// flutter_forex_provider_main.dart
// Updated: Awesome UI with modern Flutter design
// Fixed: currencies now show properly in the UI

import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import '../provider/data_provider.dart';

// ---------------------- Home Page UI ----------------------
// class HomePage extends StatelessWidget {
//   const HomePage({Key? key}) : super(key: key);
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('CBM Forex Exchange Rates')),
//       body: Consumer<ForexProvider>(builder: (context, prov, _) {
//         if (prov.loading) return const Center(child: CircularProgressIndicator());
//         if (prov.error != null) return Center(child: Text('Error: ${prov.error}'));
//
//
//         return RefreshIndicator(
//           onRefresh: prov.fetchAll,
//           child: LayoutBuilder(builder: (context, constraints) {
//             final isTablet = constraints.maxWidth >= 600;
//             return GridView.builder(
//               padding: const EdgeInsets.all(16),
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: isTablet ? 2 : 1,
//                 mainAxisSpacing: 12,
//                 crossAxisSpacing: 12,
//                 childAspectRatio: 3.5,
//               ),
//               itemCount: prov.latestRates.length,
//               itemBuilder: (context, index) {
//                 final rate = prov.latestRates[index];
//                 final currencyName = prov.currencies[rate.code] ?? rate.code;
//
//
//                 return Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 6, spreadRadius: 2)],
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text(rate.code, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//                           Text(currencyName, style: const TextStyle(fontSize: 14, color: Colors.black54)),
//                         ],
//                       ),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text('Buy: ${rate.buying}', style: const TextStyle(fontSize: 16)),
//                           Text('Sell: ${rate.selling}', style: const TextStyle(fontSize: 16)),
//                         ],
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             );
//           }),
//         );
//       }),
//     );
//   }
// }
///--------------------------------
class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MM Forex Exchange Rates')),
      body: Consumer<ForexProvider>(builder: (context, prov, _) {
        if (prov.loading) return const Center(child: CircularProgressIndicator());
        if (prov.error != null) return Center(child: Text('Error: ${prov.error}'));
        return RefreshIndicator(
          onRefresh: prov.fetchAll,
          child: LayoutBuilder(builder: (context, constraints) {
            final isTablet = constraints.maxWidth >= 600;
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isTablet ? 2 : 1,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3.5,
              ),
              itemCount: prov.latestRates.length,
              itemBuilder: (context, index) {
                final rate = prov.latestRates[index];
                final currencyName = prov.currencies[rate.code] ?? rate.code;


                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 6, spreadRadius: 2)],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(rate.code, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                          Text(currencyName, style: const TextStyle(fontSize: 14, color: Colors.black54)),
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Buy: ${rate.buying}', style: const TextStyle(fontSize: 16)),
                          Text('Sell: ${rate.selling}', style: const TextStyle(fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          }),
        );
      }),
    );
  }
}