import 'package:tp_gestion_compte/compte_courant.dart';
import 'package:tp_gestion_compte/compte_epargne.dart';
import 'package:tp_gestion_compte/banque.dart';

// Programme principal
void main() {
  final banque = Banque('Banque Centrale');

  // Création de comptes
  final courant = CompteCourant('CC1001', 'Alice Dupont', 500.0, 100.0);
  final epargne = CompteEpargne('CE2001', 'Bob Martin', 0.03, 1000.0);

  banque.ajouterCompte(courant);
  banque.ajouterCompte(epargne);

  // Opérations diverses
  banque.effectuerDepot('CC1001', 200.0);
  banque.effectuerRetrait('CC1001', 350.0); // passe dans le découvert possible
  banque.effectuerRetrait('CE2001', 50.0);

  // Calculer intérêts
  banque.appliquerInterets();

  // Afficher détails et historiques
  banque.afficherTousComptes();
  banque.afficherOperationsCompte('CC1001');
  banque.afficherOperationsCompte('CE2001');
}
