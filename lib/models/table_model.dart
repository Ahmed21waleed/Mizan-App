class TableModel {
  final int? id;
  final String? note;
  final String date;
  final double amount;

  TableModel({this.id, this.note, required this.date, required this.amount});

  Map<String, dynamic> toMap() {
    return {'note': note, 'date': date, 'amount': amount};
  }
}
