class Currency {
  final String code;
  final String name;


  Currency({required this.code, required this.name});
}


class LatestRate {
  final String code;
  final double buying;
  final double selling;


  LatestRate({required this.code, this.buying = 0.0, this.selling = 0.0});
}