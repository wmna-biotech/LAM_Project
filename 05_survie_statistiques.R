# ═══════════════════════════════════════════════════
# PROJET LAM — Couche 5 : Analyse de Survie
# Kaplan-Meier, Cox multivarié, Fine-Gray
# ═══════════════════════════════════════════════════

# ── 1. Chargement des packages ───────────────────
library(survival)   # Kaplan-Meier, Cox
library(survminer)  # Visualisation des courbes
library(ggplot2)    # Graphiques
library(dplyr)      # Manipulation des données
library(readr)      # Lecture CSV
library(broom)      # Mise en forme des résultats

cat("✓ Packages chargés\n")

# ── 2. Chargement des données ────────────────────
# On charge les données cliniques produites en Couche 1
# read_csv() de readr est plus rapide que read.csv()
# et détecte automatiquement les types de colonnes

df <- read_csv("data/processed/clinical_LAM.csv")

cat("✓ Données chargées :\n")
cat(sprintf("  Patients  : %d\n", nrow(df)))
cat(sprintf("  Variables : %d\n", ncol(df)))
cat("\n")

# Aperçu des données
cat("5 premiers patients :\n")
print(head(df, 5))
cat("\n")

# Résumé statistique
cat("Résumé :\n")
print(summary(df[, c("age", "overall_survival",
                      "vital_status", "CR_status")]))
                      

