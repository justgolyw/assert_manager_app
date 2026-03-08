class SavingPlan {
  final int? id;
  final String name;
  final double targetAmount;
  final double currentAmount;
  final DateTime deadline;
  final String? description;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  SavingPlan({
    this.id,
    required this.name,
    required this.targetAmount,
    this.currentAmount = 0,
    required this.deadline,
    this.description,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  double get progress => targetAmount > 0 
      ? (currentAmount / targetAmount).clamp(0.0, 1.0) 
      : 0.0;

  double get remainingAmount => targetAmount - currentAmount;

  int get remainingDays {
    final now = DateTime.now();
    final difference = deadline.difference(now);
    return difference.inDays;
  }

  bool get isCompleted => currentAmount >= targetAmount;

  bool get isOverdue => remainingDays < 0 && !isCompleted;

  SavingPlan copyWith({
    int? id,
    String? name,
    double? targetAmount,
    double? currentAmount,
    DateTime? deadline,
    String? description,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SavingPlan(
      id: id ?? this.id,
      name: name ?? this.name,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      deadline: deadline ?? this.deadline,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'target_amount': targetAmount,
      'current_amount': currentAmount,
      'deadline': deadline.toIso8601String().split('T')[0],
      'description': description,
      'is_active': isActive ? 1 : 0,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  factory SavingPlan.fromMap(Map<String, dynamic> map) {
    return SavingPlan(
      id: map['id'] as int?,
      name: map['name'] as String,
      targetAmount: (map['target_amount'] as num).toDouble(),
      currentAmount: (map['current_amount'] as num).toDouble(),
      deadline: DateTime.parse(map['deadline'] as String),
      description: map['description'] as String?,
      isActive: (map['is_active'] as int? ?? 0) == 1,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }
}

class SavingRecord {
  final int? id;
  final int planId;
  final double amount;
  final String? notes;
  final DateTime? createdAt;

  SavingRecord({
    this.id,
    required this.planId,
    required this.amount,
    this.notes,
    this.createdAt,
  });

  SavingRecord copyWith({
    int? id,
    int? planId,
    double? amount,
    String? notes,
    DateTime? createdAt,
  }) {
    return SavingRecord(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      amount: amount ?? this.amount,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'plan_id': planId,
      'amount': amount,
      'notes': notes,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  factory SavingRecord.fromMap(Map<String, dynamic> map) {
    return SavingRecord(
      id: map['id'] as int?,
      planId: map['plan_id'] as int,
      amount: (map['amount'] as num).toDouble(),
      notes: map['notes'] as String?,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }
}
