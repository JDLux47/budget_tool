class Account {
  final int? id;
  final String name;
  final double balance;
  final String currency; // валюта ('RUB', 'USD')

  Account({
    this.id,
    required this.name,
    required this.balance,
    required this.currency,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'balance': balance,
    'currency': currency
  };

  static Account fromMap(Map<String, dynamic> map) => Account(
    id: map['id'] as int?,
    name: map['name'] as String,
    balance: map['balance'] as double,
    currency: map['currency'] as String,
  );
}
