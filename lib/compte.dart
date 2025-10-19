import 'operation.dart';

// Classe abstraite Compte
abstract class Compte {
  final String numero;
  final String proprietaire;
  double _solde = 0.0;
  final List<Operation> _operations = [];

  Compte(this.numero, this.proprietaire, [double soldeInitial = 0.0]) {
    _solde = soldeInitial;
    if (soldeInitial > 0) {
      _operations.add(Operation('dépôt initial', soldeInitial));
    }
  }

  double get solde => _solde;
  List<Operation> get operations => List.unmodifiable(_operations);

  void deposer(double montant) {
    if (montant <= 0) {
      throw ArgumentError('Le montant du dépôt doit être positif');
    }
    _solde += montant;
    _operations.add(Operation('dépôt', montant));
  }

  // Protected methods for subclasses to access private fields
  void subtractFromBalance(double montant) {
    _solde -= montant;
  }

  void addToBalance(double montant) {
    _solde += montant;
  }

  void addOperation(Operation op) {
    _operations.add(op);
  }

  // retirer et calculerInteret sont abstraits (polymorphisme)
  void retirer(double montant);
  void calculerInteret();

  void afficherHistorique() {
    print('--- Historique compte $numero (${proprietaire}) ---');
    if (_operations.isEmpty) {
      print('Aucune opération.');
      return;
    }
    for (var op in _operations) {
      print(op);
    }
  }

  void afficherDetails() {
    print('Compte: $numero');
    print('Propriétaire: $proprietaire');
    print('Solde: ${_solde.toStringAsFixed(2)}');
  }
}
