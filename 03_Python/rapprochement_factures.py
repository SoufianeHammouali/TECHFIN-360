import pandas as pd
from pathlib import Path

# Définition des chemins du projet
BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "01_Donnees"
OUTPUT_DIR = BASE_DIR / "03_Python"

# Chargement des données sources
factures = pd.read_csv(DATA_DIR / "factures.csv", sep=";")
commandes = pd.read_csv(DATA_DIR / "bons_commande.csv", sep=";")

print("FACTURES :")
print(factures.head())

print("\nBONS DE COMMANDE :")
print(commandes.head())

print("\nCOLONNES DES FACTURES :")
print(factures.columns.tolist())

print("\nCOLONNES DES COMMANDES :")
print(commandes.columns.tolist())

print("\nNOMBRE DE FACTURES :", len(factures))
print("NOMBRE DE COMMANDES :", len(commandes))
print("Colonnes factures :", factures.columns.tolist())
print("Colonnes commandes :", commandes.columns.tolist())
rapprochement = pd.merge(
    factures,
    commandes,
    on="bc_id",
    how="left",
    suffixes=("_facture", "_commande"),
    validate="many_to_one"
)

print("\nRAPPROCHEMENT FACTURES / COMMANDES :")
print(rapprochement.head())

print("\nNombre de lignes après rapprochement :")
print(len(rapprochement))
factures_sans_commande = rapprochement[
    rapprochement["montant_commande_ht"].isna()
]

print("\nFACTURES SANS BON DE COMMANDE :")
print(factures_sans_commande[
    ["facture_id", "bc_id", "montant_facture_ht"]
].head())

print("\nNombre de factures sans commande :")
print(len(factures_sans_commande))
montant_sans_commande = factures_sans_commande["montant_facture_ht"].sum()

print("\nMontant total des factures sans commande :")
print(round(montant_sans_commande, 2), "€ HT")

total_facture_par_bc = (
    rapprochement.groupby("bc_id", dropna=True)["montant_facture_ht"]
    .sum()
    .reset_index()
)

print("\nTOTAL FACTURÉ PAR COMMANDE :")
print(total_facture_par_bc.head())

comparaison = total_facture_par_bc.merge(
    commandes[["bc_id", "montant_commande_ht"]],
    on="bc_id",
    how="left"
)

print("\nCOMPARAISON FACTURES / COMMANDES :")
print(comparaison.head())

comparaison["ecart_ht"] = (
    comparaison["montant_facture_ht"]
    - comparaison["montant_commande_ht"]
)

print("\nÉCARTS FINANCIERS :")
print(comparaison.head(10))

commandes_depassees = comparaison[
    comparaison["ecart_ht"] > 0
]

print("\nCOMMANDES EN DÉPASSEMENT :")
print(commandes_depassees.head(10))

print("\nNOMBRE DE COMMANDES DÉPASSÉES :")
print(len(commandes_depassees))

print("\nMONTANT TOTAL DES DÉPASSEMENTS :")
print(commandes_depassees["ecart_ht"].sum(), "€ HT")

taux_depassement = (
    len(commandes_depassees) / len(commandes)
) * 100

print("\nTAUX DE DÉPASSEMENT :")
print(round(taux_depassement, 2), "%")

depassements_fournisseurs = commandes_depassees.merge(
    commandes[["bc_id", "fournisseur_id"]],
    on="bc_id",
    how="left"
)

print("\nDÉPASSEMENTS PAR FOURNISSEUR :")
print(depassements_fournisseurs.head(10))

classement_fournisseurs = (
    depassements_fournisseurs
    .groupby("fournisseur_id")
    .agg(
        nombre_commandes_depassees=("bc_id", "nunique"),
        montant_total_depassement=("ecart_ht", "sum")
    )
    .reset_index()
    .sort_values("montant_total_depassement", ascending=False)
)

print("\nTOP 5 FOURNISSEURS PAR DÉPASSEMENT :")
print(classement_fournisseurs.head(5))

total_fournisseurs = classement_fournisseurs[
    "montant_total_depassement"
].sum()

print("\nCONTRÔLE DE COHÉRENCE :")
print("Total dépassements :", 20317, "€ HT")
print("Total par fournisseur :", total_fournisseurs, "€ HT")
print("Différence :", 20317 - total_fournisseurs, "€ HT")

classement_fournisseurs.to_csv(
    OUTPUT_DIR / "kpi_depassements_fournisseurs.csv",
    sep=";",
    index=False
)

print("\nEXPORT CSV TERMINÉ !")

factures_sans_bc = rapprochement[
    rapprochement["montant_commande_ht"].isna()
]

factures_sans_bc.to_csv(
    OUTPUT_DIR / "kpi_factures_sans_bc.csv",
    sep=";",
    index=False
)

print("\nEXPORT FACTURES SANS BC TERMINÉ !")
print("Nombre de factures :", len(factures_sans_bc))

comparaison.to_csv(
    OUTPUT_DIR / "kpi_ecarts_factures_commandes.csv",
    sep=";",
    index=False
)

print("\nEXPORT ÉCARTS FINANCIERS TERMINÉ !")
print("Nombre de lignes :", len(comparaison))
commandes_introuvables = comparaison[
    comparaison["montant_commande_ht"].isna()
]

print("\nCOMMANDES INTROUVABLES :")
print(commandes_introuvables)

print("\nNOMBRE DE RÉFÉRENCES INTROUVABLES :")
print(len(commandes_introuvables))

