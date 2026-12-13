# Plan MVP — MEDYLA (ex-MedocPrise)

## Contexte

Application mobile de suivi d'observance thérapeutique (iOS/Android) — **local-first, offline-first**, React Native + Expo Dev Client, TypeScript strict. Identité visuelle : vert sauge (#8FBC8F) / blanc.

**Source de vérité** : `Cahier_des_Charges_MedocPrise.docx` (généré via `generate_spec.py`) — sections 3, 4, 5, 6, 7, 8, 9, 13, 15.

**État actuel** (déjà fait) :

- ✅ Projet Expo SDK 58 initialisé (`medyla/`)
- ✅ Dépendances core installées (WatermelonDB, Drizzle, Expo Router, Paper, Reanimated, Zustand, etc.)
- ✅ Schéma DB complet (9 tables) — `src/db/schema.ts` (Drizzle) + `src/db/models/index.ts` (WatermelonDB)
- ✅ Adapter DB SQLite + instance — `src/db/database.ts`
- ✅ `app.json` configuré (bundle `com.medyla.app`, scheme `medyla`, vert sauge, iOS 16.4)
- ✅ Assets existants : `icon.png`, `splash-icon.png`, `android-icon-foreground/background/monochrome.png` (à aligner sur design référence)
- ⚠️ **Référence design obligatoire** : `exemple_inteface.png` à la racine du projet (900×1210) — l'UI **doit** suivre ce modèle visuel + couleurs validées (vert sauge #8FBC8F / blanc)

**Objectif MVP** : Livrer les jalons M0→M5 du cahier des charges (~15-22 semaines solo), soit :

- Onboarding → Mode invité + permissions notifications
- CRUD Médicament (scan CIP) + Prescription (assistant fréquence complet)
- Moteur planification (`calculateOccurrences`) + notifications locales (relances, pré-rappel, annulation)
- Écran "Aujourd'hui" (liste chrono, boutons Pris/Sauté/Partiel, note, effet 1-5)
- Liste traitements + Détail (historique, observance %, stock) + Réglages (export/import chiffré, thème, consentement RGPD)
- Accessibilité AA, tests E2E Maestro (10 flows), icône/splash
- Build preview EAS fonctionnel

---

## Plan d'implémentation (Phases séquentielles)

### Phase 0 — Fondations manquantes (M0 restant) — **Semaine 1-2**

**Fichiers à créer/modifier** :

```
src/app/_layout.tsx                    # Root layout + providers
src/app/(tabs)/_layout.tsx             # Tab navigator (Aujourd'hui, Traitements, Calendrier, Réglages)
src/app/(tabs)/today.tsx               # Écran Aujourd'hui (stub)
src/app/(tabs)/treatments.tsx          # Liste traitements (stub)
src/app/(tabs)/calendar.tsx            # Heatmap (stub)
src/app/(tabs)/settings.tsx            # Réglages (stub)
src/theme/index.ts                     # Thème Paper vert sauge (light/dark) — **aligné sur exemple_inteface.png**
src/providers/DatabaseProvider.tsx     # Provider WatermelonDB
src/providers/NotificationProvider.tsx # Provider expo-notifications + catégories
src/constants/colors.ts                # Palette vert sauge + sémantique
src/constants/frequency.ts             # Types fréquence + config par défaut
src/utils/date.ts                      # Helpers date-fns-tz / Luxon (IANA, DST)
src/hooks/useDatabase.ts               # Hook accès DB typé
src/hooks/useProfiles.ts               # Hook profil actif (MVP: 1 profil "self")
```

**Actions** :

