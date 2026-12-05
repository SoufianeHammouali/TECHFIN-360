
import pandas as pd
from pathlib import Path

# Définition des chemins du projet
BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "01_Donnees"
OUTPUT_DIR = BASE_DIR / "04_Facturation_Electronique"

# Chargement des données sources
rejets = pd.read_csv(DATA_DIR / "rejets_factures.csv", sep=";")


print("\nAPERÇU DES REJETS :")
print(rejets.head())

print("\nCOLONNES DISPONIBLES :")
print(rejets.columns.tolist())

print("\nNOMBRE DE REJETS :")
print(len(rejets))

motifs_rejet = rejets["motif_rejet"].value_counts()

print("\nRÉPARTITION DES MOTIFS DE REJET :")
print(motifs_rejet)

pourcentage_motifs = (
    rejets["motif_rejet"].value_counts(normalize=True) * 100
)

print("\nPOURCENTAGE PAR MOTIF DE REJET :")
print(pourcentage_motifs.round(2))

rejets_par_region = rejets["region"].value_counts()

print("\nRÉPARTITION DES REJETS PAR RÉGION :")
print(rejets_par_region)

statuts_rejets = rejets["statut_traitement"].value_counts()

print("\nRÉPARTITION PAR STATUT DE TRAITEMENT :")
print(statuts_rejets)
nombre_corriges = (
    rejets["statut_traitement"] == "Corrigé"
).sum()

taux_correction = (
    nombre_corriges / len(rejets)
) * 100

print("\nTAUX DE CORRECTION DES REJETS :")
print(round(taux_correction, 2), "%")

rejets_non_corriges = rejets[
    rejets["statut_traitement"] != "Corrigé"
]

print("\nNOMBRE DE REJETS NON CORRIGÉS :")
print(len(rejets_non_corriges))

print("\nTAUX DE REJETS NON CORRIGÉS :")
print(round(len(rejets_non_corriges) / len(rejets) * 100, 2), "%")

kpi_motifs = (
    rejets["motif_rejet"]
    .value_counts()
    .reset_index()
)

kpi_motifs.columns = ["motif_rejet", "nombre_rejets"]

kpi_motifs.to_csv(
    OUTPUT_DIR / "kpi_motifs_rejet.csv",
    sep=";",
    index=False
)

print("\nEXPORT MOTIFS DE REJET TERMINÉ !")
print(kpi_motifs)

kpi_regions = (
    rejets["region"]
    .value_counts()
    .reset_index()
)

kpi_regions.columns = ["region", "nombre_rejets"]

kpi_regions.to_csv(
    OUTPUT_DIR / "kpi_rejets_regions.csv",
    sep=";",
    index=False
)

print("\nEXPORT REJETS PAR RÉGION TERMINÉ !")
print(kpi_regions)

kpi_statuts = (
    rejets["statut_traitement"]
    .value_counts()
    .reset_index()
)

kpi_statuts.columns = ["statut_traitement", "nombre_rejets"]

kpi_statuts.to_csv(
    OUTPUT_DIR / "kpi_statuts_rejets.csv",
    sep=";",
    index=False
)

print("\nEXPORT STATUTS DE TRAITEMENT TERMINÉ !")
print(kpi_statuts)

print("\nCONTRÔLE FINAL DES KPI :")

print("Total rejets source :", len(rejets))
print("Total par motif :", kpi_motifs["nombre_rejets"].sum())
print("Total par région :", kpi_regions["nombre_rejets"].sum())
print("Total par statut :", kpi_statuts["nombre_rejets"].sum())