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
// │ OMBRES                                                          │
// └─────────────────────────────────────────────────────────────────┘
const Color kShadowLight = Color(0x1A000000); // Ombre douce carte
const Color kShadowMedium = Color(0x26000000);
const Color kShadowDark = Color(0x33000000);
