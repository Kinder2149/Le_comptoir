# PROJET_CONTEXTE — Le Comptoir

**Famille** : Proche-petit groupe
**Dernière mise à jour** : 2026-12-16

## STATUT — fait foi pour les statuts (lu par Pilotage)

```
STATUT DU PROJET : En pause
MISSION : aucune
REPRISE
  Fait : application en place (version 1.5.0+6) ; missions closes au CHANGELOG ; lot A « Prêt pour le tournoi » commencé (A1, A4 à A6 faites ; A2, A3, A7, A8 en partie ; A9 à faire ; A10 commencée) ; « Calcul du club » (1.6.0) en Plan prêt sur sa branche.
  Reste : les missions de la section 9, dans l'ordre.
  Prochaine action : À trancher par Kinder : à la reprise du projet (en pause depuis le 2026-12-12), reprendre le lot A à l'étape A2 par une session mère, lancer d'abord « Calcul du club », ou garder le projet en pause ?
  Branche : claude/lot-a-tournoi (dépôt Le_Comptoir) ; claude/calcul-club (dossier Le_Comptoir_calcul_club)
  Date : 2026-12-16
SERVICES : section 2
IDÉES PARQUÉES :
  - Bloc « matériel » (après la mission Ergonomie de la gestion, case « Matériel » réservée)
  - Paiement carte avec Monetico (exploration, rien de figé ; détail au CHANGELOG du 2026-12-16)
  - Front : missions (b) caisse, (c) accueil/association, (e) bilan/paramètres, (f) finitions ((d) et les menus de (e) repris par la décision 61)
```

## 1. IDENTITÉ

| Champ | Valeur |
|---|---|
| Nom | Le Comptoir |
| Famille | Proche-petit groupe |
| Type | Mobile |
| Profil de design | à vérifier (aucun profil choisi au figeage ; identité visuelle : décision 31) |
| Objectif (1 phrase) | Caisse mobile pour les buvettes associatives d'événements sportifs : encaisser vite (icônes illustrées, total automatique), sans réseau, avec un bilan détaillé en fin d'événement. |
| Statut | Voir le bloc STATUT en tête de fichier |
| Publié | test fermé depuis le 07/10/2026 (dernière mise à jour le 07/10/2026 ; Play Console, constat du 2026-11-28) |
| Utilisateurs | les responsables, gestionnaires et bénévoles d'une association (un club visé pour l'instant) |
| Dernière mise à jour | 2026-12-16 |

## 2. STACK ET SERVICES

