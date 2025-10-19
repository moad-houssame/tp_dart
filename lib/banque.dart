import 'compte.dart';

// Classe Banque
class Banque {
  final String nom;
  final List<Compte> comptes = [];

  Banque(this.nom);

  void ajouterCompte(Compte compte) {
    comptes.add(compte);
    print('Compte ${compte.numero} ajouté à la banque $nom');
  }

  Compte? rechercherCompte(String numero) {
    try {
      return comptes.firstWhere((c) => c.numero == numero);
    } catch (e) {
      return null;
    }
  }

  void effectuerDepot(String numero, double montant) {
    final compte = rechercherCompte(numero);
    if (compte == null) {
      print('Compte introuvable: $numero');
      return;
    }
    compte.deposer(montant);
    print('Dépôt de ${montant.toStringAsFixed(2)} effectué sur le compte $numero');
  }

  void effectuerRetrait(String numero, double montant) {
    final compte = rechercherCompte(numero);
    if (compte == null) {
      print('Compte introuvable: $numero');
      return;
    }
    try {
      compte.retirer(montant);
      print('Retrait de ${montant.toStringAsFixed(2)} effectué sur le compte $numero');
    } catch (e) {
      print('Erreur lors du retrait sur $numero : $e');
    }
  }

  void appliquerInterets() {
    for (var compte in comptes) {
      compte.calculerInteret();
    }
    print('Calcul des intérêts appliqué à tous les comptes');
  }

  void afficherOperationsCompte(String numero) {
    final compte = rechercherCompte(numero);
    if (compte == null) {
      print('Compte introuvable: $numero');
      return;
    }
    compte.afficherHistorique();
  }

  void afficherTousComptes() {
    print('=== Banquet: $nom - Liste des comptes ===');
    for (var c in comptes) {
      c.afficherDetails();
      print('');
    }
  }
}
