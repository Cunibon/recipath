// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get logout => 'Logout';

  @override
  String get reallyLogout => 'Do you really want to logout?';

  @override
  String get eMail => 'E-Mail';

  @override
  String objectInvalid(String object) {
    return '$object invalid';
  }

  @override
  String get addEMail => 'Add an email';

  @override
  String get password => 'Password';

  @override
  String get addPassword => 'Add a password';

  @override
  String get repeatPassword => 'Repeat password';

  @override
  String get passwordsDontMatch => 'Passwords don\'t match';

  @override
  String get passwordLength => 'Password needs to be at least 12 letters long';

  @override
  String get changePassword => 'Change password';

  @override
  String get username => 'Username';

  @override
  String get addUsername => 'Add an username';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get reallyDeleteAccount =>
      'Do you really want to delete your account?';

  @override
  String get deleteAccountWarning =>
      'You will be taken to a website to request deletion. This permanently deletes your account and your synced data.';

  @override
  String get passwordChanged => 'Password Successfuly changed';

  @override
  String get resetPassword => 'Reset password';

  @override
  String get reallyResetPassword => 'Do you really want to reset the password?';

  @override
  String get resetMailSent =>
      'A verification code has been sent to your email.\nPlease enter it below.';

  @override
  String get verifactionEMailSent => 'Verifaction E-Mail has been sent';

  @override
  String get couldNotAuthenticate => 'Could not authenticate user';

  @override
  String get userAlreadyExists => 'An account with this E-Mail already exists';

  @override
  String searchFor(String type) {
    return 'Search for $type';
  }

  @override
  String get changeSearchForResults =>
      'Change your search to see other results';

  @override
  String get clearAllItems => 'Clear all items?';

  @override
  String get clearAllItemsContent =>
      'Do you really want clear all items?\nThere is no way to get them back.';

  @override
  String get clearAllData => 'Clear all data';

  @override
  String get clearAllDataTitle => 'Clear all data?';

  @override
  String get clearAllDataContent =>
      'Do you really want clear all local data?\nThere is no way to get it back.';

  @override
  String get recipeImportInfo => 'Select the recipes you want to import.';

  @override
  String get groceryImportInfo =>
      'You can map imported groceries to your existing groceries, or leave them unmapped to create new ones.';

  @override
  String get tagImportInfo =>
      'You can map imported tags to your existing tags, leave them unmapped to create new ones, or remove them.';

  @override
  String get missingMapping => 'Missing mapping';

  @override
  String missingMappingContent(int count, String type) {
    return 'Unmapped items will create $count new $type.';
  }

  @override
  String get select => 'Select';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionOkay => 'Okay';

  @override
  String get pick => 'Pick';

  @override
  String get apply => 'Apply';

  @override
  String get discard => 'Discard';

  @override
  String get filter => 'Filter';

  @override
  String get reallyDelete => 'Do you really want to delete';

  @override
  String get cancelShoppingPlanning => 'Cancel shopping planning';

  @override
  String get cancelShoppingContent =>
      'Do you want to cancel your shopping planning?\nThis can not be undone.';

  @override
  String get finishShoppingPlanning => 'Finish shopping planning';

  @override
  String get cancelExport => 'Cancel export';

  @override
  String get cancelExportContent => 'Do you want to cancel your export?';

  @override
  String get finishExport => 'Finish export';

  @override
  String get theseRecipesHaveBeenAdded => 'These recipes have been added:';

  @override
  String get leaveThisPage => 'Are you sure you want to leave this page?';

  @override
  String get leaveThisPageContent => 'All unsaved changes will be lost!';

  @override
  String get closeTheApp => 'Are you sure you want to close the app?';

  @override
  String get baseValue => 'Base value';

  @override
  String get recipes => 'Recipes';

  @override
  String get shoppingList => 'Shopping list';

  @override
  String get storage => 'Storage';

  @override
  String get groceries => 'Groceries';

  @override
  String get tags => 'Tags';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get cookingHistory => 'Cooking history';

  @override
  String get shoppingHistory => 'Shopping history';

  @override
  String get versionHistory => 'Version history';

  @override
  String get settings => 'Settings';

  @override
  String get recipeUsage => 'Recipe usage';

  @override
  String get groceryUsage => 'Grocery usage';

  @override
  String get nutriments => 'Nutriments';

  @override
  String get grocery => 'Grocery';

  @override
  String cantDeleteGroceryMessage(int recipes, int shopping, int storage) {
    return 'There are $recipes recipes, $shopping shopping items and $storage storage items using this ingredient.\nIt cannot be deleted.';
  }

  @override
  String get createGrocery => 'Create grocery';

  @override
  String get createTag => 'Create tag';

  @override
  String get save => 'Save';

  @override
  String get copy => 'Copy';

  @override
  String get saveCopy => 'Save copy';

  @override
  String get saveCopyContent => 'Do you want to save a copy of this recipe?';

  @override
  String get delete => 'Delete';

  @override
  String get name => 'Name';

  @override
  String get addName => 'Add name';

  @override
  String get normalAmount => 'Normal amount';

  @override
  String get addNormalAmount => 'Add normal amount';

  @override
  String get unit => 'Unit';

  @override
  String get addUnit => 'Add unit';

  @override
  String get conversionAmount => 'Conversion amount';

  @override
  String get addConversionAmount => 'Add conversion amount';

  @override
  String get addRealNumber => 'Add real number';

  @override
  String get scanGrocery => 'Scan grocery';

  @override
  String couldNotFindBarcode(String barcode) {
    return 'Could not find product for code: $barcode';
  }

  @override
  String get couldNotReachOpenFoodFacts =>
      'Could not reach Open Food Facts. Please check your connection and try again.';

  @override
  String get couldNotParseOpenFoodFacts =>
      'Could not parse Open Food Facts data.';

  @override
  String get productDataProvidedByOpenFoodFacts =>
      'Product data provided\nby OpenFoodFacts.org';

  @override
  String get openFoodFactsNotFoodProduct =>
      'This barcode belongs to a non-food product, which Open Food Facts does not cover.';

  @override
  String get servings => 'Servings';

  @override
  String get addedItemsToShopping => 'Added items to shopping list!';

  @override
  String get recipe => 'Recipe';

  @override
  String get addNew => 'Add new';

  @override
  String get done => 'Done';

  @override
  String get takePicture => 'Take picture';

  @override
  String get addPictureFromGallery => 'Add a picture from gallery';

  @override
  String get createRecipe => 'Create recipe';

  @override
  String get title => 'Title';

  @override
  String get addTitle => 'Add title';

  @override
  String get step => 'Step';

  @override
  String get addStep => 'Add step';

  @override
  String get amount => 'Amount';

  @override
  String get addAmount => 'Add amount';

  @override
  String get expand => 'Expand';

  @override
  String get collapse => 'Collapse';

  @override
  String objectDescription(String object) {
    return '$object description';
  }

  @override
  String get addDescription => 'Add description';

  @override
  String get changeIngredients => 'Change ingredients';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get perServing => 'Per serving';

  @override
  String get somethingWentWrong => 'Something went wrong :(';

  @override
  String get samePassword =>
      'New password should be different from the old password';

  @override
  String get weakPassword =>
      'This password is too weak. Please choose a stronger one';

  @override
  String get reauthenticationNeeded =>
      'For security reasons, please log in again before changing your password';

  @override
  String get tooManyRequests =>
      'Too many attempts. Please wait a moment and try again';

  @override
  String get howLongDidTheRecipeTake => 'How long did the recipe take?';

  @override
  String get howLongWillTheStepTake => 'How long will the step take?';

  @override
  String get addTimer => 'Add timer';

  @override
  String get cancelTimer => 'Cancel timer';

  @override
  String get timersRunningHeader => 'Timers running';

  @override
  String get timersRunningDescription => '⏱️ you have active timers running';

  @override
  String get stepTimerFinishedTitle => 'A timer has finished';

  @override
  String stepTimerFinishedBody(int step, String recipe) {
    return 'A timer for step $step of $recipe has finished';
  }

  @override
  String get removedIngredientsFromStorage =>
      'Removed ingredients from storage!';

  @override
  String get appearance => 'Appearance';

  @override
  String get data => 'Data';

  @override
  String get importData => 'Import data';

  @override
  String get importRecipe => 'Import Recipe';

  @override
  String get importGrocery => 'Import Grocery';

  @override
  String get importRecipeTag => 'Import Recipe Tag';

  @override
  String get importGroceryTag => 'Import Grocery Tag';

  @override
  String get selectFileToImport => 'Select a file to import.';

  @override
  String get exportData => 'Export data';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get storageMode => 'Storage mode';

  @override
  String get clear => 'Clear';

  @override
  String get items => 'Items';

  @override
  String get language => 'Language';

  @override
  String get description => 'Description';

  @override
  String get changeColor => 'Change color';

  @override
  String get changeTags => 'Change tags';

  @override
  String get kcal => 'Kcal';

  @override
  String get fat => 'Fat';

  @override
  String get carbs => 'Carbs';

  @override
  String get protein => 'Protein';

  @override
  String get fiber => 'Fiber';

  @override
  String get milliliter => 'ml';

  @override
  String get liter => 'l';

  @override
  String get teaspoon => 'tsp';

  @override
  String get tablespoon => 'tbsp';

  @override
  String get cup => 'cup';

  @override
  String get gram => 'g';

  @override
  String get kg => 'kg';

  @override
  String get ounce => 'oz';

  @override
  String get pound => 'lb';

  @override
  String get pinch => 'pinch';

  @override
  String get clove => 'clove';

  @override
  String get can => 'can';

  @override
  String get piece => 'piece';

  @override
  String get version => 'Version';

  @override
  String get introduction => 'Introduction';

  @override
  String get nothingToSee => 'Nothing to see';

  @override
  String get cookRecipeForDataHint => 'Cook a recipe to start tracking data';

  @override
  String get shopRecipeForDataHint =>
      'Shop for a recipe to start tracking data';

  @override
  String get createRecipeHint => 'Create or import a recipe to get started';

  @override
  String get shoppingHint =>
      'Use shopping mode on the Recipes page or add individual groceries';

  @override
  String get createGroceryHint =>
      'Create or import groceries to use in your recipes';

  @override
  String get storageHint => 'Shop for groceries to add them to your storage';

  @override
  String get createTagHint => 'Create tags to organize and filter your recipes';

  @override
  String get goPro => 'Go Pro';

  @override
  String get manageSubscription => 'Manage subscription';

  @override
  String get subscription => 'Subscription';

  @override
  String get destinations => 'Destinations';

  @override
  String get somethingUnexpected => 'Oops, something unexpected happened';

  @override
  String get selectOne => 'Please select at least one item';

  @override
  String downloadToImport(String storeLink) {
    return 'Download ReciPath:\n$storeLink\n\nTo import these recipes';
  }

  @override
  String get aiToken => 'AI Token';

  @override
  String get aiProvider => 'AI Provider';

  @override
  String get addAiTokenDescription =>
      'Add an AI-Token to use AI features in the app';

  @override
  String get selectAiProvider => 'Select AI Provider';

  @override
  String get addAiToken => 'Add AI Token';

  @override
  String get createATokenHere => 'You can create a token here!';

  @override
  String get importFile => 'Import from file';

  @override
  String get importImage => 'Import from image';

  @override
  String get imageSaved => 'Image saved';

  @override
  String get importUrl => 'Import from Url';

  @override
  String get addAiUrlDescription => 'Add Url you want to try to import';

  @override
  String get enterValidUrl => 'Please enter a valid Url';

  @override
  String get tagType => 'Tag type';

  @override
  String get shareFile => 'Share file';

  @override
  String get sharePdf => 'Share PDF';

  @override
  String get quickShopping => 'Quick shopping';

  @override
  String get addOtherItem => 'Add other item';

  @override
  String aiErrorServer(int code) {
    return 'Server error ($code). Please try again later.';
  }

  @override
  String get aiErrorAuth =>
      'Authentication failed. Please check your AI token.';

  @override
  String get aiErrorRateLimit =>
      'Too many requests. Please wait and try again.';

  @override
  String get aiErrorNetwork =>
      'Could not connect to the AI service. Check your internet connection.';

  @override
  String get aiErrorUrlLoad => 'Could not load content from the URL.';

  @override
  String get aiErrorParse => 'Could not process the AI response.';

  @override
  String get contributeToOpenFoodFacts => 'Contribute to Open Food Facts';

  @override
  String get uploadedToOpenFoodFactsSuccess =>
      'Product contributed to Open Food Facts successfully!';

  @override
  String get uploadedToOpenFoodFactsFailed =>
      'Could not upload to Open Food Facts. Please check your credentials.';

  @override
  String get addManuallyAndContribute =>
      'Product was not found. Would you like to enter details manually and contribute it to Open Food Facts?';

  @override
  String get addManually => 'Add manually';

  @override
  String get supabaseConfig => 'Supabase Config';

  @override
  String get supabaseConfigDescription =>
      'Connect your own Supabase instance to sync your data with a server you host yourself.';

  @override
  String get supabaseConfigUrl => 'Project URL';

  @override
  String get supabaseConfigKey => 'Publishable key';

  @override
  String get supabaseConfigUrlInvalid => 'The URL must start with https://';

  @override
  String get supabaseConfigKeyRejected => 'The server rejected this key';

  @override
  String get supabaseConfigUnreachable =>
      'Could not reach a Supabase server at this URL. Please check the URL and your internet connection.';

  @override
  String get supabaseConfigDataLossTitle => 'Your data will be lost';

  @override
  String get supabaseConfigDataLossContent =>
      'Switching the server signs you out and deletes all data on this device. Export your data first so you can import it again afterwards.';

  @override
  String get supabaseConfigRemoveTitle => 'Remove server configuration?';

  @override
  String get supabaseConfigRemoveContent =>
      'Your own server will no longer be used. You will be signed out and all data on this device will be deleted. Export your data first so you can import it again afterwards. The change takes effect after restarting the app.';

  @override
  String get supabaseConfigRestartTitle => 'Restart required';

  @override
  String get supabaseConfigRestartContent =>
      'Close and reopen the app to apply the new server configuration.';

  @override
  String get supabaseConfigCloseApp => 'Close app';

  @override
  String get openFoodFactsAccount => 'Open Food Facts account';

  @override
  String get openFoodFactsAccountDescription =>
      'Connect your Open Food Facts account to contribute products to the public database';

  @override
  String get openFoodFactsCredentialsInvalid =>
      'The username or password is incorrect';

  @override
  String get openFoodFactsCredentialsCheckFailed =>
      'Could not verify the credentials. Please check your internet connection and try again';

  @override
  String get registerOnOpenFoodFacts =>
      'Don\'t have an account? Register on OpenFoodFacts.org';

  @override
  String get quickFilterRunning => 'Only show recipes with a running timer';

  @override
  String get quickFilterCookable =>
      'Only show recipes with all ingredients in storage';

  @override
  String get quickFilterCluster => 'Group by tag';

  @override
  String get quickFilterUnused => 'Only show unused groceries';

  @override
  String get quickFilterAvailable => 'Only show items in storage';

  @override
  String get quickFilterShopping => 'Only show items on the shopping list';

  @override
  String get titleChanged => 'Title changed';

  @override
  String get servingsChanged => 'Servings changed';

  @override
  String get imageChanged => 'Image changed';

  @override
  String stepAdded(int number) {
    return 'Step $number added';
  }

  @override
  String stepRemoved(int number) {
    return 'Step $number removed';
  }

  @override
  String stepDescriptionChanged(int number) {
    return 'Step $number: description changed';
  }

  @override
  String stepDurationChanged(int number) {
    return 'Step $number: duration changed';
  }

  @override
  String ingredientAdded(int number) {
    return 'Step $number: ingredient added';
  }

  @override
  String ingredientRemoved(int number) {
    return 'Step $number: ingredient removed';
  }

  @override
  String ingredientAmountChanged(int number) {
    return 'Step $number: amount changed';
  }

  @override
  String get noVisibleChanges => 'No visible changes';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';
}
