class ContributeModel {
  final dynamic invite;
  final dynamic pledge;
  final dynamic pay;
  final dynamic total;
  final String date;

  ContributeModel({
    required this.invite,
    required this.pledge,
    required this.pay,
    required this.total,
    required this.date,
  });

  factory ContributeModel.fromJson(Map<String, dynamic> json) {
    return ContributeModel(
      invite: json['invite'].toString(),
      pledge: json['pledge'].toString(),
      pay: json['pay'].toString(),
      total: json['total'].toString(),
      date: json['date'],
    );
  }
}
