# U8 — Onboarding — Spec

Status: validated
Date: 2026-12-18
Owner: équipe MEDYLA (UI/UX)

## 1. Context

Les phases U0–U7 ont reconstruit le langage visuel sauge/blanc de l'app
(accueil, calendrier, liste, détail, profil, wizard d'ajout). Il n'existe
aujourd'hui **aucun écran d'onboarding** : `lib/main.dart` lance `MyApp`,
`app_router.dart` démarre directement sur `/today` (`initialLocation: home`),
et aucun drapeau de premier lancement n'est stocké.

Le cahier des charges projet (`docs/generate_spec.py`, `docs/update_spec.py`
à la racine) prévoit un onboarding « Bienvenue, permissions notifications,
mode invité, premier traitement guidé » et une arborescence
`lib/presentation/screens/onboarding/` (`onboarding_flow.dart`,
`welcome_screen.dart`, `permission_screen.dart`, `first_treatment_screen.dart`).

État technique actuel :
- `flutter_local_notifications` est dans `pubspec.yaml` et `core/di/providers.dart`
  expose un `FlutterLocalNotificationsPlugin` brut, mais aucun service n'est
  implémenté ni utilisé par l'UI ;
- il n'existe pas encore de persistance UI (les écrans U3–U7 utilisent des
  données de démonstration en mémoire) ;
- le profil (`profile_screen.dart`) contient un groupe « Aide » avec
  « Aide et support » et « À propos » ;
- l'en-tête de l'accueil (`home_screen.dart`) affiche, à droite du bouton
  calendrier, une pastille de série (`_StreakPill` : icône `flame` + « 1 »,
  fond `kAmberSoft`, icône `kPeach`) — seul vestige d'accent hors palette
  sauge/neutres sur l'accueil.

Objectif U8 : concevoir et intégrer l'UI/UX de l'onboarding (carrousel de
bienvenue + priming des notifications **avec demande réelle d'autorisation
système**) dans le langage sauge/blanc, et remplacer la pastille « flamme »
de l'accueil par un bouton notification (cloche). La planification effective
des rappels reste hors périmètre (aucun traitement persisté pour l'instant).

## 2. Goals / Non-goals

Goals :
- Parcours d'onboarding pleine page (sans dock), cohérent avec U3–U7
  (tokens `colors.dart`, typographie, `lucide_flutter` uniquement, aucun emoji).
- Carrousel de 3 slides de bienvenue (PageView) avec illustrations dessinées
  en Flutter, pagination, « Passer » et CTA principal.
- Écran de priming des notifications (explication de la valeur avant demande),
  avec actions « Activer les notifications » / « Plus tard ».
- **Demande réelle d'autorisation système** (iOS via `flutter_local_notifications`)
  déclenchée uniquement par l'action explicite de l'utilisateur, à travers un
  `NotificationService` testable.
- Accueil : le bouton notification (cloche) remplace l'icône flamme dans
  l'en-tête ; il permet d'ouvrir l'écran de priming pour activer les rappels
  à tout moment.
- **Affichage automatique au premier lancement** (drapeau persisté dans
  `shared_preferences`) : onboarding puis accueil ; accueil direct aux
  lancements suivants.
- Route `/onboarding` et point d'entrée de prévisualisation depuis le profil.
- Tests widget du parcours et vérification d'absence de débordement
  (390×844 et 320×568).

Non-goals (hors U8) :
- Planification réelle de rappels (heures de prise, actions, snooze) : à
  implémenter avec la persistance des traitements.
- Centre de notifications (historique des rappels reçus).
- Synchronisation ou réinitialisation du drapeau « onboarding vu » en dehors
  de l'app (l'entrée du profil permet de le revoir).
- Mode invité / compte / authentification.
- Écran « premier traitement » ouvrant le wizard (à réintroduire quand
  l'accueil vide et la persistance existeront).
- Refonte du profil, i18n, splash screen.

## 3. Users and flows

Persona : nouvel utilisateur adulte sur iPhone (390×844), premier contact avec
MEDYLA.

Flux de premier lancement :
- `main()` lit le drapeau `onboarding_seen` (`OnboardingStore`,
  `shared_preferences`). S'il est absent/faux, la route initiale est
  `/onboarding` (empilée en racine, sans écran derrière) ; sinon `/today`.
- La sortie de l'onboarding (« Passer », « Plus tard » ou « Activer les
  notifications ») enregistre `onboarding_seen = true` puis navigue vers
  `/today`. Les lancements suivants ouvrent directement l'accueil.

