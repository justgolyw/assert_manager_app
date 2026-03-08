class Account {
  final int? id;
  final String name;
  final String type;
  final double balance;
  final String? color;
  final String? icon;
  final String? notes;
  final int sortOrder;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Account({
    this.id,
    required this.name,
    required this.type,
    this.balance = 0,
    this.color,
    this.icon,
    this.notes,
    this.sortOrder = 0,
    this.createdAt,
    this.updatedAt,
  });

  Account copyWith({
    int? id,
    String? name,
    String? type,
    double? balance,
    String? color,
    String? icon,
    String? notes,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Account(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      balance: balance ?? this.balance,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      notes: notes ?? this.notes,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'balance': balance,
      'color': color,
      'icon': icon,
      'notes': notes,
      'sort_order': sortOrder,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  factory Account.fromMap(Map<String, dynamic> map) {
    return Account(
      id: map['id'] as int?,
      name: map['name'] as String,
      type: map['type'] as String,
      balance: (map['balance'] as num).toDouble(),
      color: map['color'] as String?,
      icon: map['icon'] as String?,
      notes: map['notes'] as String?,
      sortOrder: map['sort_order'] as int? ?? 0,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }
}