**Frontend :** Flutter — Dart — application Android `fr.lecomptoir.le_comptoir` (version 1.5.0+6 sur `claude/lot-a-tournoi`)
**Backend :** aucun serveur ; Firebase (connexion anonyme et Google, base Firestore, règles d'accès)
**Base de données :** Firestore `(default)`, mode natif, europe-west3 (Francfort, irréversible) ; projet `le-comptoir-60ba8` (n° 522645235489), plan Spark gratuit
**Dépendances accordées :** firebase_core, firebase_auth, cloud_firestore, google_sign_in, image_picker, qr_flutter, mobile_scanner, share_plus, excel, file_picker, archive
**Fichiers hors git** : `lib/firebase_options.dart`, `android/app/google-services.json` (configuration publique Firebase), `android/key.properties` ; clé d'envoi `V:\DEV\keys\le-comptoir-upload.jks`.

**Services** (R84 ; aucun service = écrire « aucun ». Jamais de clé ni de mot de passe ici)

| Service | À quoi il sert | Outil d'accès (ligne de commande, Kinder, Chrome en lecture) | État de connexion (connecté, à connecter, à vérifier) et date |
|---|---|---|---|
| Firebase (base Firestore, stockage de fichiers, règles) | Données partagées entre téléphones de l'association | firebase (ligne de commande) | connecté (PC fixe, 2026-12-12) |
| Google Play Console | Publication sur le Play Store (test fermé) | Kinder | à vérifier (constat du 2026-11-28) |

## 3. ARCHITECTURE

Association → menus et événements → caisses → ventes. L'association est l'entité mère : le même club organise toutes les buvettes de la saison.
- Responsable : crée l'association ; tous les droits ; seul à nommer ou retirer des gestionnaires et à supprimer l'association ; connexion Google.
- Gestionnaire : mêmes droits sauf la gestion des gestionnaires ; connexion Google obligatoire.
- Bénévole : rejoint avec le code de l'association et son prénom, sans compte ; voit uniquement les événements en cours ; ouvre une caisse à son nom et ne corrige que sa caisse.

Code : `lib/` à plat (écrans `ecran_*.dart`, dépôts `depot_*.dart`, logique métier), règles d'accès et leurs tests dans `tests_regles/`. **Modules utilisés :** 23 (plus de plafond, décision 41).

## 4. FONCTIONNALITÉS

**✅ Stables**
- Menus réutilisables (catalogue sans stock, décision 45) : prix, type de produit (composé avec recette, unité, part, litre), provenance, ratios, consommation par personne et par jour.
- Images : modèle intégré ; photo de l'association réduite en vignette et stockée avec le produit.
- Événement : menu associé, modes de paiement autorisés, gymnases et stock propres à l'événement, préparation (stock de départ, prévision), courses en plusieurs validations, report de stock à la clôture.
- Caisse : icônes illustrées, total automatique, monnaie à rendre facultative, sans réseau avec envoi automatique, corrections et annulations tracées (qui, quand, montant).
- Clôture : récapitulatif par caisse, clôture de l'événement quand toutes les caisses sont clôturées, clôture forcée par un gestionnaire identifié avec signalement des ventes manquantes.
- Suivi en direct (gestionnaires) et Bilan (total, par produit, mode de paiement, caisse et jour, heures de pointe, produits les plus et les moins vendus).
- Membres dans les Paramètres, avec statut et note « Qui peut quoi » (décision 71).
- Extraction et modèle (décisions 72 à 74) : modèle Excel, données d'un menu, export d'un tournoi clôturé, comparateur de deux tournois ; glisser vers le bas relit les données (décision 70).

**🚧 En cours** (branche `claude/lot-a-tournoi`, mission en pause)
- Prêt pour le tournoi (décisions 75 à 84) : enregistrement ou partage de chaque fichier, import unique par assistant, ajout d'un produit à un événement, annulation d'un changement de source de la prévision, heure de dernière actualisation, Paramètres et Courses en cartes (A2, A3, A7, A8 en partie ; A9 à faire ; A10 commencée).

**❌ Bugs connus**
- Parcours de test rouges connus (libellés périmés) : section 10.

**🔒 Hors scope**
- Notifications push.
- Prévision automatique des courses qui s'impose : seul un pré-remplissage modifiable existe (décision 42).

## 5. RÈGLES SPÉCIFIQUES AU PROJET

- 5 fichiers .md au plus (limite atteinte avec PLAN_STOCK_COURSES.md) ; aucune dépendance sans l'accord de Kinder.
- Règles d'accès déployées seulement après leurs tests : `firebase deploy --only firestore:rules --project le-comptoir-60ba8`.
- Une requête de règles évalue 1000 expressions au plus : pas de contrôle lourd par ingrédient sans mesurer.
- Les fichiers `lib/*.dart` sont en CRLF.
- Autre poste : copier ou régénérer les fichiers hors git (`flutterfire configure --project le-comptoir-60ba8`) et ajouter l'empreinte SHA-1 du poste dans Firebase, sinon la connexion Google échoue.

## 6. Décisions figées (01/10/2026)
1. L'association est l'entité mère ; un seul code d'accès, celui de
   l'association, régénérable par le responsable.
   Pourquoi : un code par événement obligerait les bénévoles à en
   saisir un nouveau à chaque buvette ; régénérer le code permet
   d'écarter un ancien bénévole.
2. Trois rôles : responsable, gestionnaire, bénévole.
   Pourquoi : si tous les co-admins étaient égaux, l'un d'eux pourrait
   retirer les autres, y compris le créateur.
3. Connexion Google obligatoire pour le responsable et les
   gestionnaires ; bénévoles sans compte (code et prénom).
   Pourquoi : les gestionnaires voient et corrigent tout l'argent, il
   faut les identifier et qu'ils gardent leurs droits en changeant de
   téléphone. Google plutôt que le numéro de téléphone : gratuit, un
   seul bouton, alors que les SMS de connexion sont facturés.
4. Passage bénévole → gestionnaire : nomination par le responsable
   depuis la liste des membres, statut « en attente », pastille « +1 »
   sur l'icône Paramètres du membre, activation par connexion Google
   depuis Paramètres.
5. Une caisse indépendante par téléphone, fonctionnant sans réseau.
   Pourquoi : plusieurs caisses servent à aller plus vite ; les
   buvettes de stade ont souvent un réseau faible ou absent.
6. Envoi automatique des ventes dès que le réseau est disponible ; la
   clôture confirme l'envoi final.
   Pourquoi : les bénévoles restent parfois une heure seulement, les
   gestionnaires doivent suivre en direct.
7. Clôture de l'événement conditionnée à la clôture de toutes les
   caisses, sauf clôture forcée par un gestionnaire identifié.
8. Toute correction ou annulation de vente est tracée.
   Pourquoi : argent associatif, chaque écart doit pouvoir s'expliquer.
9. Pas de service de stockage de fichiers ni de service extérieur
   d'images : les photos sont réduites en vignettes et stockées avec le
   produit.
   Pourquoi : le stockage de fichiers Firebase exige désormais le
   forfait payant.
10. Pas de notification push.
    Pourquoi : l'envoi exige le forfait payant Firebase ; la pastille
    « +1 » suffit.
11. Socle : Mobile Flutter (Flutter + Dart, distribution Android) avec
    Firebase.
    Pourquoi : c'est le socle de Nickel (vérifié le 01/10/2026), dont
    Le Comptoir reprend le système de code d'invitation.
12. Modes de paiement : liste fixe (espèces, carte, chèque, autre).
    Pourquoi : simple pour les bénévoles, suffisant pour une buvette
    (validé le 01/10/2026).
13. À la création d'un événement, les produits et prix du menu sont
    copiés dans l'événement ; modifier le menu ensuite ne change pas un
    événement lancé.
    Pourquoi : les prix d'un week-end en cours ne doivent pas bouger, et
    le bénévole n'a pas accès aux menus (validé le 01/10/2026).
    Exception (05/10/2026) : la gestion peut corriger l'IMAGE (icône, photo) d'un
    produit depuis le détail d'un événement en cours ; nom, prix et stock restent
    figés. Une image changée dans le menu n'atteint donc pas un événement déjà créé.
14. Stock épuisé : la caisse avertit (message fixe, produit marqué
    « Épuisé ») mais ne bloque jamais la vente ; le stock peut passer
    sous zéro.
    Pourquoi : une buvette ne doit pas s'arrêter à cause d'un stock mal
    compté (validé le 02/10/2026).
15. Une caisse par membre et par événement ; les ventes sont enregistrées
    sur le téléphone sans attendre le réseau et envoyées dès son retour ;
    le stock baisse par écritures relatives, donc plusieurs caisses hors
    réseau se cumulent correctement.
16. Un bénévole peut annuler n'importe laquelle de ses ventes (pas
    seulement la dernière), tant que sa caisse est ouverte. La vente
    reste dans la liste, marquée annulée avec qui et quand ; les articles
    reviennent en stock ; corriger = annuler puis ressaisir, les deux
    ventes restent liées. La gestion peut annuler une vente d'une autre
    caisse (sous son propre nom) ; l'écran correspondant arrive avec le
    suivi en direct (étape 11).
    Pourquoi : argent associatif, chaque écart doit pouvoir s'expliquer
    (décision 8) ; validé le 02/10/2026.
17. Clôture de caisse : le bénévole voit son récapitulatif (ventes, total
    par mode de paiement, espèces à remettre, ventes annulées) ; la
    clôture attend que TOUTES ses ventes soient envoyées au serveur puis
    enregistre le récapitulatif. Il peut rouvrir sa caisse (vente
    oubliée) : le récapitulatif est effacé, la réouverture est tracée, il
    se recalcule à la clôture suivante. Une caisse clôturée ne vend plus
    et n'annule plus.
    Pourquoi : « la clôture confirme l'envoi final » (décision 6) ;
    validé le 02/10/2026.
18. Clôture d'événement : par un gestionnaire identifié (Google). Normale
    si toutes les caisses sont clôturées ; sinon forcée, avec son auteur,
    l'heure et le nombre de caisses non clôturées, pour signaler dans le
    bilan que des ventes peuvent manquer. L'événement clôturé est figé et
    disparaît pour les bénévoles.
19. Gestionnaires : le responsable nomme un bénévole depuis la liste des
    membres (statut « gestionnaire en attente », pastille « +1 » sur
    Paramètres) ; le membre active LUI-MÊME son statut en se connectant
    avec Google depuis Paramètres ; en attente, il garde les droits d'un
    bénévole. Seul le responsable nomme et retire ; un gestionnaire ne
    gère pas les gestionnaires. Retirer = redevient bénévole.
    Pourquoi : décisions 2 à 4 ; validé le 02/10/2026.
