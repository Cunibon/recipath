// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get login => 'Iniciar sesión';

  @override
  String get register => 'Registrarse';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get reallyLogout => '¿Realmente quieres cerrar sesión?';

  @override
  String get eMail => 'correo electrónico';

  @override
  String objectInvalid(String object) {
    return '$object inválido';
  }

  @override
  String get addEMail => 'Agregar un correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get addPassword => 'Agregar una contraseña';

  @override
  String get repeatPassword => 'Repita la contraseña';

  @override
  String get passwordsDontMatch => 'Las contraseñas no coinciden';

  @override
  String get passwordLength => 'La contraseña debe tener al menos 12 letras.';

  @override
  String get changePassword => 'Cambiar contraseña';

  @override
  String get username => 'Nombre de usuario';

  @override
  String get addUsername => 'Agregar un nombre de usuario';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get reallyDeleteAccount => '¿Realmente quieres eliminar tu cuenta?';

  @override
  String get deleteAccountWarning =>
      'Se te llevará a un sitio web para solicitar la eliminación. Esto elimina permanentemente tu cuenta y tus datos sincronizados.';

  @override
  String get passwordChanged => 'Contraseña cambiada exitosamente';

  @override
  String get resetPassword => 'Restablecer contraseña';

  @override
  String get reallyResetPassword =>
      '¿Realmente quieres restablecer la contraseña?';

  @override
  String get resetMailSent =>
      'Se ha enviado un código de verificación a su correo electrónico.\nPor favor, ingréselo a continuación.';

  @override
  String get verifactionEMailSent =>
      'Se ha enviado un correo electrónico de verificación';

  @override
  String get couldNotAuthenticate => 'No se pudo autenticar el usuario';

  @override
  String get userAlreadyExists =>
      'Ya existe una cuenta con este correo electrónico';

  @override
  String searchFor(String type) {
    return 'Buscar $type';
  }

  @override
  String get changeSearchForResults =>
      'Cambia tu búsqueda para ver otros resultados';

  @override
  String get clearAllItems => '¿Borrar todos los elementos?';

  @override
  String get clearAllItemsContent =>
      '¿Realmente quieres borrar todos los elementos?\nNo hay forma de recuperarlos.';

  @override
  String get clearAllData => 'Borrar todos los datos';

  @override
  String get clearAllDataTitle => '¿Borrar todos los datos?';

  @override
  String get clearAllDataContent =>
      '¿Realmente quieres borrar todos los datos locales?\nNo hay forma de recuperarlos.';

  @override
  String get recipeImportInfo => 'Seleccione las recetas que desea importar.';

  @override
  String get groceryImportInfo =>
      'Asigne los ingredientes importados a sus ingredientes existentes o déjelos sin asignar para crear nuevos.';

  @override
  String get tagImportInfo =>
      'Puede asignar las etiquetas importadas a sus etiquetas existentes, dejarlas sin asignar para crear nuevas, o eliminarlas.';

  @override
  String get missingMapping => 'Asignación faltante';

  @override
  String missingMappingContent(int count, String type) {
    return 'Los elementos sin asignar crearán $count nuevos $type.';
  }

  @override
  String get select => 'Seleccionar';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionOkay => 'Aceptar';

  @override
  String get pick => 'Elegir';

  @override
  String get apply => 'Aplicar';

  @override
  String get discard => 'Descartar';

  @override
  String get filter => 'Filtrar';

  @override
  String get reallyDelete => '¿Realmente quieres eliminar?';

  @override
  String get cancelShoppingPlanning => 'Cancelar la planificación de compras';

  @override
  String get cancelShoppingContent =>
      '¿Quieres cancelar tu planificación de compras?\nEsto no se puede deshacer.';

  @override
  String get finishShoppingPlanning => 'Terminar la planificación de compras';

  @override
  String get cancelExport => 'Cancelar exportación';

  @override
  String get cancelExportContent => '¿Desea cancelar la exportación?';

  @override
  String get finishExport => 'Finalizar exportación';

  @override
  String get theseRecipesHaveBeenAdded => 'Se han añadido estas recetas:';

  @override
  String get leaveThisPage =>
      '¿Estás seguro de que quieres salir de esta página?';

  @override
  String get leaveThisPageContent =>
      '¡Se perderán todos los cambios no guardados!';

  @override
  String get closeTheApp => '¿Desea salir de esta aplicación?';

  @override
  String get baseValue => 'Valor base';

  @override
  String get recipes => 'Recetas';

  @override
  String get shoppingList => 'Lista de compras';

  @override
  String get storage => 'Almacenamiento';

  @override
  String get groceries => 'Alimentos';

  @override
  String get tags => 'Etiquetas';

  @override
  String get dashboard => 'Panel';

  @override
  String get cookingHistory => 'Historial de cocina';

  @override
  String get shoppingHistory => 'Historial de compras';

  @override
  String get versionHistory => 'Historial de versiones';

  @override
  String get settings => 'Ajustes';

  @override
  String get recipeUsage => 'Uso de recetas';

  @override
  String get groceryUsage => 'Uso de alimentos';

  @override
  String get nutriments => 'Nutrientes';

  @override
  String get grocery => 'Alimento';

  @override
  String cantDeleteGroceryMessage(int recipes, int shopping, int storage) {
    return 'Hay $recipes recetas, $shopping artículos de compra y $storage artículos de almacenamiento que utilizan este ingrediente.\nNo se puede eliminar.';
  }

  @override
  String get createGrocery => 'Crear alimento';

  @override
  String get createTag => 'Crear etiqueta';

  @override
  String get save => 'Guardar';

  @override
  String get copy => 'Copiar';

  @override
  String get saveCopy => 'Guardar copia';

  @override
  String get saveCopyContent => '¿Quieres guardar una copia de esta receta?';

  @override
  String get delete => 'Borrar';

  @override
  String get name => 'Nombre';

  @override
  String get addName => 'Agregar nombre';

  @override
  String get normalAmount => 'Cantidad normal';

  @override
  String get addNormalAmount => 'Agregar cantidad normal';

  @override
  String get unit => 'Unidad';

  @override
  String get addUnit => 'Agregar unidad';

  @override
  String get conversionAmount => 'Monto de conversión';

  @override
  String get addConversionAmount => 'Agregar cantidad de conversión';

  @override
  String get addRealNumber => 'Agregar un número real';

  @override
  String get scanGrocery => 'Escanear alimento';

  @override
  String couldNotFindBarcode(String barcode) {
    return 'No se pudo encontrar el producto para el código: $barcode';
  }

  @override
  String get couldNotReachOpenFoodFacts =>
      'No se pudo conectar con Open Food Facts. Compruebe su conexión e inténtelo de nuevo.';

  @override
  String get couldNotParseOpenFoodFacts =>
      'No se pudieron procesar los datos de Open Food Facts.';

  @override
  String get productDataProvidedByOpenFoodFacts =>
      'Datos de productos proporcionados\npor OpenFoodFacts.org';

  @override
  String get openFoodFactsNotFoodProduct =>
      'Este código de barras pertenece a un producto no alimentario, que Open Food Facts no cubre.';

  @override
  String get servings => 'Porciones';

  @override
  String get addedItemsToShopping =>
      '¡Artículos añadidos a la lista de compras!';

  @override
  String get recipe => 'Receta';

  @override
  String get addNew => 'Agregar nuevo';

  @override
  String get done => 'Hecho';

  @override
  String get takePicture => 'Tomar foto';

  @override
  String get addPictureFromGallery => 'Añadir una imagen de la galería';

  @override
  String get createRecipe => 'Crear receta';

  @override
  String get title => 'Título';

  @override
  String get addTitle => 'Agregar título';

  @override
  String get step => 'Paso';

  @override
  String get addStep => 'Agregar paso';

  @override
  String get amount => 'Cantidad';

  @override
  String get addAmount => 'Agregar cantidad';

  @override
  String get expand => 'Expandir';

  @override
  String get collapse => 'Contraer';

  @override
  String objectDescription(String object) {
    return 'Descripción del $object';
  }

  @override
  String get addDescription => 'Agregar descripción';

  @override
  String get changeIngredients => 'Cambiar ingredientes';

  @override
  String get ingredients => 'Ingredientes';

  @override
  String get perServing => 'Por porción';

  @override
  String get somethingWentWrong => 'Algo salió mal :(';

  @override
  String get samePassword =>
      'La nueva contraseña debe ser diferente de la anterior';

  @override
  String get weakPassword =>
      'Esta contraseña es demasiado débil. Elige una más segura';

  @override
  String get reauthenticationNeeded =>
      'Por motivos de seguridad, vuelve a iniciar sesión antes de cambiar tu contraseña';

  @override
  String get tooManyRequests =>
      'Demasiados intentos. Espera un momento e inténtalo de nuevo';

  @override
  String get howLongDidTheRecipeTake =>
      '¿Cuanto tiempo te tomo hacer la receta?';

  @override
  String get howLongWillTheStepTake => '¿Cuánto tiempo tardará el paso?';

  @override
  String get addTimer => 'Agregar temporizador';

  @override
  String get cancelTimer => 'Cancelar temporizador';

  @override
  String get timersRunningHeader => 'Temporizadores en marcha';

  @override
  String get timersRunningDescription =>
      '⏱️ Todavía hay temporizadores activos';

  @override
  String get stepTimerFinishedTitle => 'Se ha terminado un temporizador';

  @override
  String stepTimerFinishedBody(int step, String recipe) {
    return 'Se terminó un temporizador para el paso $step de $recipe';
  }

  @override
  String get removedIngredientsFromStorage =>
      '¡Ingredientes retirados del almacenamiento!';

  @override
  String get appearance => 'Apariencia';

  @override
  String get data => 'Datos';

  @override
  String get importData => 'Importar datos';

  @override
  String get importRecipe => 'Importar receta';

  @override
  String get importGrocery => 'Importar alimento';

  @override
  String get importRecipeTag => 'Importar etiqueta de receta';

  @override
  String get importGroceryTag => 'Importar etiqueta de alimento';

  @override
  String get selectFileToImport => 'Seleccione un archivo para importar.';

  @override
  String get exportData => 'Exportar datos';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get termsOfUse => 'Términos de uso';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get storageMode => 'Modo inventario';

  @override
  String get clear => 'Borrar';

  @override
  String get items => 'Elementos';

  @override
  String get language => 'Idioma';

  @override
  String get description => 'Descripción';

  @override
  String get changeColor => 'Cambiar color';

  @override
  String get changeTags => 'Cambiar etiquetas';

  @override
  String get kcal => 'Calorías';

  @override
  String get fat => 'Grasas';

  @override
  String get carbs => 'Carbohidratos';

  @override
  String get protein => 'Proteína';

  @override
  String get fiber => 'Fibra';

  @override
  String get milliliter => 'ml';

  @override
  String get liter => 'l';

  @override
  String get teaspoon => 'cdta.';

  @override
  String get tablespoon => 'cda.';

  @override
  String get cup => 'taza';

  @override
  String get gram => 'g';

  @override
  String get kg => 'kg';

  @override
  String get ounce => 'oz';

  @override
  String get pound => 'lb';

  @override
  String get pinch => 'pizca';

  @override
  String get clove => 'diente';

  @override
  String get can => 'lata';

  @override
  String get piece => 'pieza';

  @override
  String get version => 'Versión';

  @override
  String get introduction => 'Introducción';

  @override
  String get nothingToSee => 'Nada que ver';

  @override
  String get cookRecipeForDataHint =>
      'Cocina una receta para empezar a registrar datos';

  @override
  String get shopRecipeForDataHint =>
      'Compra una receta para empezar a registrar datos';

  @override
  String get createRecipeHint => 'Crea o importa una receta para comenzar';

  @override
  String get shoppingHint =>
      'Usa el modo de compras en la página de Recetas o añade ingredientes individualmente';

  @override
  String get createGroceryHint =>
      'Crea o importa ingredientes para tus recetas';

  @override
  String get storageHint => 'Compra ingredientes para añadirlos a tu despensa';

  @override
  String get createTagHint =>
      'Crea etiquetas para organizar y filtrar tus recetas';

  @override
  String get goPro => 'Hazte profesional';

  @override
  String get manageSubscription => 'Gestionar suscripción';

  @override
  String get subscription => 'Suscripción';

  @override
  String get destinations => 'Destinos';

  @override
  String get somethingUnexpected => 'Ups, pasó algo inesperado';

  @override
  String get selectOne => 'Seleccione al menos un elemento';

  @override
  String downloadToImport(String storeLink) {
    return 'Descargar ReciPath:\n$storeLink\n\nPara importar estas recetas';
  }

  @override
  String get aiToken => 'Token de IA';

  @override
  String get aiProvider => 'Proveedor de IA';

  @override
  String get addAiTokenDescription =>
      'Agregue un token de IA para usar las funciones de IA en la aplicación';

  @override
  String get selectAiProvider => 'Seleccionar proveedor de IA';

  @override
  String get addAiToken => 'Agregar token de IA';

  @override
  String get createATokenHere => '¡Puedes crear un token aquí!';

  @override
  String get importFile => 'Importar desde archivo';

  @override
  String get importImage => 'Importar desde imagen';

  @override
  String get imageSaved => 'Imagen guardada';

  @override
  String get importUrl => 'Importar desde URL';

  @override
  String get addAiUrlDescription =>
      'Agrega la URL que quieres intentar importar';

  @override
  String get enterValidUrl => 'Por favor ingrese una URL válida';

  @override
  String get tagType => 'Tipo de etiqueta';

  @override
  String get shareFile => 'Compartir archivo';

  @override
  String get sharePdf => 'Compartir PDF';

  @override
  String get quickShopping => 'Compra rápida';

  @override
  String get addOtherItem => 'Agregar otro artículo';

  @override
  String aiErrorServer(int code) {
    return 'Error del servidor ($code). Por favor, inténtelo de nuevo más tarde.';
  }

  @override
  String get aiErrorAuth =>
      'Autenticación fallida. Por favor, verifique su token de IA.';

  @override
  String get aiErrorRateLimit =>
      'Demasiadas solicitudes. Por favor, espere e inténtelo de nuevo.';

  @override
  String get aiErrorNetwork =>
      'No se pudo conectar al servicio de IA. Verifique su conexión a internet.';

  @override
  String get aiErrorUrlLoad => 'No se pudo cargar el contenido de la URL.';

  @override
  String get aiErrorParse => 'No se pudo procesar la respuesta de la IA.';

  @override
  String get contributeToOpenFoodFacts => 'Contribuir a Open Food Facts';

  @override
  String get uploadedToOpenFoodFactsSuccess =>
      '¡Producto contribuido a Open Food Facts con éxito!';

  @override
  String get uploadedToOpenFoodFactsFailed =>
      'No se pudo subir a Open Food Facts. Por favor verifique sus credenciales.';

  @override
  String get addManuallyAndContribute =>
      'No se encontró el producto. ¿Desea ingresar los detalles manualmente y contribuir a Open Food Facts?';

  @override
  String get addManually => 'Agregar manualmente';

  @override
  String get supabaseConfig => 'Configuración de Supabase';

  @override
  String get supabaseConfigDescription =>
      'Conecta tu propia instancia de Supabase para sincronizar tus datos con un servidor alojado por ti.';

  @override
  String get supabaseConfigUrl => 'URL del proyecto';

  @override
  String get supabaseConfigKey => 'Clave publicable';

  @override
  String get supabaseConfigUrlInvalid => 'La URL debe empezar por https://';

  @override
  String get supabaseConfigKeyRejected => 'El servidor ha rechazado esta clave';

  @override
  String get supabaseConfigUnreachable =>
      'No se pudo conectar con un servidor de Supabase en esta URL. Comprueba la URL y tu conexión a internet.';

  @override
  String get supabaseConfigDataLossTitle => 'Tus datos se perderán';

  @override
  String get supabaseConfigDataLossContent =>
      'Al cambiar de servidor se cerrará tu sesión y se eliminarán todos los datos de este dispositivo. Exporta tus datos antes para poder importarlos de nuevo después.';

  @override
  String get supabaseConfigRemoveTitle =>
      '¿Eliminar la configuración del servidor?';

  @override
  String get supabaseConfigRemoveContent =>
      'Tu propio servidor dejará de usarse. Se cerrará tu sesión y se eliminarán todos los datos de este dispositivo. Exporta tus datos antes para poder importarlos de nuevo después. El cambio se aplicará después de reiniciar la aplicación.';

  @override
  String get supabaseConfigRestartTitle => 'Es necesario reiniciar';

  @override
  String get supabaseConfigRestartContent =>
      'Cierra y vuelve a abrir la aplicación para aplicar la nueva configuración del servidor.';

  @override
  String get supabaseConfigCloseApp => 'Cerrar la aplicación';

  @override
  String get openFoodFactsAccount => 'Cuenta de Open Food Facts';

  @override
  String get openFoodFactsAccountDescription =>
      'Conecte su cuenta de Open Food Facts para contribuir productos a la base de datos pública';

  @override
  String get openFoodFactsCredentialsInvalid =>
      'El nombre de usuario o la contraseña son incorrectos';

  @override
  String get openFoodFactsCredentialsCheckFailed =>
      'No se pudieron verificar las credenciales. Verifique su conexión a internet e inténtelo de nuevo';

  @override
  String get registerOnOpenFoodFacts =>
      '¿No tiene una cuenta? Regístrese en OpenFoodFacts.org';

  @override
  String get quickFilterRunning =>
      'Mostrar solo recetas con un temporizador en marcha';

  @override
  String get quickFilterCookable =>
      'Mostrar solo recetas con todos los ingredientes';

  @override
  String get quickFilterCluster => 'Agrupar por etiqueta';

  @override
  String get quickFilterUnused => 'Mostrar solo alimentos no utilizados';

  @override
  String get quickFilterAvailable => 'Mostrar solo artículos en almacenamiento';

  @override
  String get quickFilterShopping =>
      'Mostrar solo artículos de la lista de compras';

  @override
  String get titleChanged => 'Título cambiado';

  @override
  String get servingsChanged => 'Porciones cambiadas';

  @override
  String get imageChanged => 'Imagen cambiada';

  @override
  String stepAdded(int number) {
    return 'Paso $number añadido';
  }

  @override
  String stepRemoved(int number) {
    return 'Paso $number eliminado';
  }

  @override
  String stepDescriptionChanged(int number) {
    return 'Paso $number: descripción cambiada';
  }

  @override
  String stepDurationChanged(int number) {
    return 'Paso $number: duración cambiada';
  }

  @override
  String ingredientAdded(int number) {
    return 'Paso $number: ingrediente añadido';
  }

  @override
  String ingredientRemoved(int number) {
    return 'Paso $number: ingrediente eliminado';
  }

  @override
  String ingredientAmountChanged(int number) {
    return 'Paso $number: cantidad cambiada';
  }

  @override
  String get noVisibleChanges => 'Sin cambios visibles';

  @override
  String get showMore => 'Mostrar más';

  @override
  String get showLess => 'Mostrar menos';
}
