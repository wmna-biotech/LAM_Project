# Pipeline d'Analyse de Leucémie Aiguë Myéloïde (LAM)
### Prédiction de la réponse à la chimiothérapie par transcriptomique et machine learning

**Auteure :** Willia-Maeva NTSAME ANDA  
**Formation :** MSc Biotechnologies & Intelligence Artificielle — SupBiotech Paris  
**Année :** 2025-2026

---

## Contexte biologique

La leucémie aiguë myéloïde (LAM) est un cancer hématologique 
caractérisé par la prolifération incontrôlée de blastes myéloïdes 
immatures dans la moelle osseuse. Avec une survie médiane de 
moins d'un an sans traitement adapté, la LAM représente un défi 
majeur en oncologie.

Ce projet développe un pipeline analytique complet pour **prédire 
la réponse à la chimiothérapie** à partir de données transcriptomiques 
et cliniques, en s'appuyant sur des données réelles issues de GEO 
(GSE37642, n=553 patients).

---

## Pipeline analytique
Données brutes (GEO GSE37642)
↓
Couche 1 — Exploration & Chargement
↓
Couche 2 — Normalisation & Analyse différentielle
↓
Couche 3 — Data Mining (UMAP, HDBSCAN)
↓
Couche 4 — Machine Learning (XGBoost, SHAP)
↓
Couche 5 — Analyse de Survie (Kaplan-Meier, Cox)
↓
Résultats & Interprétation biologique

---

## Structure du projet

LAM_project/
├── README.md
├── requirements.txt
├── notebooks/
│   ├── 01_chargement_exploration.ipynb
│   ├── 01b_telechargement_TCGA.ipynb
│   ├── 02_transcriptomique_deseq2.ipynb
│   ├── 03_data_mining.ipynb
│   ├── 04_machine_learning.ipynb
│   └── 05_survie_statistiques.ipynb
├── data/
│   └── processed/
└── figures/
├── 01_exploration/
├── 02_transcriptomique/
├── 03_data_mining/
├── 04_machine_learning/
├── 05_survie/
└── 06_vraies_donnees/

---

## Résultats clés

### Données simulées (validation méthodologique)
| Analyse | Résultat |
|---|---|
| Gènes différentiellement exprimés | 11 (padj < 0.05) |
| Score silhouette HDBSCAN | 0.734 |
| ARI clustering vs CR_status | 0.946 |
| AUC XGBoost (validation croisée) | 0.998 |
| Feature la plus importante (SHAP) | CEBPA (1.478) |
| Survie médiane répondeurs | 14.1 mois |
| Survie médiane non-répondeurs | 5.2 mois |
| HR rémission (Cox) | 0.413 *** |

### Vraies données GEO-LAML (GSE37642, n=553)
| Analyse | Résultat |
|---|---|
| Survie médiane globale | 11.2 mois |
| Survie RUNX1 fusion+ | 38.8 mois |
| Survie RUNX1 fusion- | 11.3 mois |
| Log-rank RUNX1 | p = 0.020 * |

---

## Découverte biologique clé

> Les SHAP values révèlent que la **perte d'expression des gènes 
> de différenciation** (CEBPA, GATA2, IRF8) est le signal le plus 
> prédictif de résistance à la chimiothérapie — plus encore que 
> l'activation des oncogènes (FLT3, HOXA9). Ce résultat suggère 
> que cibler la restauration de la différenciation myéloïde pourrait 
> être une stratégie thérapeutique prometteuse.

---

## Technologies utilisées

| Catégorie | Outils |
|---|---|
| Langage | Python 3.11 |
| Données | GEOparse, requests (API GDC) |
| Analyse | pandas, numpy, scipy |
| Transcriptomique | statsmodels (FDR), pydeseq2 |
| Data Mining | UMAP, HDBSCAN, scikit-learn |
| Machine Learning | XGBoost, Random Forest, SHAP |
| Survie | lifelines (Kaplan-Meier, Cox, Fine-Gray) |
| Visualisation | matplotlib, seaborn |

---

## Installation et reproductibilité

```bash
# Cloner le dépôt
git clone https://github.com/wmna-biotech/LAM_project.git
cd LAM_project

# Créer l'environnement
conda create -n projet_LAM python=3.11
conda activate projet_LAM

# Installer les dépendances
pip install -r requirements.txt

# Lancer les notebooks dans l'ordre
jupyter notebook
```

---

## Sources des données

- **GEO GSE37642** : Prognostic gene signature for AML  
  Affymetrix HG-U133, 984 samples, données publiques  
  https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE37642

- **TCGA-LAML** : The Cancer Genome Atlas — Acute Myeloid Leukemia  
  API GDC, 200 patients, données publiques  
  https://portal.gdc.cancer.gov/projects/TCGA-LAML

---

## Références biologiques clés

- Döhner et al. (2017). Diagnosis and management of AML. *Blood*.
- Papaemmanuil et al. (2016). Genomic Classification of AML. *NEJM*.
- Bullinger et al. (2004). Gene-expression profiling identifies survival-subgroups. *NEJM*.