Flux principal (`/onboarding`) :
1. **Slide 1 — « Vos traitements, au quotidien »** : « Suivez vos prises en un
   geste et gardez une vue claire sur votre observance. » Illustration :
   anneau d'observance 82 % + mini-carte de prise.
2. **Slide 2 — « Des rappels au bon moment »** : « Recevez une notification à
   chaque prise et ne perdez plus le fil de votre traitement. » Illustration :
   cloche + heure 08:00.
3. **Slide 3 — « Votre stock sous contrôle »** : « Anticipez les renouvellements
   et évitez les ruptures avant qu'il ne soit trop tard. » Illustration :
   flacon + jauge de stock.
4. **Écran notifications** : icône cloche dans un cercle mint, titre
   « Activer les rappels ? », explication, 3 usages listés (rappel à l'heure
   prévue, alerte de stock bas, données conservées sur l'appareil), bouton
   principal « Activer les notifications », bouton secondaire « Plus tard ».

Transitions :
- Slides 1→2→3 : « Suivant » ou swipe horizontal ; « Passer » (haut droite)
  saute tout l'onboarding et retourne à l'accueil.
- Slide 3 → écran notifications : « Continuer ».
- Écran notifications :
  - « Activer les notifications » → appelle `NotificationService.requestPermission()`
    (demande système réelle) :
    - autorisée → snackbar « Rappels activés » (fond `kForest`) puis retour
      à l'accueil ;
    - refusée ou indisponible → snackbar « Notifications non activées »
      (fond `kInk`) puis retour à l'accueil.
  - « Plus tard » → retour à l'accueil sans demande système ni snackbar.

Flux secondaire 1 : Profil > Aide > « Revoir l'introduction » ouvre
`/onboarding` (route poussée, pleine page).

Flux secondaire 2 : Accueil > bouton cloche ouvre `/notifications` (écran de
priming réutilisé, pleine page, avec bouton retour). « Activer les
notifications » y suit la même logique que dans l'onboarding (demande réelle,
snackbar, puis retour à l'accueil ou à l'écran précédent — proposition à
valider, Q6).

## 4. Functional requirements

- FR-1 : L'onboarding est une route pleine page `/onboarding` (hors
  `ShellRoute`, sans dock), fond `kSurfaceCream`.
- FR-2 : Trois slides dans un `PageView` horizontal (swipe autorisé), chacune
  avec illustration, titre, sous-titre et CTA principal « Suivant » (icône
  `arrowRight`) ; la dernière slide affiche « Continuer ».
- FR-3 : « Passer » est affiché en haut à droite des trois slides et termine
  l'onboarding (marque le drapeau vu puis retour accueil). Il n'est pas présent
  sur l'écran notifications.
- FR-4 : Pagination par points (3 points, point actif allongé et `kForest`,
  inactifs `kHairline`) avec libellé `Semantics` (« Page 1 sur 3 »).
- FR-5 bis : Le pied de page de l'onboarding (points de pagination et bouton
  principal « Suivant » / « Continuer ») est unique et fixe sous le `PageView` :
  il ne glisse pas avec les slides et n'est pas dupliqué dans chaque page. Le
  libellé du bouton change (« Suivant » sur les slides 1–2, « Continuer » sur
  la slide 3) sans déplacer le bouton.
- FR-5 : Les illustrations sont dessinées en Flutter avec les tokens existants
  (cercles `kMintSurface`/`kSagePrimary`, cartes blanches bordées `kHairline`,
  icônes Lucide) — aucun asset externe ni image bitmap. Elles occupent
  l'espace disponible (canevas 300×300 mis à l'échelle en `BoxFit.contain`
  dans la zone flexible de la slide) et sont agrandies.
