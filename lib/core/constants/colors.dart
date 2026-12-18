import 'package:flutter/material.dart';

/// MEDYLA — Palette conforme à la capture de référence (vert sauge #8FBC8F / blanc).
/// Toutes les variantes utilisées dans le design sont définies ici.
/// Aucune couleur fantôme.

// ┌─────────────────────────────────────────────────────────────────┐
// │ PRIMAIRE — Vert sauge                                           │
// └─────────────────────────────────────────────────────────────────┘
const Color kSagePrimary = Color(0xFF8FBC8F); // Vert sauge principal (capture)
const Color kSagePrimaryLight = Color(0xFFE8F5E9); // Fond très clair vert sauge
const Color kSagePrimaryDark = Color(
  0xFF5F8A5F,
); // Vert sauge foncé (états pressés)
const Color kSagePrimaryContainer = Color(0xFFD4E8D4); // Conteneur secondaire

// ┌─────────────────────────────────────────────────────────────────┐
// │ FOND / SURFACE                                                  │
// └─────────────────────────────────────────────────────────────────┘
const Color kSurface = Color(0xFFFFFFFF); // Blanc (fond de l’app)
const Color kSurfaceVariant = Color(
  0xFFF5F7F5,
); // Gris très clair pour cartes secondaires
const Color kOnSurface = Color(0xFF1A1F1A); // Texte principal sur blanc
const Color kOnSurfaceVariant = Color(0xFF6B7A6B); // Texte secondaire

// ┌─────────────────────────────────────────────────────────────────┐
// │ TEXTE                                                           │
// └─────────────────────────────────────────────────────────────────┘
const Color kTextPrimary = Color(0xFF1A1F1A); // Titres
const Color kTextSecondary = Color(0xFF6B7A6B); // Sous-titres, libellés
const Color kTextOnPrimary = Color(0xFF1A1F1A); // Texte sur vert sauge

// ┌─────────────────────────────────────────────────────────────────┐
// │ STATUTS DE DOSE                                                 │
// └─────────────────────────────────────────────────────────────────┘
const Color kDosePending = Color(0xFFB9C4B9); // En attente (gris-sage clair)
const Color kDoseTaken = Color(0xFF8FBC8F); // Pris (vert sauge)
const Color kDoseMissed = Color(0xFFE57373); // Manqué (rouge doux)
const Color kDoseSkipped = Color(0xFFFFB74D); // Sauté (orange doux)
const Color kDoseSnoozed = Color(0xFF90CAF9); // Repoussé (bleu doux)
const Color kDosePartial = Color(0xFFFFD54F); // Partiel (jaune doux)

// ┌─────────────────────────────────────────────────────────────────┐
// │ PRIORITÉS                                                       │
// └─────────────────────────────────────────────────────────────────┘
const Color kPriorityNormal = Color(0xFF90CAF9);
const Color kPriorityHigh = Color(0xFFFFB74D);
const Color kPriorityCritical = Color(0xFFE57373);

// ┌─────────────────────────────────────────────────────────────────┐
// │ FONDS & ACCENTS (U3.1)                                          │
// └─────────────────────────────────────────────────────────────────┘
const Color kSurfaceCream = Color(0xFFFAFBF7); // Fond global crème
const Color kMintSurface = Color(0xFFEDF5EE); // Hero / puces
const Color kInk = Color(0xFF1E2A22); // Chiffres, titres
const Color kForest = Color(0xFF3F5F45); // Vert sauge profond
const Color kSageMuted = Color(0xFF6B7A6B); // Libellés secondaires

const Color kPeach = Color(0xFFF2A68C);
const Color kLavender = Color(0xFFB9A7E6);
const Color kSky = Color(0xFF9FC6E8);
const Color kAmber = Color(0xFFF2C879);

/// Encre lisible sur les fonds ambre (statut « en attente »).
const Color kAmberInk = Color(0xFF8A6A2F);

const Color kPeachSoft = Color(0xFFFDF0EB);
const Color kLavenderSoft = Color(0xFFF1EDFB);
const Color kSkySoft = Color(0xFFEAF3FB);
const Color kAmberSoft = Color(0xFFFFF6E5);

/// Filet très fin pour séparer les lignes d'un panneau (liste groupée).
const Color kHairline = Color(0xFFE6EAE4);

/// Alertes sémantiques (stock bas, épuisé).
const Color kDanger = Color(0xFFBF5B45);
const Color kDangerSoft = Color(0xFFFBE6E0);

/// Fond du pied de carte (zone secondaire).
const Color kFooterSurface = Color(0xFFF7F7F4);

// ┌─────────────────────────────────────────────────────────────────┐
// │ OMBRES                                                          │
// └─────────────────────────────────────────────────────────────────┘
const Color kShadowLight = Color(0x1A000000); // Ombre douce carte
const Color kShadowMedium = Color(0x26000000);
const Color kShadowDark = Color(0x33000000);
