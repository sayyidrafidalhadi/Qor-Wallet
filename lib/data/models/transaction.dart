class Transaction {
  final String id;
  final double amount;
  final String type; // expense | income
  final String categoryId;
  final String? note;
  final DateTime date;
  final String paymentMethod;

  const Transaction({
    required this.id,
    required this.amount,
    required this.type,
    required this.categoryId,
    this.note,
    required this.date,
    this.paymentMethod = 'cash',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'amount': amount,
        'type': type,
        'categoryId': categoryId,
        'note': note,
        'date': date.toIso8601String(),
        'paymentMethod': paymentMethod,
      };

  factory Transaction.fromJson(Map<String, dynamic> j) => Transaction(
        id: j['id'] as String,
        amount: (j['amount'] as num).toDouble(),
        type: j['type'] as String,
        categoryId: j['categoryId'] as String,
        note: j['note'] as String?,
        date: DateTime.parse(j['date'] as String),
        paymentMethod: j['paymentMethod'] as String? ?? 'cash',
      );
}