- FR-6 : L'écran notifications affiche titre, texte, 3 lignes d'usage avec
  icônes Lucide (`bell`, `package`, `shieldCheck`), bouton principal plein
  `kForest` « Activer les notifications » (icône `bell`) et action secondaire
  « Plus tard ».
- FR-7 : « Activer les notifications » déclenche une **demande réelle
  d'autorisation système** via `NotificationService` (iOS :
  `IOSFlutterLocalNotificationsPlugin.requestPermissions(alert: true, badge:
  true, sound: true)` après initialisation sans demande automatique). Si
  autorisée : snackbar « Rappels activés » (`kForest`) puis retour à l'accueil ;
  si refusée ou si le service est indisponible : snackbar « Notifications non
  activées » (`kInk`) puis retour à l'accueil. Aucune notification n'est
  planifiée en U8.
- FR-8 : « Plus tard » revient à l'accueil sans demande système et sans
  snackbar.
- FR-9 : « Passer » et la fin de l'onboarding enregistrent d'abord le drapeau
  `onboarding_seen` puis naviguent vers `/today` via `context.go(AppRouter.home)`
  (le shell et le dock réapparaissent). Une erreur de stockage ne bloque pas
  la sortie.
- FR-10 : Le profil gagne une entrée « Revoir l'introduction » dans le groupe
  « Aide » (icône `sparkles`), qui ouvre `/onboarding` en pleine page.
- FR-11 : Au premier lancement (drapeau `onboarding_seen` absent ou faux dans
  `shared_preferences`), l'application démarre sur `/onboarding` ; aux
  lancements suivants, elle démarre directement sur `/today`.
- FR-12 : Icônes uniquement via `lucide_flutter`, aucun emoji, accents et
  typographie française corrects.
- FR-13 : Aucun débordement en 390×844 et 320×568 ; contenu défilable si
  nécessaire sur petits écrans ; cibles tactiles ≥ 44 px.
- FR-14 : Sur l'accueil, la pastille flamme (`_StreakPill`) est supprimée et
  remplacée par un `CircleIconButton` cloche (`LucideIcons.bell`, tooltip et
  libellé accessibilité « Notifications »), de même style que le bouton
  calendrier, à la même position dans l'en-tête. Plus aucun accent `kPeach` /
  `kAmberSoft` n'est utilisé sur l'accueil.
- FR-15 : Le bouton cloche de l'accueil ouvre `/notifications` (route poussée
  hors shell, pleine page), qui réutilise le contenu de priming des
  notifications avec un bouton retour rond (tooltip « Retour »). Les actions
  s'y comportent comme en FR-7/FR-8 et ramènent à l'écran précédent
  (proposition à valider, Q6).
- FR-16 : Un bouton retour rond (`CircleIconButton` `chevronLeft`, tooltip
  « Retour », fond blanc) est affiché en haut à gauche de l'onboarding, face à
  « Passer ». Visibilité : masqué sur la 1re slide lorsque l'onboarding est la
  route racine (premier lancement, rien derrière) ; affiché à partir de la
  slide 2 et sur l'écran de priming ; affiché dès la 1re slide lorsque
  l'onboarding est poussé depuis le profil (le retour ramène alors au profil).
  Il recule d'une page (slide N-1, ou slide 3 depuis l'écran de priming).

## 5. Non-functional requirements

- **Sécurité / vie privée** : aucune collecte, aucun appel réseau ; la mention
  « données conservées sur cet appareil » reflète le fonctionnement actuel.
  L'autorisation système n'est demandée que sur action explicite de
  l'utilisateur (jamais à l'ouverture de l'app ni à l'affichage du priming).
- **Performance** : animations légères (transitions de pages, points animés),
  aucun chargement externe.
- **Accessibilité** : `Semantics` sur les points de pagination et les boutons
  icône, contrastes issus des tokens existants, tailles de texte lisibles.
- **Offline** : fonctionne hors ligne par nature.
- **Coût** : nul.

## 6. Architecture

- `lib/core/services/onboarding_store.dart` : `OnboardingStore`
  (`hasSeen()`, `markSeen()`) au-dessus de `shared_preferences`, clé booléenne
  `onboarding_seen` ; chargeur injectable pour les tests.
