import 'dart:core';

// Classe Operation
class Operation {
  final String type; // 'dépot', 'retrait', 'intérêt'
  final double montant;
  final DateTime date;

  Operation(this.type, this.montant) : date = DateTime.now();

  @override
  String toString() {
    return '${date.toIso8601String()} - $type : ${montant.toStringAsFixed(2)}';
  }
}
