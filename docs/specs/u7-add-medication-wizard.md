# U7 — Wizard « Nouveau traitement » — Spec

Status: validated
Date: 2026-12-18
Owner: équipe MEDYLA (UI/UX)

## 1. Context

Le bouton « + » du dock (`bottom_dock.dart`, `onAddPressed`) ouvre la route
`/medication/add` (`app_router.dart`), qui affiche `AddMedicationWizard`
(`lib/presentation/screens/medication/add_medication_wizard.dart`, 434 lignes).

Cet écran date d'avant le langage visuel sauge/blanc (U0–U6) et présente
plusieurs problèmes :

- **Style hors design system** : `AppBar` vert codé en dur `#5A8A6A`, boutons
  `ElevatedButton`/`TextButton`, `DropdownButtonFormField` avec bordures
  Material, icônes Material (`Icons.search`), aucune utilisation des tokens
  (`kSurfaceCream`, `kForest`, `kHairline`, `kMintSurface`…) ni des widgets
  communs (cartes, `CircleIconButton`, etc.).
- **Étapes inégales et incomplètes** : 5 étapes (`Recherche`, `DosageForme`,
  `Frequence`, `DatesInstructions`, `Resume`), libellés sans accents.
- **Fonctionnement cassé ou factice** :
  - la recherche ne filtre rien ; « Recherche manuelle » injecte en dur
    `Doliprane 500mg` sans formulaire de saisie ;
  - `_selectedRoute` n'est jamais renseigné (affiché `null` dans le résumé) ;
  - le résumé force `_selectedMedication!` (crash si aucune sélection) ;
  - la fréquence s'affiche via `FrequencyConfigForm`, qui est en lecture seule
    (`onConfigUpdate` n'est jamais appelé) ;
  - l'étape 4 affiche « Prendre null null a chaque jour », une durée codée en
    dur (30 jours) et une notation « effet du médicament (1-5) » sans cible ni
    logique ;
  - aucun bouton n'est désactivé quand l'étape est incomplète ;
  - `dosage_form.dart` n'est utilisé nulle part.
- **Aucun test** ne couvre le wizard.

Objectif U7 : reconstruire l'UI/UX du wizard dans le langage sauge/blanc,
avec un parcours fluide et réellement interactif côté état local, avant
l'implémentation de la persistance (hors périmètre, comme pour U3–U6).

## 2. Goals / Non-goals

Goals :
- Wizard pleine page cohérent avec la liste, le détail et le profil (tokens,
  typographie, espacements, `lucide_flutter` uniquement).
- Parcours complet interactif en état local : sélection d'un médicament,
  forme/dosage, fréquence configurable, dates/instructions, résumé fidèle.
- Navigation par étapes claire (progression, retour, bouton principal fixe).
- Aucune étape ne peut être franchie si elle est incomplète ; aucun crash.
- Tests widget du parcours et vérification d'absence de débordement (390×844).

Non-goals (hors U7) :
- Persistance réelle du traitement ajouté (base Drift / repository) : le
  wizard reste en mémoire et se termine par une confirmation puis un retour.
- Ajout effectif d'une carte dans la liste des traitements.
- Scan de code CIP / base de médicaments externe.
- Refonte du profil ou de l'onboarding.
- Notifications / rappels.

## 3. Users and flows

Persona : patient adulte sur iPhone (390×844), habitué aux écrans U3–U6.

Flux principal (depuis le dock « + ») :
1. **Médicament** — titre, recherche instantanée sur un catalogue de
   démonstration (nom commercial ou DCI, insensible aux accents), liste de
   résultats sélectionnables ; option « Saisir manuellement » (nom + DCI).
2. **Forme & dosage** — choix de la forme (`MedicationForm`) et du dosage
   (suggestions + saisie libre), voie d'administration (`AdministrationRoute`)
   optionnelle avec défaut « Orale ».
3. **Fréquence** — choix parmi les 6 types existants (Heures fixes,
   Intervalle, Fenêtres, Jours précis, Cycle, Si besoin) puis configuration
   éditable adaptée au type.
4. **Dates & instructions** — date de début (Aujourd'hui / Demain / date),
   durée (chips 5, 7, 10, 30 jours + « Sans fin »), instructions libres
   (optionnel).
5. **Résumé** — récapitulatif en lecture seule de tous les choix ; bouton
   « Ajouter le traitement » → confirmation → retour à l'écran précédent.

Flux secondaire : bouton retour (chevron) en haut à gauche : étape
précédente, ou fermeture de la route depuis l'étape 1. Le bouton principal
fixe en bas devient désactivé si l'étape courante est incomplète.

## 4. Functional requirements

- FR-1 : L'écran est une route pleine page sans dock ; fond `kSurfaceCream`.
- FR-2 : Barre haute : bouton retour rond (`CircleIconButton`/équivalent,
  tooltip « Retour »), titre « Nouveau traitement », indicateur d'étape
  lisible (ex. « Étape 1 sur 5 » + barre de progression fine) sans surcharge.
- FR-3 : Barre d'action fixe en bas (fond blanc, filet `kHairline`, `SafeArea`)
  cohérente avec `_ActionBar` du détail : bouton principal plein `kForest`
  (« Continuer » puis « Ajouter le traitement »), désactivé si l'étape est
  incomplète. À partir de l'étape 2, un bouton retour carré bordé
  (chevron, 50×50) est affiché à gauche du bouton principal ; le chevron de
  l'en-tête reste disponible.
- FR-4 : Étape 1 : catalogue démo d'au moins 6 médicaments (nom, DCI, dosage,
  forme, voie) ; filtre instantané nom + DCI (accents ignorés) ; sélection
  visible (carte mise en avant + coche) ; mode manuel avec champs nom et DCI
  (nom requis) ; bouton Continuer actif dès qu'un médicament est choisi ou
  saisi.
- FR-5 : Étape 2 : forme choisie via puces/cartes (libellés `MedicationForm`),
  dosage via puces préréglées + champ libre, voie via `AdministrationRoute`
  (défaut oral). Continuer actif si forme + dosage renseignés.
- FR-6 : Étape 3 : les 6 types de fréquence sont présentés en options
  lisibles (pas de dropdown Material) ; chaque type expose un formulaire
  éditable :
  - Heures fixes : ajout/suppression d'heures (`HH:mm`), tolérance avant/après ;
  - Intervalle : durée entre prises (heures) ;
  - Fenêtres : matin / midi / soir / coucher sélectionnables ;
  - Jours précis : jours de la semaine sélectionnables ;
  - Cycle : jours actifs / jours de repos ;
  - Si besoin (PRN) : maximum par jour + intervalle minimum.
  Continuer actif si une fréquence valide est configurée (ex. au moins une
  heure en Heures fixes, au moins un jour en Jours précis).
- FR-7 : Étape 4 : date de début (Aujourd'hui par défaut, Demain, autre date
  via sélecteur), durée (chips 5/7/10/30 jours + « Sans fin »), instructions
  libres optionnelles. Continuer toujours actif (défauts fournis).
- FR-8 : Étape 5 : résumé en panneaux (Médicament, Forme & dosage, Fréquence,
  Dates & instructions) reflétant exactement la saisie, avec possibilité de
  revenir en arrière sans perte d'état. Le bloc « effet du médicament (1-5) »
  est supprimé.
- FR-9 : « Ajouter le traitement » affiche une confirmation (snackbar flottante
  ou écran de succès) puis ferme la route (`Navigator.pop`) sans persister.
- FR-10 : Les retours précédents conservent tout l'état local du brouillon.
- FR-11 : Icônes uniquement via `lucide_flutter` ; aucun emoji ; accents et
  typographie française corrects (« Nouveau traitement », « Étape », etc.).
- FR-12 : Contrôle des champs : claviers adaptés, fermeture du clavier au
  scroll, pas de débordement `RenderFlex` en 390×844 ni en 320×568.

## 5. Non-functional requirements

- **Sécurité / vie privée** : aucune donnée envoyée ; brouillon uniquement en
  mémoire d'écran.
- **Performance** : liste de catalogue démo (≤ 10 entrées) filtrée de manière
  synchrone ; pas de dépendance réseau.
- **Accessibilité** : boutons avec tooltips/semantics, cibles tactiles ≥ 44 px,
  textes secondaires contrastés (tokens existants).
- **Offline** : fonctionne hors ligne par nature.
- **Coût** : nul.

## 6. Architecture

- `add_medication_wizard.dart` : réécriture de l'écran en :
  - `_AddMedicationWizardState` (état local : étape, brouillon, contrôleurs,
    `PageView`/contenu par étape ou switch) ;
  - barre haute (`_WizardHeader`), barre d'action (`_WizardActionBar`),
    composants d'étape privés (`_MedicationStep`, `_FormDosageStep`,
    `_FrequencyStep`, `_ScheduleStep`, `_SummaryStep`) et primitives locales
    (panneau, libellé de section, puce sélectionnable) reprenant les styles
    existants ;