1. Configurer **Expo Router** (file-based routing) avec layout tabs 4 onglets
2. Créer **thème React Native Paper** : `MD3LightTheme` / `MD3DarkTheme` sur base vert sauge (#8FBC8F primary, #E8F5E9 surfaceContainerHighest, blanc surface) — **design strictement conforme à `exemple_inteface.png` à la racine du projet**
3. **DatabaseProvider** : initialise `database` (WatermelonDB), crée profil "self" par défaut si vide, expose `useDatabase()` hook
4. **NotificationProvider** : configure 4 catégories iOS/Android (`medication_reminder`, `medication_critical`, `medication_refill`, `medication_daily_check`) avec actions ("Pris", "Sauté", "Plus tard", "Noté")
5. **ESLint + Prettier + Husky** : `pnpm lint` passe (0 erreur, 0 warning), `pre-commit` hook (typecheck + lint)
6. **GitHub Actions CI** : `.github/workflows/ci.yml` (typecheck, lint, test:unit, build-preview)
7. **EAS config** : `eas.json` (profiles development/preview/production)
8. **Premier ADR** : `ARCHITECTURE.md` — "Choix WatermelonDB + SQLCipher pour local-first"

**Definition of Done** :

- `pnpm start` → app lance, 4 onglets naviguent
- Thème vert sauge appliqué (Paper + StatusBar) — **UI conforme à `exemple_inteface.png`**
- DB s'initialise, profil "self" créé automatiquement
- Notifications demandées à l'onboarding (permissions)
- CI passe sur push

---

### Phase 1 — Domaine Médicament & Prescription (M1) — **Semaine 2-4**

**Fichiers à créer** :

```
src/domain/medication/
  Medication.ts                # Entité + value objects (Form, Route, Dosage)
  MedicationRepository.ts      # Interface repository
  MedicationRepositoryImpl.ts  # Implémentation WatermelonDB

src/domain/prescription/
  Prescription.ts              # Entité + Frequency (type + config JSON)
  PrescriptionRepository.ts
  PrescriptionRepositoryImpl.ts

src/domain/planning/
  calculateOccurrences.ts      # FONCTION PURE — cœur métier (voir §6.4)
  frequencyParsers.ts          # Parsers par type (fixed_hours, interval, windows, specific_days, cycle, prn)
  planningTypes.ts             # Types TS stricts pour FrequencyConfig

src/data/watermelon/
  MedicationModel.ts           # Déjà dans models/index.ts — vérifier cohérence
  PrescriptionModel.ts
  migrations/001_init.ts       # Migration WatermelonDB (schéma aligné Drizzle)

src/presentation/screens/
  AddMedicationWizard.tsx      # 5 étapes : Scan/Recherche/Manuel → Dosage/Forme → Fréquence → Dates/Instructions → Résumé
  MedicationSearchScreen.tsx   # Recherche locale + scan CIP (expo-barcode-scanner)
  FrequencyPicker.tsx          # Composant complexe : type + config dynamique
  PrescriptionDetailScreen.tsx # Onglets: Infos, Historique, Observance, Stock
```

**Actions** :

1. **Entités pures** (domain/) sans dépendance RN — testables en isolation
2. **Frequency type union** : `{ type: 'fixed_hours', times: string[] }` | `{ type: 'interval', hours: number }` | `{ type: 'windows', windows: {start,end}[] }` | `{ type: 'specific_days', days: number[] }` | `{ type: 'cycle', onDays, offDays }` | `{ type: 'prn', maxPerDay, minIntervalHours }`
3. **calculateOccurrences(prescription, windowStart, windowEnd)** — fonction pure, 100% couverte tests (Vitest + fast-check property-based)
4. **CRUD Médicament** : scan CIP (EAN13) via `expo-barcode-scanner` → pré-remplissage nom/DCI/dosage/forme via base locale (future V2: API publique)
5. **Assistant Prescription** (wizard 5 étapes) avec `FrequencyPicker` réutilisable
6. **Snapshot immuable** : à la création prescription, copier champs médication dans prescription (historique figé)
7. **Migration WatermelonDB** `001_init.ts` alignée sur `drizzle.config.ts` (générer via `drizzle-kit generate` puis adapter)

**Definition of Done** :

- `calculateOccurrences()` : 100+ cas tests unitaires passent (tous types fréquence, DST, leap year, timezones)
- Scan CIP → pré-remplissage fonctionne device réel
- Wizard prescription complet → prescription créée en DB avec occurrences 30 jours programmées
- `pnpm test:unit` coverage ≥ 80% sur domain/

---

### Phase 2 — Moteur Planification + Notifications (M2) — **Semaine 4-6**

**Fichiers à créer** :

```
src/services/notifications/
  NotificationService.ts           # scheduleNextWindow(), cancelRetries(), cleanup()
  NotificationCategories.ts        # Définition catégories + actions (iOS/Android)
  scheduleDoseNotifications.ts     # Programme main + pre + 3 retries par DoseEvent
  handleNotificationResponse.ts    # Gestion actions "Pris"/"Sauté"/"Plus tard"

src/services/background/
  BackgroundTask.ts                # expo-task-manager : daily 03:00 + AppState active
  scheduleNextWindow.ts            # Replanifie 30j glissants pour prescriptions actives
  markMissedDoses.ts               # Marque missed > 24h non acquittées

src/hooks/
  useDoseSchedules.ts              # Hook réactif doses du jour (WatermelonDB collection)
  useNotifications.ts              # Hook permissions + état catégories
```

**Actions** :

1. **scheduleNextWindow(profileId?)** : lit prescriptions actives → `calculateOccurrences(prescription, now, now+30j)` → crée `DoseSchedule` en batch → programme notifications via `expo-notifications`
2. **Notifications par dose** :
   - Main : `scheduled_at` → identifier `dose-{id}-main` → actions ["Pris", "Sauté", "Plus tard (15min)"]
   - Pre-rappel : `scheduled_at - 15min` → `dose-{id}-pre` (pas d'action)
   - Retries : +10, +30, +60 min → `dose-{id}-retry-{min}` (son critique si priorité "critique")
   - Stockage `notification_ids` JSON sur DoseSchedule pour annulation
3. **Annulation intelligente** : action "Pris" → `cancelScheduledNotificationAsync` sur tous identifiers restants
4. **Background task** : quotidienne 03:00 locale + `AppState` `active` → `scheduleNextWindow()` + `markMissedDoses()` + nettoyage notifications obsolètes
5. **Catégories** : 4 canaux (voir §7.1 cahier) — `medication_critical` bypass DND (iOS `interruptionLevel: .critical`, Android `setBypassDnd(true)`)

**Definition of Done** :

- Device réel : notification à l'heure + pré-rappel 15min + 3 relances si ignorée
- "Pris" annule relances futures immédiatement
- Background task tourne nuit → prochains 30j programmés au réveil
- Doses > 24h non acquittées → statut `missed` + notification fin journée
- Tests d'intégration : 5 scénarios complets (prise à l'heure, prise en retard, sautée, partielle, ignorée)

---

### Phase 3 — Journal de prise "Aujourd'hui" (M3) — **Semaine 6-8**

**Fichiers à créer** :

```
src/presentation/screens/today/
  TodayScreen.tsx                # Liste chrono doses du jour (collection WatermelonDB reactive)
  DoseCard.tsx                   # Carte dose : médoc, heure, dose, boutons Pris/Sauté/Partiel
  DoseActionModal.tsx            # Modal : quantité réelle (stepper), note, effet 1-5 (emoji), géoloc opt-in

src/hooks/
  useTodayDoses.ts               # Query WatermelonDB : doses du jour (scheduled_at between 00:00-23:59)
  useDoseActions.ts              # Mutations : markTaken/markSkipped/markPartial → upsert DoseLog + update DoseSchedule

src/components/
  CountdownTimer.tsx             # Compte à rebours prochaine prise (Reanimated)
  EmptyState.tsx                 # "Aucune prise aujourd'hui" / "Tout pris ✓"
```

**Actions** :

1. **TodayScreen** : liste triée `scheduled_at` asc, prochaine prise en tête avec `CountdownTimer` (Reanimated 3, 60fps)
2. **DoseCard** : badge statut (pending/taken/missed/skipped/snoozed), priorité critique = bordure rouge
3. **Actions** :
   - "Pris" : `status=taken`, `taken_at=now`, `dose_amount=prescrit`, `source=notification|manual`, annule relances
   - "Sauté" : `status=skipped`, `taken_at=now`, `source=manual`
   - "Partiel" : modal stepper quantité + note + effet 1-5 → `status=partial`, `actual_quantity={value,unit}`
4. **Optimistic UI** : mise à jour immédiate locale, rollback si erreur DB (WatermelonDB transaction)
5. **Pull-to-refresh** : recharge doses du jour + reprogramme notifications si décalage

**Definition of Done** :

- Écran fluide 60fps (Reanimated), liste 50+ doses sans lag
- 3 actions fonctionnelles → DoseLog créé + DoseSchedule mis à jour + notifications annulées
- Modal partiel : stepper 0.25→max, note libre, effet 1-5 (😣→😊), géoloc opt-in
- Accessibilité : labels VoiceOver/TalkBack, Dynamic Type, contraste AA

---

### Phase 4 — Liste / Détail / Réglages (M4) — **Semaine 8-10**

**Fichiers à créer** :

```
src/presentation/screens/treatments/
  TreatmentsListScreen.tsx       # Cartes: nom, prochaine prise, jours restants, stock barre, priorité badge
  TreatmentDetailScreen.tsx      # Onglets: Infos, Historique (liste DoseLog), Observance (%), Stock (restant, alerte, fin prévisionnelle)
  TreatmentEditScreen.tsx        # Modifier prescription (fréquence, dates, instructions)

src/presentation/screens/settings/
  SettingsScreen.tsx             # Sections: Notifications, Thème, Langue, Données, RGPD, Compte, À propos
  NotificationSettings.tsx       # Toggle par catégorie, sons, pré-rappel, relances
  DataExportScreen.tsx           # Export JSON chiffré AES-GCM (PBKDF2 passphrase) → .medyla.enc
  DataImportScreen.tsx           # Import: déchiffre + validation Zod + transaction DB atomique
  ConsentScreen.tsx              # RGPD: finalités, base légale, droits, version hash, consent_given_at

src/services/crypto/
  encryptExport.ts               # AES-GCM 256, clé dérivée PBKDF2 (100k itérations)
  decryptImport.ts               # Validation schéma Zod + insert transactionnel

src/hooks/
  useTreatments.ts               # Collection prescriptions actives/terminées/archivées
  useAdherenceStats.ts           # Calcule taux global + par médoc + série parfaite + retard moyen
  useStock.ts                    # Déduit stock depuis DoseLog, alerte si < 7 jours
```

**Actions** :

1. **TreatmentsList** : filtre tabs (Actifs/Terminés/Archivés), swipe actions (modifier, archiver, supprimer)
2. **TreatmentDetail** :
   - Onglet Infos: carte médoc + posologie + fréquence lisible + dates + instructions + priorité
   - Onglet Historique: liste DoseLog groupée par jour, filtre statut
   - Onglet Observance: taux % (pris / programmées), graphique barres 30j (Reanimated)
   - Onglet Stock: quantité restante, barre progression, alerte seuil configurable, prévision fin boîte
3. **Export/Import** : JSON complet (medications, prescriptions, dose_schedules, dose_logs, profiles, settings) → chiffré `.medyla.enc` → partage natif (Files, Mail, AirDrop)
4. **Réglages notifications** : granularité par type (rappel, pré-rappel, relances, stock, bilan jour), sons personnalisés
5. **Consentement RGPD** : écran dédié, stockage `consent_given_at` + `consent_version_hash` (SHA256 texte)

**Definition of Done** :

- CRUD complet traitements (créer, lire, modifier, archiver, supprimer)
- Observance calculée correctement (edge cases: traitements PRN exclus du dénominateur)
- Export → Import roundtrip : données identiques, DB cohérente
- Thème clair/sombre/système persisté + appliqué instantané
- Consentement RGPD affiché 1er lancement + accessible dans Réglages

---

### Phase 5 — Onboarding, Accessibilité, Polish, E2E (M5) — **Semaine 10-12**

**Fichiers à créer** :

```
src/presentation/screens/onboarding/
  OnboardingFlow.tsx             # 4 écrans: Bienvenue → Notifications (critique) → Mode invité/Compte → Premier traitement (wizard)
  PermissionScreen.tsx           # Demande notifications + explication relances + bypass DND critique

src/theme/
  accessibility.ts               # Helpers: useDynamicType, useReducedMotion, contrastCheck

src/tests/
  e2e/
    01_onboarding_first_treatment.yaml
    02_today_taken_skipped_partial.yaml
    03_treatment_crud.yaml
    04_adherence_heatmap.yaml
    05_export_import_encrypted.yaml
    06_multi_profile_switch.yaml   # V2 mais structure prête
    07_stock_alert.yaml
    08_notification_escalation.yaml
    09_settings_theme_language.yaml
    10_consent_gdpr.yaml

app.config.ts                    # Icons, splash, adaptive-icon (vert sauge #E8F5E9) — **alignés sur exemple_inteface.png**
assets/images/
  icon.png                       # 1024x1024, vert sauge + pilule blanche — **conforme design référence**
  splash.png                     # 2732x2732, logo centré — **conforme design référence**
  adaptive-icon.png              # Android foreground + background #E8F5E9 — **conforme design référence**
```

**Actions** :

1. **Onboarding** : flow linéaire, skip possible sauf permissions notifications (bloquant pour rappels) — **UI conforme à `exemple_inteface.png`**
2. **Accessibilité** :
   - Tous éléments interactifs : `accessibilityLabel`, `accessibilityRole`, `accessibilityHint`
   - `accessibilityLiveRegion` pour compte à rebours / toast
   - Support Dynamic Type (Paper `useTheme().fonts` + `PixelRatio.getFontScale()`)
   - Contraste ≥ 4.5:1 (texte) / 3:1 (UI) — testé `axe-core` + manuel VoiceOver/TalkBack
   - `prefers-reduced-motion` : désactive animations Reanimated non essentielles
3. **Maestro E2E** : 10 flows critiques (voir cahier §9.2) — CI macOS runners (simulateurs iOS/Android)
4. **Icône/Splash** : vert sauge (#8FBC8F primary, #E8F5E9 background), design cohérent — **basés sur `exemple_inteface.png`**
5. **Error boundaries** : `ErrorBoundary` racine + Sentry `captureException` (scrub PII)

**Definition of Done** :

- Onboarding → 1er traitement en < 3 min utilisateur novice
- VoiceOver/TalkBack : navigation complète sans blocage, annonces pertinentes
- 10 flows Maestro passent sur CI (macOS simulateurs)
- `pnpm build:preview` (EAS) génère .apk/.ipa installables
- Sentry reçoit crashes de test (scrub PII vérifié)
- **UI complète conforme au design de référence `exemple_inteface.png`**

---

### Phase 6 — Build Stores & Release (M7) — **Semaine 12-14**

**Fichiers** :

```
eas.json                         # Profils: development, preview, production
app.json                         # version, buildNumber, runtimeVersion (expo-updates)
.github/workflows/release.yml    # Trigger tag → build production → submit stores
privacy-policy.md                # Contenu → déployé sur medyla.app/privacy (GitHub Pages)
CHANGELOG.md                     # Généré via changesets
```

**Actions** :

1. **EAS Build production** : iOS `.ipa` + Android `.aab` (profil `production`)
2. **TestFlight** : Interne → Bêta publique 90j → Soumission App Store (catégorie Médical, 4+)
3. **Play Console** : Internal → Closed → Open testing → Production (catégorie Médical, PEGI 3, Data Safety Form)
4. **Privacy Policy** : hébergée `medyla.app/privacy` (FR/EN), mentions RGPD complètes
5. **OTA Updates** : `expo-updates` configuré (`runtimeVersion = {policy: "appVersion"}`) → correctifs JS sans review
6. **Monitoring** : Sentry (source maps upload auto EAS) + Expo Insights activés

**Definition of Done** :

- Build production réussit (iOS + Android)
- TestFlight / Play Internal : builds installables, tests manuels OK
- Soumission stores : métadonnées complètes, privacy policy URL valide
- OTA update testé : modification JS → `eas update` → app récupère sans store review

---

## Dépendances critiques & Ordre

```
M0 (Fondations) ──┬──→ M1 (Médicament/Prescription) ──→ M2 (Planification/Notifs)
                  │                                        │
                  └──→ M3 (Aujourd'hui) ←─────────────────┘
                       │
                       └──→ M4 (Liste/Détail/Réglages)
                            │
                            ├──────→ M5 (Onboarding/A11y/E2E) ──→ M7 (Stores/Release)
                            │
                            └──────→ M6 light (Calendrier/Stats/PDF) ──┘
                                 (en parallèle M5, partage hooks/composants)
```

### Phase 6 — Calendrier & Stats légers (M6 light) — **Semaine 10-12** (en parallèle M5)

**Fichiers à créer** :

```
src/presentation/screens/calendar/
  CalendarScreen.tsx             # Heatmap mensuelle (react-native-calendars ou custom)
  AdherenceChart.tsx             # Barres 30j observance % (Reanimated)
  StatsSummary.tsx               # KPI: taux global, série parfaite, retard moyen, doses totales

src/hooks/
  useCalendarData.ts             # Agrège DoseLog par jour → {date: {taken, missed, partial, total}}
  useAdherenceStats.ts           # Calcule KPI globaux + par médoc

src/services/
  exportPDF.ts                   # Export PDF simple (react-native-pdf / expo-print) — bilan 30j
```

**Actions** :

1. **CalendarScreen** : grille mois (6×7), chaque jour coloré selon observance (vert ≥90%, jaune 50-89%, rouge <50%, gris pas de dose), tap → détail jour — **UI conforme à `exemple_inteface.png`**
2. **StatsSummary** : 4 cartes KPI en haut (taux global, série actuelle, retard moyen, total prises), graphique barres 30j dessous — **design référence respecté**
3. **Export PDF** : `expo-print` → HTML template → PDF partagé (Files/Mail) — données 30j + KPI + liste traitements actifs
4. **Partagé M5** : composants `AdherenceChart`, `StatsSummary` réutilisés dans `TreatmentDetailScreen` onglet Observance

**Definition of Done** :

- Heatmap mensuelle fluide, navigation mois préc/suiv
- KPI calculés identiques à ceux de `TreatmentDetail` (source unique `useAdherenceStats`)
- Export PDF 1 page A4 lisible, partage natif fonctionne
- Tests unitaires `useCalendarData` + `useAdherenceStats` (edge: mois incomplet, PRN exclus)
- **UI conforme au design de référence `exemple_inteface.png`**

---

## Réutilisation code existant

| Composant            | Fichier existant                                               | Action                                                                                     |
| -------------------- | -------------------------------------------------------------- | ------------------------------------------------------------------------------------------ |
| Schéma DB (Drizzle)  | `src/db/schema.ts`                                             | ✅ Source unique — générer migration WatermelonDB                                          |
| Modèles WatermelonDB | `src/db/models/index.ts`                                       | ✅ Vérifier cohérence avec schema.ts                                                       |
| Adapter DB           | `src/db/database.ts`                                           | ✅ Utiliser dans `DatabaseProvider`                                                        |
| Config Drizzle       | `drizzle.config.ts`                                            | ✅ `pnpm db:generate` → migrations SQL                                                     |
| Package.json         | Dépendances installées                                         | ✅ Versions SDK 58 compatibles                                                             |
| **Design référence** | `/Volumes/Others/Projects/dev/MedocPrise/exemple_inteface.png` | 🔴 **OBLIGATOIRE** — UI doit suivre ce modèle visuel + couleurs validées (#8FBC8F / blanc) |

---

## Verification — Comment tester le MVP complet

### Tests automatisés (CI)

```bash
pnpm typecheck      # tsc --noEmit — 0 erreur
pnpm lint           # ESLint + Prettier — 0 erreur, 0 warning
pnpm test:unit      # Vitest — coverage domain/ ≥ 80%
pnpm test:component # React Native Testing Library — composants critiques
pnpm e2e            # Maestro — 10 flows passent (macOS runners)
pnpm build:preview  # EAS Build --profile preview — artifacts générés
```

### Tests manuels device réel (checklist)

- [ ] Onboarding complet → 1er traitement (scan CIP Doliprane 500mg)
- [ ] Notification à l'heure + pré-rappel 15min → action "Pris" annule relances
- [ ] Notification ignorée → 3 relances (10/30/60min) → statut missed → bilan fin jour
- [ ] "Partiel" : quantité 0.5 comprimé + note "mal au ventre" + effet 😣
- [ ] Heatmap mensuelle : couleurs cohérentes (vert ≥90%, jaune 50-89%, rouge <50%)
- [ ] Export `.medyla.enc` → Import sur même appareil → données identiques
- [ ] Export → Import sur appareil différent (même passphrase) → données identiques
- [ ] Thème sombre/clair/système : persistance + application instantanée
- [ ] VoiceOver (iOS) / TalkBack (Android) : navigation complète écrans principaux
- [ ] Mode avion : app 100% fonctionnelle (notifications locales only)
- [ ] Build preview installé via TestFlight / Play Internal : pas de crash démarrage
- [ ] **UI complète conforme au design de référence `exemple_inteface.png` (racine projet)**

### Métriques de succès (post-lancement)

- Crash-free rate > 99.5% (Sentry)
- Rétention J7 > 40% (Expo Insights)
- Taux complétion onboarding > 80%
- Moyenne 3+ prises/jour utilisateur actif
- 0 réclamation RGPD / sécurité

---

## Risques & Mitigations (extraits cahier §14)

| Risque                                                       | Mitigation dans plan                                                                                        |
| ------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------- |
| Complexité fréquence (cycle, PRN, fenêtres)                  | TDD pur sur `calculateOccurrences()` — 100+ cas tests, property-based (fast-check), ADR documenté           |
| Notifications locales non fiables (iOS/Android restrictions) | Tests quotidiens devices réels, fallback "bilan fin journée" + badge, doc utilisateur "autoriser critiques" |
| WatermelonDB migration V2 (sync PowerSync/ElectricSQL)       | Schéma versionné dès M0, ADR documenté, PoC PowerSync branche à part post-M5                                |
| Rejet Store (catégorie Médical)                              | Pas de diagnostic, pas calcul dose, disclaimer clair, policy RGPD complète, pré-review guidelines           |
| Perf gros volume                                             | WatermelonDB lazy + indexes SQLite, pagination écrans, archivage traitements terminés (V2)                  |
| Burnout solo                                                 | Timeboxing, découpage petits incréments, demo hebdo, priorité P1 only jusqu'à M5                            |

---

## Commandes utiles (README)

```bash
# Développement
pnpm dev              # expo start (Dev Client)
pnpm dev:ios          # expo start --ios
pnpm dev:android      # expo start --android

# Base de données
pnpm db:generate      # drizzle-kit generate (migrations SQL)
pnpm db:migrate       # drizzle-kit migrate
pnpm db:studio        # drizzle-kit studio (UI)

# Qualité
pnpm typecheck
pnpm lint
pnpm test:unit
pnpm test:component
pnpm e2e              # Maestro (nécessite simulateur/device)

# Build
pnpm build:preview    # eas build --profile preview
pnpm build:prod       # eas build --profile production

# Release
pnpm changeset        # Génère changelog entry
pnpm version          # Bump version + tag
pnpm release          # Push tag → CI release workflow
```
