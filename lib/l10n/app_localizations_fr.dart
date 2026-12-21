// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get login => 'Se connecter';

  @override
  String get register => 'S\'inscrire';

  @override
  String get logout => 'Déconnexion';

  @override
  String get reallyLogout => 'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get eMail => 'E-Mail';

  @override
  String objectInvalid(String object) {
    return '$object invalide';
  }

  @override
  String get addEMail => 'Ajouter un e-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get addPassword => 'Ajouter un mot de passe';

  @override
  String get repeatPassword => 'Répéter le mot de passe';

  @override
  String get passwordsDontMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get passwordLength =>
      'Le mot de passe doit comporter au moins 12 lettres';

  @override
  String get changePassword => 'Changer le mot de passe';

  @override
  String get username => 'Nom d\'utilisateur';

  @override
  String get addUsername => 'Ajouter un nom d\'utilisateur';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get reallyDeleteAccount =>
      'Voulez-vous vraiment supprimer votre compte ?';

  @override
  String get deleteAccountWarning =>
      'Vous serez redirigé vers un site web pour demander la suppression. Cela supprime définitivement votre compte et vos données synchronisées.';

  @override
  String get passwordChanged => 'Mot de passe modifié avec succès';

  @override
  String get resetPassword => 'Réinitialiser le mot de passe';

  @override
  String get reallyResetPassword =>
      'Voulez-vous vraiment réinitialiser le mot de passe ?';

  @override
  String get resetMailSent =>
      'Un code de vérification a été envoyé à votre adresse e-mail.\nVeuillez le saisir ci-dessous.';

  @override
  String get verifactionEMailSent => 'Un e-mail de vérification a été envoyé';

  @override
  String get couldNotAuthenticate =>
      'Impossible d\'authentifier l\'utilisateur';

  @override
  String get userAlreadyExists => 'Un compte avec cet e-mail existe déjà';

  @override
  String searchFor(String type) {
    return 'Rechercher $type';
  }

  @override
  String get changeSearchForResults =>
      'Modifiez votre recherche pour voir d\'autres résultats';

  @override
  String get clearAllItems => 'Effacer tous les éléments?';

  @override
  String get clearAllItemsContent =>
      'Voulez-vous vraiment effacer tous les éléments ?\nIl n\'y a aucun moyen de les récupérer.';

  @override
  String get clearAllData => 'Effacer toutes les données';

  @override
  String get clearAllDataTitle => 'Effacer toutes les données ?';

  @override
  String get clearAllDataContent =>
      'Voulez-vous vraiment effacer toutes les données locales ?\nIl n\'y a aucun moyen de les récupérer.';

  @override
  String get recipeImportInfo =>
      'Veuillez sélectionner les recettes que vous souhaitez importer.';

  @override
  String get groceryImportInfo =>
      'Associez les ingrédients importés à vos ingrédients existants ou laissez-les non associés pour en créer de nouveaux.';

  @override
  String get tagImportInfo =>
      'Vous pouvez associer les étiquettes importées à vos étiquettes existantes, les laisser non associées pour en créer de nouvelles, ou les supprimer.';

  @override
  String get missingMapping => 'Association manquante';

  @override
  String missingMappingContent(int count, String type) {
    return 'Les éléments non associés créeront $count nouveaux $type.';
  }

  @override
  String get select => 'Sélectionner';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get actionContinue => 'Continuer';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionOkay => 'OK';

  @override
  String get pick => 'Choisir';

  @override
  String get apply => 'Appliquer';

  @override
  String get discard => 'Abandonner';

  @override
  String get filter => 'Filtrer';

  @override
  String get reallyDelete => 'Voulez-vous vraiment supprimer';

  @override
  String get cancelShoppingPlanning => 'Annuler la planification des achats';

  @override
  String get cancelShoppingContent =>
      'Voulez-vous annuler votre planification d\'achats ?\nC\'est irréversible.';

  @override
  String get finishShoppingPlanning => 'Terminer la planification des achats';

  @override
  String get cancelExport => 'Annuler l\'exportation';

  @override
  String get cancelExportContent => 'Souhaitez-vous annuler l\'exportation ?';

  @override
  String get finishExport => 'Finaliser l\'exportation';

  @override
  String get theseRecipesHaveBeenAdded => 'Ces recettes ont été ajoutées:';

  @override
  String get leaveThisPage => 'Êtes-vous sûr de vouloir quitter cette page ?';

  @override
  String get leaveThisPageContent =>
      'Toutes les modifications non enregistrées seront perdues !';

  @override
  String get closeTheApp => 'Voulez-vous quitter cette application ?';

  @override
  String get baseValue => 'Valeur de base';

  @override
  String get recipes => 'Recettes';

  @override
  String get shoppingList => 'Liste de courses';

  @override
  String get storage => 'Stockage';

  @override
  String get groceries => 'Aliments';

  @override
  String get tags => 'Étiquettes';

  @override
  String get dashboard => 'Tableau de bord';

  @override
  String get cookingHistory => 'Historique de cuisine';

  @override
  String get shoppingHistory => 'Historique des achats';

  @override
  String get versionHistory => 'Historique des versions';

  @override
  String get settings => 'Paramètres';

  @override
  String get recipeUsage => 'Utilisation de la recette';

  @override
  String get groceryUsage => 'Utilisation des aliments';

  @override
  String get nutriments => 'Nutriments';

  @override
  String get grocery => 'Aliment';

  @override
  String cantDeleteGroceryMessage(int recipes, int shopping, int storage) {
    return 'Il existe des recettes $recipes, des articles de courses $shopping et des articles de stockage $storage utilisant cet ingrédient.\nIl ne peut pas être supprimé.';
  }

  @override
  String get createGrocery => 'Créer un aliment';

  @override
  String get createTag => 'Créer une étiquette';

  @override
  String get save => 'Sauvegarder';

  @override
  String get copy => 'Copie';

  @override
  String get saveCopy => 'Enregistrer la copie';

  @override
  String get saveCopyContent =>
      'Voulez-vous enregistrer une copie de cette recette ?';

  @override
  String get delete => 'Supprimer';

  @override
  String get name => 'Nom';

  @override
  String get addName => 'Ajouter un nom';

  @override
  String get normalAmount => 'Quantité normale';

  @override
  String get addNormalAmount => 'Ajouter la quantité normale';

  @override
  String get unit => 'Unité';

  @override
  String get addUnit => 'Ajouter une unité';

  @override
  String get conversionAmount => 'Quantité de conversion';

  @override
  String get addConversionAmount => 'Ajouter la quantité de conversion';

  @override
  String get addRealNumber => 'Ajouter un nombre réel';

  @override
  String get scanGrocery => 'Scanner un aliment';

  @override
  String couldNotFindBarcode(String barcode) {
    return 'Impossible de trouver le produit pour le code: $barcode';
  }

  @override
  String get couldNotReachOpenFoodFacts =>
      'Impossible de contacter Open Food Facts. Vérifiez votre connexion et réessayez.';

  @override
  String get couldNotParseOpenFoodFacts =>
      'Impossible d\'analyser les données d\'Open Food Facts.';

  @override
  String get productDataProvidedByOpenFoodFacts =>
      'Données produits fournies\npar OpenFoodFacts.org';

  @override
  String get openFoodFactsNotFoodProduct =>
      'Ce code-barres correspond à un produit non alimentaire, qui n\'est pas couvert par Open Food Facts.';

  @override
  String get servings => 'Portions';

  @override
  String get addedItemsToShopping => 'Articles ajoutés à la liste de courses!';

  @override
  String get recipe => 'Recette';

  @override
  String get addNew => 'Ajouter un nouveau';

  @override
  String get done => 'Fait';

  @override
  String get takePicture => 'Prendre une photo';

  @override
  String get addPictureFromGallery => 'Ajouter une image de la galerie';

  @override
  String get createRecipe => 'Créer une recette';

  @override
  String get title => 'Titre';

  @override
  String get addTitle => 'Ajouter un titre';

  @override
  String get step => 'Étape';

  @override
  String get addStep => 'Ajouter une étape';

  @override
  String get amount => 'Quantité';

  @override
  String get addAmount => 'Ajouter une quantité';

  @override
  String get expand => 'Développer';

  @override
  String get collapse => 'Réduire';

  @override
  String objectDescription(String object) {
    return 'description de l\'$object';
  }

  @override
  String get addDescription => 'Ajouter une description';

  @override
  String get changeIngredients => 'Changer les ingrédients';

  @override
  String get ingredients => 'Ingrédients';

  @override
  String get perServing => 'Par portion';

  @override
  String get somethingWentWrong => 'Quelque chose s\'est mal passé :(';

  @override
  String get samePassword =>
      'Le nouveau mot de passe doit être différent de l\'ancien';

  @override
  String get weakPassword =>
      'Ce mot de passe est trop faible. Veuillez en choisir un plus sûr';

  @override
  String get reauthenticationNeeded =>
      'Pour des raisons de sécurité, veuillez vous reconnecter avant de changer votre mot de passe';

  @override
  String get tooManyRequests =>
      'Trop de tentatives. Veuillez patienter un instant et réessayer';

  @override
  String get howLongDidTheRecipeTake => 'Combien de temps a pris la recette ?';

  @override
  String get howLongWillTheStepTake => 'Combien de temps durera l\'étape ?';

  @override
  String get addTimer => 'Ajouter une minuterie';

  @override
  String get cancelTimer => 'Annuler la minuterie';

  @override
  String get timersRunningHeader => 'Minuteries en cours';

  @override
  String get timersRunningDescription =>
      '⏱️ Des minuteries sont encore actives';

  @override
  String get stepTimerFinishedTitle => 'Une minuterie a terminé';

  @override
  String stepTimerFinishedBody(int step, String recipe) {
    return 'Une minuterie pour l\'étape $step de $recipe a terminé';
  }

  @override
  String get removedIngredientsFromStorage =>
      'Ingrédients retirés du stockage !';

  @override
  String get appearance => 'Apparence';

  @override
  String get data => 'Données';

  @override
  String get importData => 'Importer des données';

  @override
  String get importRecipe => 'Importer une recette';

  @override
  String get importGrocery => 'Importer un aliment';

  @override
  String get importRecipeTag => 'Importer une étiquette de recette';

  @override
  String get importGroceryTag => 'Importer une étiquette d\'aliment';

  @override
  String get selectFileToImport => 'Sélectionnez un fichier à importer.';

  @override
  String get exportData => 'Exporter des données';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfUse => 'Conditions d\'utilisation';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get storageMode => 'Mode inventaire';

  @override
  String get clear => 'Effacer';

  @override
  String get items => 'Articles';

  @override
  String get language => 'Langue';

  @override
  String get description => 'Description';

  @override
  String get changeColor => 'Changer la couleur';

  @override
  String get changeTags => 'Modifier les étiquettes';

  @override
  String get kcal => 'Kilocalories';

  @override
  String get fat => 'Lipides';

  @override
  String get carbs => 'Glucides';

  @override
  String get protein => 'Protéine';

  @override
  String get fiber => 'Fibre';

  @override
  String get milliliter => 'ml';

  @override
  String get liter => 'l';

  @override
  String get teaspoon => 'c. à c.';

  @override
  String get tablespoon => 'c. à s.';

  @override
  String get cup => 'tasse';

  @override
  String get gram => 'g';

  @override
  String get kg => 'kg';

  @override
  String get ounce => 'oz';

  @override
  String get pound => 'lb';

  @override
  String get pinch => 'pincée';

  @override
  String get clove => 'gousse';

  @override
  String get can => 'boîte';

  @override
  String get piece => 'pièce';

  @override
  String get version => 'Version';

  @override
  String get introduction => 'Introduction';

  @override
  String get nothingToSee => 'Rien à voir';

  @override
  String get cookRecipeForDataHint =>
      'Cuisinez une recette pour commencer à suivre vos données';

  @override
  String get shopRecipeForDataHint =>
      'Achetez une recette pour commencer à suivre vos données';

  @override
  String get createRecipeHint => 'Créez ou importez une recette pour commencer';

  @override
  String get shoppingHint =>
      'Utilisez le mode shopping sur la page Recettes ou ajoutez des ingrédients individuellement';

  @override
  String get createGroceryHint =>
      'Créez ou importez des ingrédients pour vos recettes';

  @override
  String get storageHint =>
      'Achetez des ingrédients pour les ajouter à votre stockage';

  @override
  String get createTagHint =>
      'Créez des tags pour organiser et filtrer vos recettes';

  @override
  String get goPro => 'Devenez Pro';

  @override
  String get manageSubscription => 'Gérer l\'abonnement';

  @override
  String get subscription => 'Abonnement';

  @override
  String get destinations => 'Destinations';

  @override
  String get somethingUnexpected =>
      'Oups, quelque chose d\'inattendu s\'est produit';

  @override
  String get selectOne => 'Veuillez sélectionner au moins un élément';

  @override
  String downloadToImport(String storeLink) {
    return 'Téléchargez ReciPath:\n$storeLink\n\nPour importer ces recettes';
  }

  @override
  String get aiToken => 'Token IA';

  @override
  String get aiProvider => 'Fournisseur IA';

  @override
  String get addAiTokenDescription =>
      'Ajoutez un token IA pour utiliser les fonctionnalités IA dans l\'application';

  @override
  String get selectAiProvider => 'Sélectionner le fournisseur IA';

  @override
  String get addAiToken => 'Ajouter un token IA';

  @override
  String get createATokenHere => 'Vous pouvez créer un token ici !';

  @override
  String get importFile => 'Importer depuis un fichier';

  @override
  String get importImage => 'Importer depuis une image';

  @override
  String get imageSaved => 'Image enregistrée';

  @override
  String get importUrl => 'Importer depuis une URL';

  @override
  String get addAiUrlDescription =>
      'Ajoutez l\'URL que vous souhaitez essayer d\'importer';

  @override
  String get enterValidUrl => 'Veuillez entrer une URL valide';

  @override
  String get tagType => 'Type d\'étiquette';

  @override
  String get shareFile => 'Partager le fichier';

  @override
  String get sharePdf => 'Partager le PDF';

  @override
  String get quickShopping => 'Achat rapide';

  @override
  String get addOtherItem => 'Ajouter un autre article';

  @override
  String aiErrorServer(int code) {
    return 'Erreur du serveur ($code). Veuillez réessayer plus tard.';
  }

  @override
  String get aiErrorAuth =>
      'Authentification échouée. Veuillez vérifier votre token IA.';

  @override
  String get aiErrorRateLimit =>
      'Trop de requêtes. Veuillez patienter et réessayer.';

  @override
  String get aiErrorNetwork =>
      'Impossible de se connecter au service IA. Vérifiez votre connexion internet.';

  @override
  String get aiErrorUrlLoad => 'Impossible de charger le contenu de l\'URL.';

  @override
  String get aiErrorParse => 'Impossible de traiter la réponse de l\'IA.';

  @override
  String get contributeToOpenFoodFacts => 'Contribuer à Open Food Facts';

  @override
  String get uploadedToOpenFoodFactsSuccess =>
      'Produit contribué à Open Food Facts avec succès !';

  @override
  String get uploadedToOpenFoodFactsFailed =>
      'Impossible de téléverser vers Open Food Facts. Veuillez vérifier vos identifiants.';

  @override
  String get addManuallyAndContribute =>
      'Produit introuvable. Voulez-vous saisir les détails manuellement et contribuer à Open Food Facts ?';

  @override
  String get addManually => 'Ajouter manuellement';

  @override
  String get supabaseConfig => 'Configuration Supabase';

  @override
  String get supabaseConfigDescription =>
      'Connectez votre propre instance Supabase pour synchroniser vos données avec un serveur que vous hébergez vous-même.';

  @override
  String get supabaseConfigUrl => 'URL du projet';

  @override
  String get supabaseConfigKey => 'Clé publiable';

  @override
  String get supabaseConfigUrlInvalid => 'L\'URL doit commencer par https://';

  @override
  String get supabaseConfigKeyRejected => 'Le serveur a refusé cette clé';

  @override
  String get supabaseConfigUnreachable =>
      'Impossible de joindre un serveur Supabase à cette URL. Vérifiez l\'URL et votre connexion Internet.';

  @override
  String get supabaseConfigDataLossTitle => 'Vos données seront perdues';

  @override
  String get supabaseConfigDataLossContent =>
      'Changer de serveur vous déconnecte et supprime toutes les données de cet appareil. Exportez d\'abord vos données afin de pouvoir les réimporter ensuite.';

  @override
  String get supabaseConfigRemoveTitle =>
      'Supprimer la configuration du serveur ?';

  @override
  String get supabaseConfigRemoveContent =>
      'Votre propre serveur ne sera plus utilisé. Vous serez déconnecté et toutes les données de cet appareil seront supprimées. Exportez d\'abord vos données afin de pouvoir les réimporter ensuite. Le changement prendra effet après le redémarrage de l\'application.';

  @override
  String get supabaseConfigRestartTitle => 'Redémarrage requis';

  @override
  String get supabaseConfigRestartContent =>
      'Fermez puis rouvrez l\'application pour appliquer la nouvelle configuration du serveur.';

  @override
  String get supabaseConfigCloseApp => 'Fermer l\'application';

  @override
  String get openFoodFactsAccount => 'Compte Open Food Facts';

  @override
  String get openFoodFactsAccountDescription =>
      'Connectez votre compte Open Food Facts pour contribuer des produits à la base publique';

  @override
  String get openFoodFactsCredentialsInvalid =>
      'Le nom d\'utilisateur ou le mot de passe est incorrect';

  @override
  String get openFoodFactsCredentialsCheckFailed =>
      'Impossible de vérifier les identifiants. Veuillez vérifier votre connexion internet et réessayer';

  @override
  String get registerOnOpenFoodFacts =>
      'Pas encore de compte ? Inscrivez-vous sur OpenFoodFacts.org';

  @override
  String get quickFilterRunning =>
      'Afficher uniquement les recettes avec une minuterie en cours';

  @override
  String get quickFilterCookable =>
      'Afficher uniquement les recettes avec tous les ingrédients en stock';

  @override
  String get quickFilterCluster => 'Grouper par étiquette';

  @override
  String get quickFilterUnused =>
      'Afficher uniquement les aliments non utilisés';

  @override
  String get quickFilterAvailable => 'Afficher uniquement les articles stockés';

  @override
  String get quickFilterShopping =>
      'Afficher uniquement les articles de la liste de courses';

  @override
  String get titleChanged => 'Titre modifié';

  @override
  String get servingsChanged => 'Portions modifiées';

  @override
  String get imageChanged => 'Image modifiée';

  @override
  String stepAdded(int number) {
    return 'Étape $number ajoutée';
  }

  @override
  String stepRemoved(int number) {
    return 'Étape $number supprimée';
  }

  @override
  String stepDescriptionChanged(int number) {
    return 'Étape $number : description modifiée';
  }

  @override
  String stepDurationChanged(int number) {
    return 'Étape $number : durée modifiée';
  }

  @override
  String ingredientAdded(int number) {
    return 'Étape $number : ingrédient ajouté';
  }

  @override
  String ingredientRemoved(int number) {
    return 'Étape $number : ingrédient supprimé';
  }

  @override
  String ingredientAmountChanged(int number) {
    return 'Étape $number : quantité modifiée';
  }

  @override
  String get noVisibleChanges => 'Aucune modification visible';

  @override
  String get showMore => 'Afficher plus';

  @override
  String get showLess => 'Afficher moins';
}