- `lib/core/demo/demo_medications.dart` : catalogue démo (nom, DCI, dosage,
  forme, voie) + recherche par nom/DCI sans accents (même logique que la
  recherche de la liste des traitements) ;
- `lib/presentation/widgets/medication/frequency_config_form.dart` : réécrit
  en formulaire éditable par type (mêmes clés de configuration que
  l'existant) ou remplacé par des sous-widgets dédiés ;
- `lib/presentation/widgets/medication/dosage_form.dart` : code mort
  supprimé (aucune référence) ou réutilisé si pertinent ;
- `app_router.dart` : route `/medication/add` inchangée ;
- `test/widget_test.dart` : nouveaux tests du wizard.

Modèle de brouillon (en mémoire, local au wizard) :
- médicament : nom, DCI, dosage, `MedicationForm`, `AdministrationRoute` ;
- fréquence : type + `Map<String, dynamic>` de configuration ;
- début : `DateTime` ; durée en jours (`int?`, null = sans fin) ;
- instructions : `String?`.

## 7. Interfaces

- Route : `/medication/add` (existante, `AppRouter.addMedication`).
- Aucune API, aucun événement externe, aucune clé de configuration nouvelle.
- Widgets partagés réutilisés : tokens `colors.dart`, éventuellement
  `CircleIconButton`, styles de champs de recherche de la liste.

## 8. Data model

Aucun changement de schéma ni de persistance. Le catalogue démo est une liste
constante en code. Les entités `Medication`, `MedicationForm`,
`AdministrationRoute` existantes servent de référence pour les libellés et
valeurs ; aucun objet `Medication` n'est persisté.

## 9. Failure modes

- Étape incomplète → bouton principal désactivé, pas de navigation forcée.
- Sélection vide de médicament → impossible d'atteindre les étapes suivantes
  (plus de `!` non contrôlé).
- Champ manuel sans nom → Continuer désactivé.
- Saisie d'une heure invalide → ignorée avec message discret.
- Retour arrière → état conservé.
- Fermeture de la route → aucun résidu (confirmation affichée via
  `ScaffoldMessenger` avant `pop`, sans crash si le messenger n'existe plus).

## 10. Milestones

### M1 — Wizard U7 complet (UI + interactions locales)
Scope : coque, 5 étapes, catalogue démo + saisie manuelle, fréquence éditable,
dates/instructions, résumé, action finale non persistée, tests.
Deliverable : `/medication/add` navigable et cohérent avec U3–U6.
Critères d'acceptation :
- ouverture depuis le dock « + », parcours complet jusqu'à la confirmation ;
- chaque étape bloque Continuer tant qu'elle est incomplète ;
- le résumé reprend exactement les valeurs saisies ;
- aucun débordement en 390×844 et 320×568 ;
- `flutter analyze` sans erreur/warning sur les fichiers touchés ;
- tests widget : ouverture, filtrage recherche, sélection → Continuer actif,
  parcours complet jusqu'au résumé, confirmation/retour.

## 11. Open questions

Toutes résolues le 2026-12-18 (voir décisions D1–D5).

## 12. Decisions log

- D1 (2026-12-18) : 5 étapes conservées — Médicament / Forme & dosage /
  Fréquence / Dates & instructions / Résumé.
- D2 (2026-12-18) : catalogue démo (6–8 médicaments) avec recherche instantanée
  nom + DCI + saisie manuelle (nom + DCI).
- D3 (2026-12-18) : à la validation finale, confirmation puis retour, sans
  persistance ni ajout à la liste démo (hors U7).
- D4 (2026-12-18) : le bloc « Effet du médicament (1-5) » et la durée codée en
  dur sont supprimés, remplacés par date de début + durée éditables et
  instructions libres.
- D5 (2026-12-18) : titre de l'écran « Nouveau traitement ».
- D6 (2026-12-18) : bouton retour visible à côté de « Continuer » à partir de
  l'étape 2 (chevron de l'en-tête conservé).
- D7 (2026-12-18) : le catalogue démo est une liste codée en dur, sans
  persistance ; à terme il sera remplacé par une source référentielle réelle
  (API / base locale type BDPM), hors périmètre U7.