- `lib/core/services/notification_service.dart` :
  - `NotificationService` : encapsule `FlutterLocalNotificationsPlugin` ;
    `Future<void> initialize()` (idempotente, `DarwinInitializationSettings`
    avec `requestAlertPermission: false`, `requestSoundPermission: false`,
    `requestBadgePermission: false` pour ne pas déclencher la demande à
    l'initialisation) et `Future<bool> requestPermission()` (iOS :
    `requestPermissions(alert: true, badge: true, sound: true)` ; retourne
    `false` si indisponible ou en cas d'exception) ;
  - instanciable avec un plugin injecté ; dans les tests un faux service est
    fourni via le constructeur.
- `lib/main.dart` : `main()` asynchrone — lit `OnboardingStore.hasSeen()`,
  construit `MyApp(showOnboarding: !seen, onboardingStore: store)`.
- `lib/app.dart` : `MyApp` (`StatefulWidget`) crée le routeur via
  `AppRouter.createRouter(showOnboarding: ..., onboardingStore: ...)`.
- `lib/presentation/screens/onboarding/onboarding_flow.dart` :
  - `OnboardingFlow` (`StatefulWidget`, paramètres optionnels
    `NotificationService? notificationService`, `OnboardingStore? onboardingStore`) :
    `PageController` (4 pages), index courant, actions `_goHome`, `_back`,
    `_next`, `_requestNotifications()`, `_finish()` (marque le drapeau vu puis
    retourne à l'accueil) ;
  - `_WelcomeSlide` (illustration + titre + sous-titre) ;
  - illustrations privées `_AdherenceIllustration`, `_ReminderIllustration`,
    `_StockIllustration` ;
  - `NotificationPrimingView` (contenu de priming réutilisable) et
    `_NotificationPrimingPage` (page 4) ;
  - primitives de style locales (bouton principal, pastilles de pagination).
- `lib/presentation/screens/onboarding/notification_priming_screen.dart` :
  écran poussé `/notifications` (bouton retour rond + `NotificationPrimingView`).
- `lib/presentation/screens/home/home_screen.dart` : suppression de
  `_StreakPill`, bouton cloche dans `_Header` ouvrant `/notifications`.
- `lib/presentation/routes/app_router.dart` : `createRouter` avec
  `initialLocation` = `/onboarding` au premier lancement sinon `/today` ;
  routes `/onboarding` (`name: 'onboarding'`) et `/notifications`
  (`name: 'notifications'`), hors shell.
- `lib/presentation/screens/profile/profile_screen.dart` : entrée
  « Revoir l'introduction » dans le groupe Aide (`context.push`).
- `test/widget_test.dart` : tests de l'onboarding et de l'accueil.

Aucun changement de thème global ni de `MaterialApp`.

## 7. Interfaces

- Routes : `/onboarding` (constante `AppRouter.onboarding`), `/notifications`
  (constante `AppRouter.notifications`).
- `NotificationService` : `initialize()`, `requestPermission() → Future<bool>`.
  Aucune planification (`zonedSchedule`) en U8.
- Aucune API réseau, aucun événement externe, aucune clé de configuration.
- Aucun appel système direct dans les widgets : tout passe par le service
  injecté.

## 8. Data model

Aucun changement de schéma Drift. Une préférence booléenne `onboarding_seen`
est stockée dans `shared_preferences` (nouvelle dépendance directe
`shared_preferences: ^2.5.3`). L'état de la page courante reste local à
l'écran. Aucune écriture dans la table `settings` en U8.

## 9. Failure modes

- Petits écrans : contenu dans un `LayoutBuilder`/zone flexible pour éviter
  tout débordement ; le CTA reste accessible en bas.
- Swipe pendant une transition : transitions séquencées par l'index courant,
  pas de double navigation.
- Retour système (geste) depuis l'onboarding : revient à l'écran précédent
  (accueil ou profil) sans terminer de force.
- Permission refusée / plugin indisponible / exception de plateforme :
  `requestPermission()` retourne `false`, l'UI affiche « Notifications non
  activées » et n'empêche pas l'utilisation de l'app.
- Snackbar « Rappels activés » / « Notifications non activées » : affichée via
  le `ScaffoldMessenger` racine après la navigation pour rester visible sur
  l'écran d'arrivée.

## 10. Milestones

### M1 — Onboarding U8 complet (UI + navigation locale + autorisation réelle)

Scope : carrousel 3 slides + écran notifications, `NotificationService`,
route `/onboarding`, écran `/notifications`, entrée profil, bouton cloche à la
place de la flamme sur l'accueil, tests.
Deliverable : `/onboarding` navigable, cohérent avec U3–U7, autorisation
système demandée sur action explicite.

Critères d'acceptation :
- au premier lancement, l'onboarding s'affiche (sans retour sur la slide 1) ;
  après « Passer » / « Plus tard » / « Activer les notifications », le drapeau
  est enregistré et l'accueil s'affiche ; un lancement suivant ouvre
  directement l'accueil ;
- ouverture depuis Profil > Aide > « Revoir l'introduction » (le retour depuis
  la slide 1 ramène au profil) ;
- « Suivant » / swipe parcourent les 3 slides, « Continuer » mène à l'écran
  notifications ;
- « Passer » depuis n'importe quelle slide ramène à l'accueil ;
- « Plus tard » ramène à l'accueil ; « Activer les notifications » appelle le
  service (demande réelle) puis affiche « Rappels activés » (autorisée) ou
  « Notifications non activées » (refusée) et revient à l'accueil ;
- l'accueil affiche un bouton cloche à la place de la pastille flamme ;
  toucher la cloche ouvre `/notifications` et le retour fonctionne ;
- aucun débordement en 390×844 et 320×568 ;
- `flutter analyze` sans erreur/warning sur les fichiers touchés ;
- tests widget : ouverture, navigation complète, skip, actions de l'écran
  notifications (avec faux service autorisé/refusé), cloche accueil, absence de
  débordement petit écran.

## 11. Open questions

Toutes résolues (validation du 2026-12-18) :
- Q1 : 3 slides + écran notifications (4 pages) — **oui**.
- Q2 : route `/onboarding` + entrée « Revoir l'introduction » dans le profil ;
  le point `initialLocation: home` a été remplacé par le déclenchement au
  premier lancement (voir D6).
- Q3 : priming + demande réelle d'autorisation système via
  `flutter_local_notifications`, sans planification de rappel en U8 — **oui**.
- Q4 : pas d'étape « premier traitement » en U8 — **oui**.
- Q5 : illustrations dessinées en Flutter (formes + icônes Lucide, sans
  bitmap) — **oui**.
- Q6 : la cloche de l'accueil ouvre l'écran de priming `/notifications` ;
  centre de notifications reporté — **oui**.

## 12. Decisions log

- D1 (2026-12-18) : onboarding en 4 pages (3 slides de bienvenue + priming
  notifications), route `/onboarding` hors shell.
- D2 (2026-12-18) : déclenchement manuel uniquement en U8 (Profil > Aide >
  « Revoir l'introduction »), `initialLocation` inchangé ; démarrage au
  premier lancement reporté à la persistance réelle.
- D3 (2026-12-18) : demande réelle d'autorisation système via un
  `NotificationService` injectable ; aucune planification de rappel ni centre
  de notifications en U8.
- D4 (2026-12-18) : la pastille flamme de l'accueil est remplacée par un
  bouton cloche (même style que le bouton calendrier) ouvrant `/notifications`.
- D5 (2026-12-18, retour visuel) : illustrations agrandies (canevas 300×300,
  `BoxFit.contain` dans la zone flexible) et bouton retour rond en haut à
  gauche de l'onboarding.
- D6 (2026-12-18) : l'onboarding s'affiche automatiquement au premier lancement
  (drapeau `onboarding_seen` dans `shared_preferences`), puis l'app démarre
  directement sur l'accueil ; « Revoir l'introduction » reste disponible dans
  le profil. Le retour est masqué sur la 1re slide en mode premier lancement
  (route racine) et conservé sur la 1re slide en relecture depuis le profil.