20. Suivi en direct (responsable et gestionnaires, sur l'événement) :
    total et nombre de ventes, quantités vendues et stock restant par
    produit, et pour chaque caisse son état, ses ventes, son total et sa
    dernière vente ; mise à jour automatique. Une caisse ouverte sans
    activité depuis 60 minutes (pas moins) est signalée « silencieuse ».
    La gestion ouvre une caisse et peut annuler une de ses ventes, sous
    son nom (pas de « corriger », réservé à l'auteur de la caisse).
    Pourquoi : suivre les ventes pendant l'événement ; seuil de 60 min
    validé le 02/10/2026.
21. Bilan (gestion, depuis l'événement, pendant ou après) : total et
    nombre de ventes ; détail par produit (quantité, montant, stock),
    produits les plus et les moins vendus ; par mode de paiement, par
    caisse et par jour ; heures de pointe par tranche d'une heure (les 3
    plus chargées) ; ventes annulées listées à part avec leur trace. Les
    chiffres portent sur les ventes non annulées. Provisoire tant que
    l'événement est en cours, définitif une fois clôturé ; une clôture
    forcée est annoncée en toutes lettres (auteur, heure, caisses non
    clôturées, « des ventes peuvent manquer »).
    Pourquoi : spécification (section 4) ; tranches d'une heure validées
    le 02/10/2026.
22. Images des produits : 14 icônes modèles intégrées à l'application
    (liste fixe, la même dans l'application et dans les règles d'accès)
    et, en option, une photo choisie dans la galerie ou prise avec
    l'appareil, réduite à 96 px par le système et stockée avec le produit
    (30 Ko maximum), sans service de fichiers ni d'images extérieur
    (décision 9). L'événement copie l'image avec le produit : la caisse
    l'affiche même sans réseau. Seule la gestion modifie les images.
    Menu type : proposé à la création d'un menu, lu dans
    `assets/menu_type.json` (13 produits avec types, recettes et logos : voir PLAN_STOCK_COURSES.md, étape 2) : pour
    le remplacer par le vôtre, on modifie ce seul fichier.
    Dépendance ajoutée sur accord : image_picker (réduction incluse, pas de
    second module).
23. Paramètres du responsable : nom de l'association, code d'accès avec
    « Changer le code » (déplacé ici depuis l'écran principal), liste des
    membres avec « Retirer de l'association », et « Supprimer l'association ».
    Retirer un membre ne l'empêche pas de revenir avec le code d'accès : il
    faut aussi changer le code (l'écran le rappelle). Ses ventes passées
    restent dans les bilans. Supprimer : le responsable doit retaper le nom ;
    tout est effacé (menus, événements, caisses, ventes, membres, code) et
    chaque téléphone revient à l'écran d'accueil ; en deux temps (l'association
    est d'abord marquée « en cours de suppression », ce qui autorise les règles
    à effacer le reste) ; reprenable si interrompue. Hors de ce cas, une vente
    ne se supprime jamais. Validé le 03/10/2026.
24. Une caisse ne s'ouvre QUE depuis un événement (plus de bouton « Ouvrir la
    caisse » sur l'écran de l'association ni sur l'écran d'erreur). L'état
    d'un événement est visible partout : pastille « En cours » (verte) ou
    « Clôturé » (grise) dans la liste et dans le détail ; les événements en
    cours sont affichés en premier. Demandé par Kinder le 03/10/2026.
25-30. Chantier « plusieurs gymnases par événement » (validé le 03/10/2026,
    détail, missions M1 à M6 et suivi dans PLAN_GYMNASES.md, décisions G1 à
    G6) : 25 = plusieurs gymnases par événement ; 26 = même menu, stock
    distinct par gymnase ; 27 = une caisse par (membre, gymnase), jamais deux
    caisses ouvertes, changement de gymnase après clôture ; 28 = suivi et
    bilan en vue distincte ou commune ; 29 = gestionnaires rattachés à un ou
    plusieurs gymnases ; 30 = QR code par gymnase (code d'accès inchangé).
    M1 (socle), M2 (gymnases, choix à l'ouverture), M3 (gestionnaires rattachés) faites le 03/10/2026, M4 (vue distincte/commune) et M5 (QR code, dépendances qr_flutter et mobile_scanner ajoutées) et M6 (recette multi-gymnases) le 04/10/2026 : chantier terminé, il reste la recette de Kinder (RECETTE.md). Précision de la confirmation 4 (M3) : l'événement ne se clôture que par le responsable ou un gestionnaire rattaché à tous les gymnases ; 8 gymnases au maximum par événement.
    Confirmations de démarrage (Kinder, 03/10/2026) : (1) limite de modules
    relevée de 20 à 24 ; (2) dépendances qr_flutter et mobile_scanner accordées
    (à ajouter à la mission M5 seulement) ; (3) pas de reprise des anciens
    événements : Kinder supprime ses associations d'essai, l'application affiche
    un message clair devant un ancien événement ; (4) clôture de l'événement
    inchangée : tout gestionnaire identifié peut clôturer (décision 18).

31. Identité visuelle (palette validée par Kinder le 04/10/2026, « Anthracite & pigments » ; pétrole remplacé par framboise cassée le même jour) :
    couleur dominante anthracite #2F343C (barres de titre, action principale) sur fond de lin
    #F4EFE6 ; couleurs d'action « cassées », une par sens : prune #6C4F86 (gérer), framboise cassée #A04467
    (analyser), sauge #5A7D4F (réussir), ocre #9A670F (attention), brique #A8433A (danger, toujours
    en contour fin) ; sable parquet #D9B06F en touche chaude. Pas de mode sombre. Familles de
    produits teintées sur les 14 icônes existantes. Police Roboto (aucune dépendance), zones
    d'appui 48 px minimum, boutons d'encaissement 56 px, cartes arrondies à 16, boutons à 14.
    Composants regroupés dans UN module de thème. Le fonctionnement, les données et les règles
    d'accès ne changent pas. Logo : à venir (brief confié à une autre IA, Kinder rapporte ses
    propositions) ; l'icône et l'écran de démarrage attendent le logo. Maquettes et palette
    complète : audit_front/proposition/index.html.

32. Logo et icône (05/10/2026) : Kinder a retenu la piste A, « auvent et tasse » (auvent rayé lin et sable au-dessus d'une tasse posée sur un plan de comptoir sable, sur fond anthracite). Sources dans `audit_front/proposition/logo/` ; `fabriquer_icones.py` régénère les icônes Android (adaptative + anciennes), l'écran de démarrage et `play_store/icone_512.png`. Pas d'icône thématique Android 13 (non vérifiée).

33. Chantier « Stock et courses » (figé le 27/10/2026, cahier des charges d'une IA de l'association comparé à l'existant ; détail des étapes, modèle de données et registre du cahier des charges dans PLAN_STOCK_COURSES.md). Trois modules distincts : Menu, Caisse, Courses.
34. Droits sur le stock : le bénévole garde sa caisse classique et ajoute des parts (gâteau sucré, gâteau salé, salade) au stock de son gymnase ; il ne voit pas le stock complet et ne le modifie pas. Le responsable et les gestionnaires voient et modifient le stock de leurs gymnases.
    Pourquoi : le bénévole apporte les gâteaux ; la gestion tient les chiffres. Précise la décision 3 et reste dans les gymnases rattachés (décision 29).
35. Rupture de stock : la vente n'est jamais bloquée (confirme la décision 14) ; en plus du message « Épuisé », le produit change de couleur en caisse.
36. Types de produit : composé (recette : quantités nécessaires pour UN produit, fractions permises, ex. 1/4 de tranche), à l'unité (fruit, barre), à la part (gâteaux, salade), au litre (café et sodas : litres achetés, ratio litres -> verres vendus ; chaque soda est un produit distinct). Chaque produit du menu a un type et un stock réglable.
37. Modèle générique : remplace le simple menu type (décision 22). L'association l'utilise tel quel, le modifie, le copie ou crée un menu de zéro. Il est construit à partir de la carte de buvette de Kinder (café, thé, tarte, flan, croque-monsieur, barre chocolatée, fruits, salade, soda, crêpes ; logos sans fond fournis). Dans le modèle, les gâteaux et la salade sont « apportés par les bénévoles » donc hors courses ; l'association peut les intégrer aux courses.
38. Module Courses : lancé avant ou pendant l'événement. On choisit les produits du menu de l'événement à acheter et la quantité de produits finaux voulue ; pour un produit composé, l'application calcule les ingrédients (« ce qu'il reste » est une saisie facultative qui réduit les quantités à acheter). À la validation, on saisit les quantités réellement achetées ; calcul inverse : le stock gagne ce que permet l'ingrédient LIMITANT (ex. gruyère pour 80 croques = +80). Les courses ajoutent au stock, n'en retirent rien. Les ingrédients n'ont pas de stock : les restes ne sont suivis que par la saisie « ce qu'il reste ». Le coût TOTAL des courses est saisi (pas de prix par élément) et déduit au bilan. Pas de marge, pas de lots, pas de coût moyen.
39. Stock bas : il ne concerne que les produits finaux, jamais les ingrédients. Il se déclenche à 10 % du DERNIER total de stock enregistré (si le stock est modifié le samedi soir, ce total devient la référence). Les produits sous le seuil s'affichent et sont suggérés aux courses suivantes.
40. Écartés pour l'instant : transferts entre gymnases (à la main : -10 puis +10), prix d'achat par élément, prévision automatique NON modifiable (voir décision 42), cartes prépayées, terminal bancaire (Monetico, en dernier). Export du bilan : fichier CSV qui s'ouvre dans Excel (pas de vrai .xlsx, qui ajouterait une dépendance) ; bilan de clôture conservé. Remise du fichier sur Android : dépendance éventuelle à demander le moment venu.
41. Plafond de modules supprimé (remplace la limite de 24). Documentation : 5 fichiers .md max inchangé.
    Exigences issues de la revue d'équipe Hermès (27/10/2026) : (a) la vente et la baisse de stock sont écrites dans UN MÊME lot (aujourd'hui deux écritures séparées) ; (b) mesurer les lectures du suivi en direct (quota gratuit 50 000/jour) avant de passer à 8 gymnases ; l'estimation d'écritures (environ 11 000/jour pour 3 gymnases et 6 caisses, quota 20 000) tient. L'identifiant unique de vente existe déjà.

42. Pré-remplissage des quantités de courses (27/10/2026, modifie la décision 40) : à la création d'un événement, la gestion règle le nombre de personnes par gymnase et le nombre de jours (2 par défaut). Chaque produit du menu porte une consommation par personne et par jour, modifiable (exemple de départ pour 80 personnes par gymnase : 2 croque-monsieur, 1 boisson, 1 part de gâteau, 1 fruit ou barre, 2 cafés). Le module Courses PRÉ-REMPLIT avec ces réglages les quantités de produits finaux ; la gestion garde la main et modifie chaque chiffre. Estimations de départ du modèle, à corriger par l'association : croque = 2 tranches de pain de mie, 1/4 de tranche de jambon, 25 g de gruyère ; café = 1 litre pour 8 verres. Aucune quantité n'est imposée : rien ne se commande ni ne s'achète sans validation.
43. Liste de courses de l'an dernier et modèle (28/10/2026, Kinder) : (a) le matériel d'organisation (liquide vaisselle, sopalin, papier toilette, torchons, ruban) n'est PAS dans le modèle de menu ; à la création d'une liste de courses on ajoute à la main des lignes libres (nom, quantité) pour garder une trace centralisée de tout ce qui s'achète. (b) Le modèle est complété : buche de chèvre et tartiflette (recettes alternatives au croque-monsieur) ; les bonbons sont offerts (gratuits, un petit plus) ; le Nutella et le sucre servent aux crêpes sans estimation de quantité (trop aléatoire). (c) Dans le stock, on peut signaler qu'un pot ou paquet est vide (signal « vide », sans quantité). Les valeurs d'exemple du croque restent à recaler : la liste de l'an dernier (1000 tranches de pain, 160 de jambon, 3 kg de gruyère) suggère environ 6 g de gruyère par croque, et non 25 g. Estimation retenue pour le modèle (Claude, faute de chiffres de vente, modifiable par l'association) : environ 400 croques l'an dernier, donc 2 tranches de pain de mie, 1/3 de tranche de jambon, 7 g de gruyère par croque.

44. Limite acceptée sur le stock (29/10/2026, Kinder, après la vérification indépendante du chantier « Stock et courses ») : un bénévole dont la caisse est ouverte peut techniquement, en contournant l'application, modifier la quantité de n'importe quel produit de son gymnase, car la règle de la vente et de l'annulation ne distingue pas une vente d'une correction. Accepté : le bénévole est un membre de confiance, l'application ne lui offre pas cette action, et un durcissement compliquerait la vente sans réseau. Seul l'ajout de parts est borné par le serveur (produit « part », 1 à 1000, quantité et total de référence ensemble). Précise les décisions 34 et 43.

45. Menu et événement (29/10/2026, Kinder, après son test ; modifie les décisions 36 et 37) : le menu est le catalogue de ce qu'on propose, SANS stock. Chaque produit y porte son type, sa provenance (acheté par l'association, ou apporté par les bénévoles donc hors courses sauf ajout à la main) et ses ratios de conversion par catégorie (1 gâteau = n parts, 1 litre = n verres, 1 croque = n composants). Le stock appartient à l'ÉVÉNEMENT, par gymnase, et se gère dans l'onglet « Gymnases et stock ».
46. Prévision et consommation réelle (29/10/2026, modifie la décision 42) : deux notions distinctes. La PRÉVISION (personnes, durée, consommation par catégorie, réglable) sert à estimer les besoins. La CONSOMMATION RÉELLE se mesure pendant l'événement à partir des ventes, à un instant donné. Au lancement des courses, l'application connaît le consommé et le reste, demande la durée à couvrir (demi-journée, jour complet ou plus) et propose une estimation modifiable ; rien ne s'achète sans validation.
47. Courses (29/10/2026, précise les décisions 33 et 38) : le module Courses reste distinct ; on y accède depuis « Gymnases et stock », qui lui fournit consommé et reste des produits finaux. Les INGRÉDIENTS restent sans stock (décision 38 inchangée) : signal « vide » et saisie facultative « ce qu'il reste » seulement.
48. Fin d'événement et report de stock (29/10/2026, remplace la limite « pas de reprise » de la décision 40) : à la clôture, la gestion choisit les produits conservables (ex. soda, café), donne la quantité restante de chacun, l'application la fait confirmer ou modifier. Ces restes sont repris dans le stock de l'événement suivant. Chantier traité en dernier.
49. Cohérence visuelle (29/10/2026) : l'onglet « Gymnases et stock » et le module Courses suivent l'identité visuelle de la décision 31, comme le reste de l'application.
50. Recalage du modèle sur l'Excel de l'an passé (30/10/2026, Kinder : « on recale par rapport à ce qu'on a », pas de ventes réelles disponibles, seulement achats 2024-2025 et tarifs 2024) : modèle de 27 produits (3 croques à 1 € dont la tartiflette en variante, boissons à 4 verres de 25 cl par litre, bière, barres, fruit, 7 produits apportés : tarte, flan, gâteau salé (quiche), salade, 3 petites crêpes, sucette, chocolat chaud). Consommations déduites des achats 2025 pour environ 300 personnes-jours (croques 1,7 au total, café 1,3 estimation Excel). Un bénévole ajoute du stock à tout produit de type « part » OU « apporté » (précise la décision 34). Prix à confirmer avec l'affiche de la buvette.
51. Report de stock à la clôture (B5, 30/10/2026, accord de Kinder « figer et coder » ; met en œuvre la décision 48) : à la clôture, une feuille propose les produits qui ont encore du stock, rien de coché d'avance ; la gestion coche, corrige la quantité (litres pour un produit au litre, stockés en verres) et garde. Les restes sont écrits avec la clôture (tout ou rien) dans `associations/{a}/restes`. À la création de l'événement suivant, chaque gymnase de même nom reprend le stock des produits de même nom (sans casse ni accents), le total de référence suit, et le reste est effacé : un report ne sert qu'une fois. Ce qui ne correspond pas attend. Qui : responsable ou gestionnaire rattaché à tous les gymnases (comme la clôture). Hors périmètre : ingrédients (décision 38), choix manuel du gymnase.
52. Tri du cahier des charges du bénévole (30/10/2026, validé par Kinder ; le PDF est le même que celui du 27/10, repris après B5 ; registre détaillé en section 6 de PLAN_STOCK_COURSES.md). RETENU, mission C1 (à cadrer après B6) : (a) courses validables en plusieurs fois, chaque validation ajoutant au stock et au coût, la liste restant protégée contre un double comptage ; les statuts par ligne (à acheter, partiel, reçu, annulé) sont mis de côté ; (b) partage de la liste de courses en texte ou CSV par la feuille de partage existante, sans nouvelle dépendance. ADAPTÉ : vente jamais bloquée, transferts à la main, inventaire = réglage du stock, marge = coût total et résultat, ingrédients calculés à l'achat, sucré/salé = produits distincts. MIS DE CÔTÉ : pertes et consommations internes, état « inconnu » gris, valeur du stock restant et marges par produit, filtres et bilan par catégorie, sauvegardes (l'export CSV en tient lieu), cartes prépayées. PARQUÉ : Monetico. À faire plus tard : rendre compte au bénévole des choix faits par rapport à son PDF.

53. Chantier « Préparer l'événement » (06/11/2026, validé par Kinder ; intègre ses retours du 01/11/2026 R2 à R5, R1 « rupture en rouge » étant déjà fait par l'étape 4 ; détail et plan dans PLAN_STOCK_COURSES.md, section 13). Un onglet « Préparation » dans l'événement mène trois étapes dans l'ordre : stock de départ, prévision, courses. La création de l'événement reste légère (nom, date, menu, gymnases, modes de paiement). « Gymnases et stocks » reste l'écran du « pendant ».
    Pourquoi : un fil unique du « avant » jusqu'aux achats ; les réglages dispersés (personnes dans Courses, stock dans Gymnases) n'étaient pas compris.
54. Stock de départ : produits finis seulement, par gymnase ; saisi à la main, ou pré-rempli par les restes gardés à la clôture précédente (décision 51), toujours corrigeable. Les ingrédients restent sans stock (décision 38 inchangée) et gardent la saisie « ce qu'il reste ».
    Pourquoi : un stock d'ingrédients reprendrait tout le calcul des courses et de la caisse.
55. Personnes attendues (par gymnase) et durée (par événement) se règlent dans la Préparation ; le module Courses les lit sans les régler (précise les décisions 42 et 46).
56. Prévision : un seul calcul, la consommation par personne et par jour de chaque produit, propre à l'événement. Trois sources : le menu (par défaut), un événement passé clôturé choisi par la gestion (ventes non annulées ÷ personnes ÷ jours, produit retrouvé par son nom), l'historique importé par Excel. Un produit absent de la source garde la valeur du menu. Chaque chiffre reste modifiable dans l'événement sans toucher au menu ; la source de chaque chiffre est affichée.
    Pourquoi : la logique des courses ne change pas, seule l'origine du chiffre change (retour R3 et R4).
57. Modèle Excel : un vrai classeur `.xlsx` à quatre feuilles (Menu, Stock de départ, Historique, Courses), téléchargeable vide ou rempli avec les données de l'association, et importable. L'export complet du tournoi produit ce même classeur, bilan compris, et REMPLACE l'export CSV (modifie la décision 40). L'historique importé sert de référence de consommation : il ne crée aucune vente, pour ne pas fausser les bilans. Dépendances accordées par Kinder le 06/11/2026 : lecture et écriture d'un fichier Excel, choix d'un fichier sur le téléphone.
    Pourquoi : un seul format à l'aller et au retour, pour que toute association puisse reprendre ses propres chiffres (retour R5).
58. Excel de l'an passé de Kinder : recopié une fois par Claude Code dans le modèle, puis importé par Kinder dans l'application (premier « événement passé » ; teste l'import en conditions réelles). Fichier à déposer par Kinder dans le dossier du projet.
59. Apports nommés (retour R2) : un bénévole ajoute un apport (ce que c'est, ex. « quiche », et son nombre de parts) dans un produit-catégorie (ex. « Gâteau salé ») ; la caisse vend la catégorie ; le bilan liste les apports (qui, quoi, combien de parts). Précise les décisions 34 et 50.
    Hors du chantier : le bloc matériel (chantier suivant), Monetico, les points ouverts de la section 7.
60. État « En préparation » (06/11/2026, validé par Kinder ; précise les décisions 18 et 24) : un événement naît « En préparation » ; seule la gestion le voit ; aucune caisse ne s'y ouvre. « Ouvrir l'événement » (responsable ou gestionnaire rattaché à tous les gymnases, comme la clôture) le passe « En cours » : les bénévoles le voient alors. Les événements créés avant ce changement restent « En cours ».
    Pourquoi : préparer un tournoi des jours à l'avance sans que les bénévoles le voient ni puissent y encaisser.

61. Chantier « Ergonomie de la gestion » (07/11/2026, validé par Kinder après l'audit des écrans sur émulateur : captures dans `audit_front/ergonomie/avant/`, maquette https://claude.ai/artifact/Nq98zwiUFctzRs43fcaa4S, classeur prototype `audit_front/ergonomie/classeur_propose.xlsx` ; plan dans PLAN_STOCK_COURSES.md section 14). Périmètre : l'écran de l'événement, le stock de départ, les personnes et la durée, la prévision, les courses, le stock pendant le tournoi, le menu et le classeur Excel. Hors périmètre : la caisse des bénévoles, le bilan (inchangé, rangé dans « Après ») et toutes les règles de calcul. Reprend les missions parquées (d) et (e) du front pour ces écrans.
    Pourquoi : la caisse est testée ; changer à la fois l'organisation et les calculs rendrait les défauts impossibles à démêler.
62. L'événement est un tableau de bord en trois temps : Avant (liste de tâches avec avancement : stock de départ, personnes et durée, prévision, courses, et une case « Matériel » réservée au bloc suivant ; bouton « Ouvrir le tournoi aux bénévoles »), Pendant (chiffres du jour, produits à surveiller avec une action, accès au stock, aux courses d'appoint, aux caisses en direct et au bilan provisoire), Après (clôture, report des restes, bilan, export Excel). Le temps affiché d'emblée suit l'état de l'événement. Chaque tâche a son propre écran court ; plus de page unique interminable.
    Pourquoi : l'utilisateur doit voir d'un coup d'œil où il en est du tournoi et ce qu'il reste à faire.
63. Familles de produits : liste fixe de six familles, dans cet ordre partout (application et Excel) : Croques, Boissons chaudes, Boissons fraîches, Snacks et fruits, Fait maison, Autre. Chaque produit en a une (le modèle les remplit) ; un produit sans famille va dans « Autre ». Les listes de produits sont regroupées par famille, repliables, avec un compteur.
    Pourquoi : un ordre unique et stable ; des familles libres viendront si un club le demande.
64. Rayons des courses : liste fixe de six rayons : Boulangerie, Frais et crèmerie, Boissons, Épicerie, Entretien et matériel, Autre. Chaque ingrédient d'une recette, chaque produit acheté tel quel et chaque ligne libre a son rayon (le modèle les remplit). La liste « À acheter » est rangée par rayon.
    Pourquoi : la liste doit servir dans le magasin ; « Entretien et matériel » prépare le bloc suivant.
65. Cases cochées en magasin : enregistrées avec la liste de courses et partagées entre les téléphones de la gestion (deux personnes peuvent faire les courses en même temps). Elles ne changent ni le stock ni le coût : seule la saisie des achats le fait, comme aujourd'hui.
66. Classeur Excel : les recettes passent dans une feuille « Recettes » (un ingrédient par ligne, avec son rayon) ; colonnes Famille (Menu) et Rayon ; feuille « Accueil » qui explique l'usage ; mise en forme aux couleurs de l'application (bandeau, cases blanches à remplir, cases beiges calculées) ; listes déroulantes (type, provenance, famille, unité, rayon) ; en-têtes figés ; l'Historique calcule lui-même la consommation par personne et par jour. Les classeurs à l'ancien format restent importables. Précise la décision 57.
    Pourquoi : le classeur doit être aussi clair que l'application, et un classeur déjà rempli ne doit jamais devenir inutilisable.
67. Icônes : les icônes fausses sont corrigées (barres de céréales, bonbons). Un produit sans icône juste montre une pastille à la couleur de sa famille avec ses initiales.
    Pourquoi : une mauvaise image trompe davantage qu'une absence d'image.
    Ordre : ce chantier démarre après la clôture de la mission « Préparer l'événement » (test, capture et fusion par Kinder) ; le bloc « matériel » vient ensuite, dans la case réservée.

68. Mission « Retours du terrain » (11/11/2026, validée par Kinder après l'usage réel d'une caisse sur deux téléphones ; plan F1 à F7 dans PLAN_STOCK_COURSES.md section 15). Quatre retours : message de stock qui reste affiché, membres absents des Paramètres, pas d'actualisation entre deux téléphones, pas d'endroit unique pour les extractions et le modèle. Elle démarre après la clôture de la mission « Ergonomie de la gestion » (une mission active par projet).
69. Avertissement de stock en caisse : il suit le contenu du ticket. Il reste affiché tant qu'un produit du ticket atteint ou dépasse son stock, et disparaît dès que la ligne est retirée ou ramenée sous le stock. La vente n'est jamais bloquée (décisions 14 et 35 inchangées).
70. Actualisation : les écrans restent en direct. D'abord reproduire sur deux téléphones le défaut vu par Kinder et en corriger la cause ; ensuite « glisser vers le bas pour actualiser » sur les écrans principaux (association, événement, caisses en direct, stock, bilan), qui relit les données sur le serveur.
    Pourquoi : un bouton seul masquerait un vrai défaut de mise à jour en direct.
71. Membres et droits : une seule liste des membres, dans les Paramètres, visible par le responsable et les gestionnaires (elle quitte le bas de l'écran de l'association) ; chaque ligne porte les actions permises (nommer, retirer le statut de gestionnaire, retirer de l'association). Retirer un membre et gérer les gestionnaires restent réservés au responsable (décisions 19 et 23 inchangées, confirmé par Kinder le 11/11/2026). Une note « Qui peut quoi » résume les droits des trois rôles.
72. Écran « Extraction et modèle » (gestion, depuis l'écran de l'association, à côté de « Menus ») : quatre cartes : modèle vierge, données de l'association (menu choisi, composition, prévision), export d'un tournoi clôturé, comparateur d'événements. Chaque export garde les droits d'aujourd'hui (un gestionnaire limité ne voit que ses gymnases). Les accès actuels (bouton Excel de l'onglet Avant, export de l'onglet Après) restent.
73. Modèle générique : construit sur les chiffres réels de l'association de Kinder (décision 50), mais sans aucune marque ni nom de club ; chaque feuille a un exemple rempli et une explication ; il se réimporte sans erreur. Seuls les nouveaux menus créés depuis le modèle sont concernés ; les menus et événements existants ne changent pas.
74. Comparateur d'événements : deux tournois clôturés choisis par la gestion, côte à côte : personnes, jours, ventes, total, coût des courses, résultat, puis par produit (retrouvé par son nom, comme la décision 56) les quantités vendues et la consommation par personne et par jour, avec l'écart. Export en Excel aux couleurs de l'application. Aucune nouvelle dépendance.

75. Mission « Prêt pour le tournoi » (11/11/2026, validée par Kinder avant le tournoi du week-end ; plan T1 à T9 dans PLAN_STOCK_COURSES.md section 16). Huit retours : partage au lieu de téléchargement, classeur du club pour l'association test, Paramètres ni rangés ni unifiés, pas de retour en arrière après une source de prévision, page Courses non rangée, pas d'ajout de produit depuis « Produits et images », heure de la dernière actualisation, import dispersé. Elle passe devant la mission « Banc d'essai ». Écart à la méthode assumé par Kinder : le banc d'essai (R35) n'est pas construit dans cette mission ; le test complet de clôture se fait avec la suite actuelle (`tests_regles/lancer_integration.ps1`).
    Pourquoi : le tournoi a lieu ce week-end ; construire le banc retarderait la version.
76. Fichiers : chaque fichier produit par l'application (modèle, données de l'association, export d'un tournoi, comparateur, classeur de l'événement, liste de courses) propose « Enregistrer sur le téléphone » (l'utilisateur choisit le dossier, par exemple Téléchargements) et « Partager ». Aucune nouvelle dépendance (l'outil de choix de fichier déjà accordé sait enregistrer).
77. Import unique (modifie la décision 72 pour l'import seulement) : on n'importe plus que par un assistant dans « Extraction et modèle ». Point de départ : le modèle générique (données de base) ou un classeur de l'association. Étapes : menu (nouveau menu créé, ou menu existant de même nom repris tel quel ; les menus existants ne changent jamais), anciens tournois (références de prévision de l'association), puis, au choix, un tournoi en préparation dont le stock de départ et la prévision sont remplis d'après le classeur ; résumé de tout ce qui sera écrit AVANT l'écriture. « Importer un menu » (Menus) et « Importer un classeur » (événement) renvoient vers l'assistant. Les téléchargements restent aussi depuis l'événement. La feuille Courses n'est pas importée (les courses se calculent).
    Pourquoi : un seul chemin, et la suite déjà pré-remplie.
78. Ajout d'un produit à un événement (modifie la décision 13) : la gestion peut AJOUTER un produit à un événement en préparation ou en cours, depuis « Produits et images » ; il est aussi ajouté au menu d'origine et suit tout le fil (stock de départ, prévision, courses, caisse). Le nom et le prix d'un produit déjà dans l'événement restent figés.
    Pourquoi : un produit oublié ou arrivé au dernier moment ne doit pas obliger à recréer le tournoi ; les prix déjà affichés ne bougent pas.
79. Retours en arrière et repères : (a) prévision : « Annuler ce changement » remet exactement les chiffres d'avant le dernier changement de source, corrections à la main comprises ; « Revenir au menu » reste ; (b) sous le titre de chaque écran actualisable (décision 70), une ligne « Actualisé le JJ/MM à HH:MM », mise à jour à chaque actualisation réussie ; (c) Paramètres en cartes (Mon compte, Association et code, Membres, Qui peut quoi repliable, Zone dangereuse), chaque membre avec un badge de statut et « Changer le statut » (bénévole, gestionnaire, retirer) pour le responsable ; les droits des décisions 19, 23 et 71 ne changent pas ; (d) page Courses en cartes, bandeau résumé, rayons repliables, actions fixées en bas ; aucun calcul ne change.

80. QR code de l'association (validée par Kinder le 12/11/2026) : affiché dans Paramètres › carte « Association et code », pour la gestion seulement (responsable et gestionnaires). Il contient le code de l'association ; le scanner fait entrer comme bénévole, exactement comme le code tapé. Les droits des décisions 19 et 23 ne changent pas.
81. Badges de rôle (complète 79 c ; validée le 12/11/2026) : une couleur par rôle (responsable, gestionnaire, gestionnaire en attente, bénévole), prise dans la palette de la décision 31 ; « Qui peut quoi » = une carte par rôle (badge + liste à puces de ce qu'il peut et ne peut pas faire) ; les mêmes badges partout où un rôle s'affiche.
82. Courses (complète 79 d ; validée le 12/11/2026) : (a) « Il reste » s'affiche « En stock : n [unité] » avec un bouton « Modifier » qui ouvre la saisie (les restes d'ingrédients ne se saisissent que là tant que le point 6 du lot B n'est pas fait) ; (b) cocher un article = « dans le panier » : réversible, partagé entre téléphones, sans effet sur le stock ; seul « Valider les courses (n / m cochés) », en bas, met le stock à jour avec les quantités et prix réels ; (c) le bloc « Quantités par produit » quitte les Courses pour la Préparation, à côté de la prévision, sous le titre « Ce qu'on prévoit de vendre ». Aucun calcul ne change.
83. Unités affichées (validée le 12/11/2026) : à côté de chaque quantité de stock (Stock de départ, Gymnases et stock, caisse, Courses, Bilan), l'unité d'achat et, s'il y en a une, l'unité de vente : « 3 bouteilles · 24 verres », « 2 gâteaux · 16 parts ». Affichage seul, aucun calcul ne change.
84. Classeur du club (précise 77, remplace la réponse T3 du 11/11/2026 ; validée le 12/11/2026) : le classeur porte le menu (produits, prix, type, mesures, rayon, consommation) et les recettes ; à l'import, un menu de même nom déjà présent est repris tel quel, sans doublon ni modification.
85. Version 1.6.0 et garde-fou (validée par Kinder le 12/11/2026) : la 1.5.0 (lot A) reste la version du tournoi du week-end. Les points 4, 6 et 8 de la note « Clôture du tournoi » et la simulation complète forment la version 1.6.0 (mission « Calcul du club »). Elle ne sert ce week-end que pour ce que Kinder décide de prendre, au vu de la simulation ; sans son choix, la 1.5.0 reste installée.
86. Calcul du club (point 4 ; validée par Kinder le 12/11/2026) : la prévision suit la méthode du classeur d'origine du club : repas d'un gymnase pour un jour (joueuses et accompagnateurs, bénévoles et famille, spectateurs ; midi et soir) × pourcentage du groupe ce jour × part du produit dans son groupe ce jour. Dans l'esprit et le design de l'application : cartes, vocabulaire et palette du lot A, pourcentages pré-remplis par l'import, rien ne recopie l'allure des feuilles Excel.
87. Événements existants (validée par Kinder le 12/11/2026) : le calcul du club s'applique à un événement dès que ses repas sont détaillés jour par jour ; sinon l'ancien calcul (personnes × jours × consommation) reste, sans aucun changement de ses données. Aucune reprise automatique des événements existants.
88. Groupes de consommation (validée par Kinder le 12/11/2026) : les groupes du club (Plat, Dessert + 4 h, Fruit, Barres, Boissons froides, Bière, Boissons chaudes…) vivent dans la Prévision de l'événement, pas dans le menu (le menu et ses familles ne changent pas). Une carte par groupe : pourcentage de chaque jour, produits avec leur part de chaque jour (le classeur d'origine fait varier les parts d'un jour à l'autre), contrôle « 100 % ». Sources comme la prévision : classeur, événement passé, à la main.
89. Stock des ingrédients en Préparation (point 6 ; validée par Kinder le 12/11/2026) : la carte « Stock de départ » de la Préparation gagne une partie « Ingrédients et emballages » ; c'est le même chiffre que « En stock » de la page Courses (décision 82), pour tout l'événement. Aucun calcul ne change : produits finis et ingrédients en stock sont déjà déduits des courses.
90. Page de l'article (point 8 ; validée par Kinder le 12/11/2026) : la boîte de dialogue de l'article devient une page en cinq cartes (Identité, Mesure, Composition, Provenance et rayon, Consommation habituelle), « Enregistrer » principal, « Supprimer » en brique avec confirmation. Aucun nouveau « rebond » : la comparaison « réel contre prévu » dans le Bilan est remise après le tournoi.
91. Classeur du club, feuilles Repas et Groupes (validée par Kinder le 12/11/2026) : le modèle et le classeur du club gagnent deux feuilles, « Repas » (par gymnase et par jour, les trois catégories, midi et soir, des nombres seulement) et « Groupes » (pourcentage par jour, produits et parts par jour). Le classeur du club est rempli par Claude Code d'après le classeur d'origine, sans aucun nom ; l'application ne lit pas le classeur d'origine tel quel. L'assistant d'import (décision 77) lit ces feuilles.
92. Simulation complète (validée par Kinder le 12/11/2026) : un parcours sur émulateur, tournoi à 2 gymnases et 2 jours sur les chiffres de l'an dernier, avec quatre preuves : (1) quantités prévues égales à celles du classeur d'origine, par produit, gymnase et jour (la preuve qui décide pour le week-end) ; (2) stock de départ en produits finis et en ingrédients, deux séries de courses cochées puis validées ; (3) ventes générées sur 4 caisses et 2 jours ; (4) bilan exact au centime. Sans le test des deux associations (point 2, après le tournoi).

## 7. FICHIERS DE DOCUMENTATION

| Fichier | Statut | Note |
|---|---|---|
| PROJET_CONTEXTE.md | ✅ Obligatoire | cette fiche, seule à faire foi (la copie `Le_Comptoir_calcul_club` renvoie ici) |
| CHANGELOG.md | ✅ Obligatoire | historique, dont le détail retiré de la fiche le 2026-12-16 |
| PLAN_STOCK_COURSES.md | ✅ | plans et suivi des missions depuis le 27/10/2026 (sections 17 à 19 : Clôture du tournoi, lot A, Calcul du club) |
| PLAN_GYMNASES.md | ✅ | plan du chantier gymnases (M1 à M6) |
| RECETTE.md | ✅ | test unique de Kinder sur téléphones |

Pas de CLAUDE.md propre au projet : à vérifier. Maximum 5 fichiers .md : limite atteinte.

## 8. SESSION EN COURS

**Graphify :** ☐ GRAPH_REPORT.md lu | ☐ Absent → signalé et `/graphify` proposé, Kinder décide (R28)
**Objectif de la session :**
**Fichiers concernés :**
**Hors scope cette session :**
**Résultat fin de session :**
**Graphe mis à jour :** ☐ Oui (`graphify . --update`) | ☐ Non (aucun fichier modifié)

## 9. BACKLOG

> Ordre repris de la REPRISE du 2026-12-12 (lot A d'abord, puis les missions en attente dans leur numéro d'origine) ; à revoir par Kinder à la reprise.

1. **Prêt pour le tournoi = lot A** (décisions 75 à 84) — reprise à l'étape A2, branche `claude/lot-a-tournoi` ; état réel et reste en PLAN_STOCK_COURSES.md 18.7, prompt de la session mère en 18.8 ; critère complet au CHANGELOG du 2026-12-16.
2. **Plan initial (étapes 1 à 14)** — application complète, mais le test unique de Kinder sur téléphones (RECETTE.md) n'est pas fait et aucun critère de fin n'est écrit.
3. **Publication Play Store : débloquer le passage en production** (demandée par Kinder le 2026-11-28) — les 3 conditions de Google sont remplies et le bouton « Demander à publier en production » est présent ; Kinder signale des problèmes : blocage exact à décrire au cadrage.
4. **Menu, événement et courses (B1 à B6)** — vérifiée par une autre IA le 05/11/2026 ; reste le test et la capture de Kinder (B6).
5. **Banc d'essai** — réflexion faite le 18/11/2026 (plan E1 à E7 validé, Plan prêt différé, branche `claude/cadrage-banc`), reste le chantier ; détail au CHANGELOG du 2026-12-16.
6. **Clôture du tournoi** (phase 1 seulement, rien de figé) — note en PLAN_STOCK_COURSES.md section 17 ; points 1, 3, 5, 7, 9 à 12 passés au lot A, points 4, 6, 8 et la simulation à « Calcul du club » ; reste après le tournoi : point 2 (plusieurs associations), Bilan « réel contre prévu », durée des Courses gardée d'une ouverture à l'autre (sections 18 et 19).
7. **Calcul du club = version 1.6.0** (points 4, 6, 8 de « Clôture du tournoi » et simulation complète ; décisions 85 à 92) — **Plan prêt** (plan, critères et préalables validés par Kinder le 12/11/2026). Départ anticipé décidé par Kinder le 12/11/2026 sans attendre la fusion du lot A (écart à R29), dans le second dossier `Le_Comptoir_calcul_club`, branche `claude/calcul-club` ; plan V1 à V9 et prompt de la session mère en PLAN_STOCK_COURSES.md section 19 de cette branche (conditions en 19.5). La 1.5.0 reste la version du tournoi ; Kinder dit ce qu'il prend de la 1.6.0 au vu de la simulation. À vérifier : la branche porte déjà des étapes codées jusqu'à V8 (13/11/2026) et un prompt de vérification (19.6), non fusionnés. Critère : dans un tournoi à 2 gymnases et 2 jours, j'importe le classeur de notre club : les repas jour par jour et les groupes du club sont en place, et les quantités prévues sont celles de notre classeur d'origine ; je saisis mes ingrédients en stock dans la Préparation et les courses en tiennent compte ; la fiche d'un article s'ouvre en cinq cartes ; la simulation complète du tournoi sur les chiffres de l'an dernier va jusqu'au bilan, juste au centime.

## 10. TESTS ET BANC D'ESSAI

- Commandes : `flutter analyze`, `flutter test` (N1) ; règles sur copie locale de Firebase : `powershell -File tests_regles/lancer.ps1` ; parcours Android : `powershell -File tests_regles/lancer_integration.ps1` (~25 min, en arrière-plan, émulateur `LC2` démarré avant, jamais `Medium_Phone`, avec `-gpu swiftshader_indirect -no-snapshot -no-audio`) ; APK : `flutter build apk --release` puis copie vers `recette/`.
- Dernier N3 relevé : 12/11/2026 (lot A, A10), tout vert sauf les rouges connus ; détail au CHANGELOG.
- Rouges connus : `evenements_test`, `menus_test`, `images_test` (libellés périmés) ; `parcours_ergonomie_test` fige sur ce poste (parcours à captures).
- Pièges : émulateurs Firebase avec Java 21 (jbr d'Android Studio, Java 8 passe en premier) ; après `ouvrirCaisse`, toujours `await db.waitForPendingWrites()` ; deux fichiers de test qui partagent l'émulateur n'utilisent pas la même adresse e-mail.
- Banc d'essai : pas encore construit (mission 5 de la section 9).
