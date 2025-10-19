import 'compte.dart';
import 'operation.dart';

// CompteEpargne : refuse si solde insuffisant, ajoute intérêts
class CompteEpargne extends Compte {
  final double tauxInteret; // ex: 0.03 pour 3%

  CompteEpargne(String numero, String proprietaire, this.tauxInteret, [double soldeInitial = 0.0]) : super(numero, proprietaire, soldeInitial);

  @override
  void retirer(double montant) {
    if (montant <= 0) {
      throw ArgumentError('Le montant du retrait doit être positif');
    }
    if (solde >= montant) {
      subtractFromBalance(montant);
      addOperation(Operation('retrait', montant));
    } else {
      throw Exception('Retrait refusé : solde insuffisant');
    }
  }

  @override
  void calculerInteret() {
    if (solde <= 0) {
      addOperation(Operation('calcul intérêt', 0.0));
      return;
    }
    final interet = solde * tauxInteret;
    addToBalance(interet);
    addOperation(Operation('intérêt', interet));
  }

  @override
  void afficherDetails() {
    super.afficherDetails();
    print('Taux d\'intérêt: ${(tauxInteret * 100).toStringAsFixed(2)} %');
  }
}
