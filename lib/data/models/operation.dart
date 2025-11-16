class Operation {
  final int? id;
  final double sum;
  final OperationType type;
  final DateTime date;
  final String comment;
  final int categoryId;
  final int accountId;

  Operation({
    this.id,
    required this.sum,
    required this.type,
    required this.date,
    required this.comment,
    required this.categoryId,
    required this.accountId
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'sum': sum,
    'type': type == OperationType.income ? 'income' : 'expense',
    'date': date.toIso8601String(),
    'comment': comment,
    'categoryId': categoryId,
    'accountId': accountId,
  };

  static Operation fromMap(Map<String, dynamic> map) => Operation(
    id: map['id'] as int?,
    sum: map['sum'] as double,
    type: map['type'] == 'income' ? OperationType.income : OperationType.expense,
    date: DateTime.parse(map['date'] as String),
    comment: map['comment'] ?? '',
    categoryId: map['categoryId'] as int,
    accountId: map['accountId'] as int,
  );
}

enum OperationType { income, expense }
