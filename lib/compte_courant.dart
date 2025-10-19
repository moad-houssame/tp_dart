import 'compte.dart';
import 'operation.dart';

// CompteCourant : autorise découvert
class CompteCourant extends Compte {
  final double decouvertAutorise; // valeur positive, ex: 500.0

  CompteCourant(String numero, String proprietaire, this.decouvertAutorise, [double soldeInitial = 0.0]) : super(numero, proprietaire, soldeInitial);

  @override
  void retirer(double montant) {
    if (montant <= 0) {
      throw ArgumentError('Le montant du retrait doit être positif');
    }
    if (_canRetirer(montant)) {
      subtractFromBalance(montant);
      addOperation(Operation('retrait', montant));
    } else {
      throw Exception('Retrait refusé : dépassement du découvert autorisé');
    }
  }

  bool _canRetirer(double montant) {
    return (solde - montant) >= -decouvertAutorise;
  }

  @override
  void calculerInteret() {
    // Aucun intérêt pour le compte courant
    addOperation(Operation('calcul intérêt', 0.0));
  }

  @override
  void afficherDetails() {
    super.afficherDetails();
    print('Découvert autorisé: ${decouvertAutorise.toStringAsFixed(2)}');
  }
}
