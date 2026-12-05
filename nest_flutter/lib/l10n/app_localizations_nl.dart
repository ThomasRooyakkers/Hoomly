// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get serverCardTitle => 'Server';

  @override
  String serverVersion(String version) {
    return 'Versie $version';
  }

  @override
  String get featureShopping => 'Boodschappen';

  @override
  String get featureMeals => 'Maaltijden';

  @override
  String get featureTasks => 'Taken';

  @override
  String get featureRecipes => 'Recepten';

  @override
  String get featureWatchlist => 'Kijklijst';

  @override
  String get errorNotSignedIn => 'Log opnieuw in.';

  @override
  String get errorUserDisabled => 'Je account is uitgeschakeld.';

  @override
  String get errorNotAMember => 'Je bent geen lid van dit huishouden.';

  @override
  String get errorNotAnOwner =>
      'Alleen eigenaars van het huishouden kunnen dit doen.';

  @override
  String get errorHouseholdSuspended => 'Dit huishouden is geschorst.';

  @override
  String get errorNotAdmin => 'Dit is alleen voor beheerders.';

  @override
  String get errorInvalidInput => 'Controleer wat je hebt ingevuld.';

  @override
  String get errorInvalidInviteCode => 'Deze uitnodigingscode bestaat niet.';

  @override
  String get errorInviteExpired =>
      'Deze uitnodigingscode is verlopen. Vraag een nieuwe.';

  @override
  String get errorAlreadyMember => 'Je bent al lid van dit huishouden.';

  @override
  String get errorLastOwner =>
      'De laatste eigenaar kan het huishouden niet verlaten.';

  @override
  String get errorNotFound => 'Dit bestaat niet (meer).';

  @override
  String get errorFeatureDisabled =>
      'Deze functie staat uit voor dit huishouden.';

  @override
  String get errorNetwork =>
      'Kan de server niet bereiken. Controleer je verbinding.';

  @override
  String get errorUnknown => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get authErrorInvalidCredentials =>
      'Onjuist e-mailadres of wachtwoord.';

  @override
  String get authErrorTooManyAttempts =>
      'Te veel pogingen. Probeer het later opnieuw.';

  @override
  String get authErrorCodeExpired =>
      'Deze code is verlopen. Vraag een nieuwe aan.';

  @override
  String get authErrorCodeInvalid => 'Deze code klopt niet.';

  @override
  String get authErrorInvalidEmail => 'Vul een geldig e-mailadres in.';

  @override
  String get signInTitle => 'Inloggen';

  @override
  String get signInSubtitle => 'De thuisbasis van je gezin.';

  @override
  String get emailLabel => 'E-mailadres';

  @override
  String get passwordLabel => 'Wachtwoord';

  @override
  String get newPasswordLabel => 'Nieuw wachtwoord';

  @override
  String get passwordRequirement =>
      'Minstens 8 tekens, zonder spaties aan het begin of eind.';

  @override
  String get showPassword => 'Wachtwoord tonen';

  @override
  String get hidePassword => 'Wachtwoord verbergen';

  @override
  String get forgotPassword => 'Wachtwoord vergeten?';

  @override
  String get noAccountYet => 'Nieuw bij Hoomly?';

  @override
  String get createAccount => 'Account aanmaken';

  @override
  String get createAccountSubtitle => 'We sturen een code naar je e-mailadres.';

  @override
  String get continueButton => 'Doorgaan';

  @override
  String get backToSignIn => 'Terug naar inloggen';

  @override
  String get verifyTitle => 'Kijk in je mailbox';

  @override
  String verifyMessage(String email) {
    return 'Vul de code in die we naar $email hebben gestuurd.';
  }

  @override
  String get verificationCodeLabel => 'Code';

  @override
  String get verifyButton => 'Controleren';

  @override
  String get resendCode => 'Nieuwe code sturen';

  @override
  String get choosePasswordTitle => 'Kies een wachtwoord';

  @override
  String get resetPasswordTitle => 'Wachtwoord herstellen';

  @override
  String get resetPasswordSubtitle =>
      'Vul je e-mailadres in, dan sturen we je een code.';

  @override
  String get sendCode => 'Code sturen';

  @override
  String get setPasswordButton => 'Wachtwoord opslaan';

  @override
  String get loadingLabel => 'Laden…';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get onboardingNameTitle => 'Hoe heet je?';

  @override
  String get onboardingNameSubtitle => 'Zo ziet je gezin je in Hoomly.';

  @override
  String get nameLabel => 'Naam';

  @override
  String get onboardingHouseholdTitle => 'Stel je huishouden in';

  @override
  String get onboardingHouseholdSubtitle =>
      'Begin een nieuw huishouden of sluit je aan bij je gezin met een uitnodigingscode.';

  @override
  String get createHouseholdTitle => 'Begin een huishouden';

  @override
  String get householdNameLabel => 'Naam van het huishouden';

  @override
  String get householdNameHint => 'Bijvoorbeeld: Thuis';

  @override
  String get createHouseholdButton => 'Huishouden aanmaken';

  @override
  String get joinHouseholdTitle => 'Aansluiten met een code';

  @override
  String get inviteCodeLabel => 'Uitnodigingscode';

  @override
  String get joinHouseholdButton => 'Aansluiten';

  @override
  String greeting(String name) {
    return 'Hoi $name';
  }

  @override
  String get switchHousehold => 'Wissel van huishouden';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get profileSection => 'Profiel';

  @override
  String get saveButton => 'Opslaan';

  @override
  String get savedMessage => 'Opgeslagen';

  @override
  String get householdSection => 'Huishouden';

  @override
  String get membersTitle => 'Leden';

  @override
  String get roleOwner => 'Eigenaar';

  @override
  String get roleMember => 'Lid';

  @override
  String youSuffix(String name) {
    return '$name (jij)';
  }

  @override
  String get inviteTitle => 'Iemand uitnodigen';

  @override
  String get inviteExplanation => 'Deel deze code. Hij werkt 7 dagen.';

  @override
  String inviteValidUntil(String date) {
    return 'Geldig tot $date';
  }

  @override
  String get createInviteButton => 'Uitnodigingscode maken';

  @override
  String get newInviteButton => 'Nieuwe code';

  @override
  String get revokeInviteButton => 'Code stoppen';

  @override
  String get copyCode => 'Code kopiëren';

  @override
  String get copiedMessage => 'Code gekopieerd';

  @override
  String get renameHousehold => 'Huishouden hernoemen';

  @override
  String get leaveHousehold => 'Huishouden verlaten';

  @override
  String leaveHouseholdConfirm(String household) {
    return '$household verlaten? Je hebt dan geen toegang meer tot de lijsten, recepten en taken.';
  }

  @override
  String get cancelButton => 'Annuleren';

  @override
  String get yourHouseholdsSection => 'Je huishoudens';

  @override
  String get activeLabel => 'Actief';

  @override
  String get addHouseholdButton => 'Huishouden toevoegen';

  @override
  String get languageSection => 'Taal';

  @override
  String get notificationsSection => 'Meldingen';

  @override
  String get notifyTaskAssignedTitle => 'Taken voor mij';

  @override
  String get notifyTaskAssignedSubtitle => 'Als iemand je een taak geeft';

  @override
  String get notifyShoppingAddedTitle => 'Nieuwe boodschappen';

  @override
  String get notifyShoppingAddedSubtitle =>
      'Als iemand iets op een gedeelde lijst zet';

  @override
  String get notificationsBlocked =>
      'Meldingen staan uit voor Hoomly in de instellingen van je telefoon.';

  @override
  String get appearanceSection => 'Weergave';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get tabHome => 'Home';

  @override
  String get tabShopping => 'Boodschappen';

  @override
  String get tabMeals => 'Maaltijden';

  @override
  String get tabTasks => 'Taken';

  @override
  String get tabWatch => 'Kijken';

  @override
  String get shoppingSearchHint => 'Wat heb je nodig?';

  @override
  String get shoppingClearSearch => 'Zoekopdracht wissen';

  @override
  String shoppingAddOwnItem(String name) {
    return '“$name” toevoegen';
  }

  @override
  String get shoppingAlreadyToBuy => 'Staat op de lijst';

  @override
  String get shoppingAllStores => 'Alle winkels';

  @override
  String get shoppingAddStore => 'Winkel toevoegen';

  @override
  String get shoppingEditStore => 'Winkel bewerken';

  @override
  String get shoppingToBuy => 'Te kopen';

  @override
  String get shoppingRecentlyUsed => 'Recent gebruikt';

  @override
  String shoppingHiddenItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items zijn voor andere winkels',
      one: '1 item is voor een andere winkel',
    );
    return '$_temp0';
  }

  @override
  String get shoppingNothingToBuy =>
      'Niets te kopen. Zoek hierboven om iets toe te voegen.';

  @override
  String get shoppingMarkBought => 'Markeren als gekocht';

  @override
  String get shoppingAddAgain => 'Opnieuw op de lijst zetten';

  @override
  String get shoppingEditItem => 'Item bewerken';

  @override
  String get keptChangesNotice =>
      'Je bent uitgelogd. Wijzigingen die nog niet verstuurd waren, blijven bewaard en worden verstuurd zodra je opnieuw inlogt.';

  @override
  String get sessionOffline =>
      'Offline. Je laatst bewaarde gegevens worden getoond; Hoomly ververst zodra je weer online bent.';

  @override
  String get shoppingOffline =>
      'Offline. Je wijzigingen worden bewaard en verstuurd zodra je weer online bent.';

  @override
  String shoppingPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wijzigingen wachten om verstuurd te worden',
      one: '1 wijziging wacht om verstuurd te worden',
    );
    return '$_temp0';
  }

  @override
  String get shoppingSwitchList => 'Andere lijst';

  @override
  String get shoppingListsTitle => 'Lijsten';

  @override
  String shoppingItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items te kopen',
      one: '1 item te kopen',
      zero: 'Niets te kopen',
    );
    return '$_temp0';
  }

  @override
  String get shoppingNewList => 'Nieuwe lijst';

  @override
  String get shoppingEditList => 'Lijst bewerken';

  @override
  String get shoppingListName => 'Naam van de lijst';

  @override
  String get shoppingListNameHint => 'bv. Weekboodschappen';

  @override
  String get shoppingListMembers => 'Wie gebruikt deze lijst?';

  @override
  String get shoppingListMembersHint =>
      'Iedereen in het huishouden kan elke lijst zien en aanpassen.';

  @override
  String get shoppingDeleteList => 'Lijst verwijderen';

  @override
  String shoppingDeleteListConfirm(String name) {
    return '“$name” en alles erop verwijderen?';
  }

  @override
  String get shoppingLastListHint => 'Een huishouden houdt altijd één lijst.';

  @override
  String get deleteButton => 'Verwijderen';

  @override
  String get storeNewTitle => 'Nieuwe winkel';

  @override
  String get storeEditTitle => 'Winkel bewerken';

  @override
  String get storeName => 'Naam van de winkel';

  @override
  String get storeAddress => 'Adres (optioneel)';

  @override
  String get storeColor => 'Kleur';

  @override
  String get storeDefault => 'Standaardwinkel';

  @override
  String get storeDefaultHint =>
      'Nieuwe items gaan naar deze winkel als Alle winkels getoond wordt. Items die al winkels hebben, houden die.';

  @override
  String get storeCategoryOrder => 'Volgorde in de winkel';

  @override
  String get storeCategoryOrderHint =>
      'Sleep de categorieën in de volgorde waarin je door de winkel loopt. De items te kopen volgen die volgorde.';

  @override
  String storeMoveUp(String category) {
    return '$category omhoog';
  }

  @override
  String storeMoveDown(String category) {
    return '$category omlaag';
  }

  @override
  String get storeDelete => 'Winkel verwijderen';

  @override
  String storeDeleteConfirm(String name) {
    return '“$name” verwijderen? Items voor deze winkel blijven op de lijst.';
  }

  @override
  String get storeColorSage => 'Blauw';

  @override
  String get storeColorHoney => 'Geel';

  @override
  String get storeColorApricot => 'Groen';

  @override
  String get storeColorLavender => 'Paars';

  @override
  String get storeColorRose => 'Rood';

  @override
  String get storeColorNeutral => 'Oranje';

  @override
  String get itemSpec => 'Details';

  @override
  String get itemSpecHint => 'bv. 2 l, bio';

  @override
  String get itemStores => 'Kopen bij';

  @override
  String get itemAnyStore => 'Elke winkel';

  @override
  String get itemRemove => 'Van de lijst halen';

  @override
  String itemAddedBy(String name) {
    return 'Toegevoegd door $name';
  }

  @override
  String get categoryFruitVegetables => 'Groenten & fruit';

  @override
  String get categoryBakery => 'Bakkerij';

  @override
  String get categoryDairyEggs => 'Zuivel & eieren';

  @override
  String get categoryMeatFish => 'Vlees & vis';

  @override
  String get categoryCheeseDeli => 'Kaas & beleg';

  @override
  String get categoryFrozen => 'Diepvries';

  @override
  String get categoryPantry => 'Voorraadkast';

  @override
  String get categoryBreakfast => 'Ontbijt';

  @override
  String get categorySnacks => 'Snacks';

  @override
  String get categoryDrinks => 'Dranken';

  @override
  String get categoryHousehold => 'Huishouden';

  @override
  String get categoryPersonalCare => 'Verzorging';

  @override
  String get categoryBaby => 'Baby';

  @override
  String get categoryPets => 'Huisdieren';

  @override
  String get categoryOther => 'Overig';

  @override
  String serverInUse(String server) {
    return 'Server: $server';
  }

  @override
  String get changeServer => 'Server wijzigen';

  @override
  String get chooseServerTitle => 'Kies een server';

  @override
  String get chooseServerSubtitle =>
      'Hoomly werkt met elke Hoomly-server. Vul het adres in dat je gezin gebruikt.';

  @override
  String currentServerLabel(String server) {
    return 'Verbonden met $server';
  }

  @override
  String get serverAddressLabel => 'Serveradres';

  @override
  String get connectButton => 'Verbinden';

  @override
  String useDefaultServer(String server) {
    return '$server gebruiken';
  }

  @override
  String get serverInvalidAddress => 'Dat is geen geldig adres.';

  @override
  String get serverNotFound => 'Op dit adres antwoordt geen Hoomly-server.';

  @override
  String get serverTooOld =>
      'Deze server draait een oudere versie van Hoomly dan deze app ondersteunt. Vraag de beheerder om hem bij te werken.';

  @override
  String get appTooOld =>
      'Deze server heeft een nieuwere versie van de app nodig. Werk Hoomly bij.';

  @override
  String switchServerTitle(String server) {
    return 'Overschakelen naar $server?';
  }

  @override
  String get switchServerMessage =>
      'Je wordt afgemeld en de gegevens op dit toestel worden gewist.';

  @override
  String get switchButton => 'Overschakelen';

  @override
  String get aboutTitle => 'Over Hoomly';

  @override
  String get aboutText =>
      'Hoomly is een privé-gezinsapp. De gegevens van je huishouden staan op de Hoomly-server die je kiest.';

  @override
  String appVersionLabel(String version) {
    return 'App-versie $version';
  }

  @override
  String serverApiLevel(String level) {
    return 'API-niveau $level';
  }

  @override
  String get licensesButton => 'Opensourcelicenties';

  @override
  String get inviteCodeOptionalLabel => 'Uitnodigingscode (optioneel)';

  @override
  String get signUpInviteHint =>
      'Deze server vraagt een uitnodigingscode van een huishouden. Vraag ze aan iemand van je gezin.';

  @override
  String signUpWillJoin(String household) {
    return 'Je wordt lid van $household.';
  }

  @override
  String get errorInviteRequired =>
      'Deze server aanvaardt alleen nieuwe accounts met een uitnodigingscode van een huishouden.';

  @override
  String get tasksFilterMine => 'Van mij';

  @override
  String get tasksFilterEveryone => 'Iedereen';

  @override
  String get tasksFilterOverdue => 'Te laat';

  @override
  String get tasksFilterDone => 'Klaar';

  @override
  String get tasksEmptyMine => 'Niets aan jou toegewezen.';

  @override
  String get tasksEmptyEveryone => 'Geen open taken. Voeg er een toe met +.';

  @override
  String get tasksEmptyOverdue => 'Niets te laat.';

  @override
  String get tasksEmptyDone => 'Afgevinkte taken blijven hier 30 dagen staan.';

  @override
  String get taskNew => 'Nieuwe taak';

  @override
  String get taskEdit => 'Taak bewerken';

  @override
  String get taskTitleLabel => 'Wat moet er gebeuren?';

  @override
  String get taskNotesLabel => 'Notities';

  @override
  String get taskAssigneeLabel => 'Wie';

  @override
  String get taskAssigneeAnyone => 'Iemand';

  @override
  String get taskDueLabel => 'Wanneer';

  @override
  String get taskDueNone => 'Geen datum';

  @override
  String get taskDueToday => 'Vandaag';

  @override
  String get taskDueTomorrow => 'Morgen';

  @override
  String get taskDueYesterday => 'Gisteren';

  @override
  String get taskDuePick => 'Kies een datum';

  @override
  String get taskTimeAdd => 'Tijdstip toevoegen';

  @override
  String get taskTimeRemove => 'Tijdstip wissen';

  @override
  String get taskRepeatLabel => 'Herhalen';

  @override
  String get taskRepeatNone => 'Nooit';

  @override
  String get taskRepeatDaily => 'Dagelijks';

  @override
  String get taskRepeatWeekly => 'Wekelijks';

  @override
  String get taskRepeatMonthly => 'Maandelijks';

  @override
  String get taskRepeatHint =>
      'Als je ze afvinkt, komt de volgende er meteen bij.';

  @override
  String get taskDelete => 'Taak verwijderen';

  @override
  String get taskOverdue => 'Te laat';

  @override
  String get undoButton => 'Ongedaan maken';

  @override
  String taskDoneMessage(String title) {
    return 'Klaar: $title';
  }

  @override
  String taskDoneBy(String name) {
    return 'Gedaan door $name';
  }

  @override
  String taskAssignedTo(String name) {
    return 'Toegewezen aan $name';
  }

  @override
  String taskCheckOff(String title) {
    return '$title afvinken';
  }

  @override
  String taskReopen(String title) {
    return '$title heropenen';
  }

  @override
  String taskRepeats(String recurrence) {
    return 'Herhaalt: $recurrence';
  }

  @override
  String get recipesSearchHint => 'Recepten zoeken';

  @override
  String get recipesFavorites => 'Favorieten';

  @override
  String get recipesEmpty => 'Nog geen recepten. Voeg je eerste toe met +.';

  @override
  String get recipesNoMatch => 'Geen recepten gevonden.';

  @override
  String get recipesOffline =>
      'Offline. Je kunt recepten lezen; wijzigen kan als je weer verbonden bent.';

  @override
  String get recipeNew => 'Nieuw recept';

  @override
  String get recipeEdit => 'Recept bewerken';

  @override
  String get recipeDelete => 'Recept verwijderen';

  @override
  String recipeDeleteConfirm(String title) {
    return '“$title” verwijderen?';
  }

  @override
  String get recipeNotFound => 'Dit recept bestaat niet meer.';

  @override
  String get recipeFavoriteAdd => 'Aan favorieten toevoegen';

  @override
  String get recipeFavoriteRemove => 'Uit favorieten halen';

  @override
  String recipeDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String recipeDurationHours(int hours) {
    return '$hours u';
  }

  @override
  String recipeDurationHoursMinutes(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String get recipePrepTime => 'Voorbereiden';

  @override
  String get recipeCookTime => 'Koken';

  @override
  String recipeServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personen',
      one: '1 persoon',
    );
    return '$_temp0';
  }

  @override
  String get recipeServingsFewer => 'Minder personen';

  @override
  String get recipeServingsMore => 'Meer personen';

  @override
  String get recipeIngredients => 'Ingrediënten';

  @override
  String get recipeSteps => 'Bereiding';

  @override
  String recipeStepNumber(int number) {
    return 'Stap $number';
  }

  @override
  String get recipeNoIngredients => 'Nog geen ingrediënten.';

  @override
  String get recipeNoSteps => 'Nog geen stappen.';

  @override
  String get recipeAddToList => 'Op de lijst';

  @override
  String get recipeStartCooking => 'Begin met koken';

  @override
  String get recipeTitleLabel => 'Titel';

  @override
  String get recipeDescriptionLabel => 'Beschrijving';

  @override
  String get recipePrepMinutesLabel => 'Voorbereiden (min)';

  @override
  String get recipeCookMinutesLabel => 'Koken (min)';

  @override
  String get recipeServingsLabel => 'Personen';

  @override
  String get recipeTagsLabel => 'Labels';

  @override
  String get recipeTagHint => 'Label toevoegen, bv. Vegetarisch';

  @override
  String get recipeAddTag => 'Label toevoegen';

  @override
  String recipeRemoveTag(String tag) {
    return '$tag verwijderen';
  }

  @override
  String get recipeQuantityLabel => 'Hoeveelheid';

  @override
  String get recipeUnitLabel => 'Eenheid';

  @override
  String get recipeIngredientLabel => 'Ingrediënt';

  @override
  String get recipeNoteLabel => 'Opmerking, bv. fijngesneden';

  @override
  String get recipeQuantityInvalid => 'Geen getal';

  @override
  String get recipeAddIngredient => 'Ingrediënt toevoegen';

  @override
  String get recipeRemoveIngredient => 'Ingrediënt verwijderen';

  @override
  String get recipeAddStep => 'Stap toevoegen';

  @override
  String get recipeRemoveStep => 'Stap verwijderen';

  @override
  String get recipeMoveStepUp => 'Stap omhoog';

  @override
  String get recipePhotoAdd => 'Foto toevoegen';

  @override
  String get recipePhotoChange => 'Foto wijzigen';

  @override
  String get recipePhotoRemove => 'Foto verwijderen';

  @override
  String get recipePhotoCamera => 'Foto maken';

  @override
  String get recipePhotoGallery => 'Foto kiezen';

  @override
  String get recipePhotoFailed => 'Het recept is bewaard, maar de foto niet.';

  @override
  String recipePhotoLabel(String title) {
    return 'Foto van $title';
  }

  @override
  String get recipeDiscardChanges => 'Wijzigingen weggooien?';

  @override
  String get recipeDiscardButton => 'Weggooien';

  @override
  String cookingStepOf(int number, int total) {
    return 'Stap $number van $total';
  }

  @override
  String get cookingPrevious => 'Vorige';

  @override
  String get cookingNext => 'Volgende';

  @override
  String get cookingDone => 'Klaar';

  @override
  String get cookingClose => 'Kookmodus sluiten';

  @override
  String get recipeAddToListTitle => 'Op de boodschappenlijst zetten';

  @override
  String recipeAddItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items toevoegen',
      one: '1 item toevoegen',
      zero: 'Niets gekozen',
    );
    return '$_temp0';
  }

  @override
  String recipeAddedToList(int count, String list) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items op $list gezet',
      one: '1 item op $list gezet',
      zero: 'Alles stond al op $list',
    );
    return '$_temp0';
  }

  @override
  String get homeRecipesSubtitle => 'Het receptenboek van je huishouden';

  @override
  String get mealsTitle => 'Weekmenu';

  @override
  String get mealsThisWeek => 'Deze week';

  @override
  String get mealsNextWeek => 'Volgende week';

  @override
  String get mealsLastWeek => 'Vorige week';

  @override
  String get mealsBackToThisWeek => 'Terug naar deze week';

  @override
  String get mealsToday => 'Vandaag';

  @override
  String get mealsOffline =>
      'Offline. Je ziet de weken die je al opende; wijzigen kan pas met verbinding.';

  @override
  String get mealSlotBreakfast => 'Ontbijt';

  @override
  String get mealSlotLunch => 'Lunch';

  @override
  String get mealSlotDinner => 'Avondeten';

  @override
  String get mealPlanBreakfast => 'Ontbijt plannen';

  @override
  String get mealPlanLunch => 'Lunch plannen';

  @override
  String get mealPlanDinner => 'Avondeten plannen';

  @override
  String get mealNothingPlanned => 'Niets gepland';

  @override
  String get mealOpenRecipe => 'Recept openen';

  @override
  String get mealPrepAheadLabel => 'Vooraf doen';

  @override
  String get mealPrepAheadHint => 'Bijv. de kip uit de diepvries halen';

  @override
  String get mealFromRecipe => 'Recept';

  @override
  String get mealTextHint => 'Typ een maaltijd of zoek een recept';

  @override
  String get mealRecipeSuggestions => 'Uit je recepten';

  @override
  String get mealClearRecipe => 'Als gewone tekst gebruiken';

  @override
  String get mealTextLabel => 'Wat staat er op het menu?';

  @override
  String get mealDayLabel => 'Dag';

  @override
  String get mealServingsLabel => 'Porties';

  @override
  String get mealSwap => 'Wisselen met een andere dag';

  @override
  String get mealSwapPick => 'Wisselen met welke dag?';

  @override
  String get mealRemove => 'Uit het weekmenu halen';

  @override
  String get mealRecipesButton => 'Recepten';

  @override
  String get mealSlotsButton => 'Te plannen maaltijden';

  @override
  String get mealSlotsHint =>
      'Avondeten plan je altijd. Zet ontbijt en lunch aan om die ook te plannen.';

  @override
  String mealDayMeal(String day, String meal) {
    return '$day: $meal';
  }

  @override
  String get errorFilmDataUnavailable =>
      'De filmgegevens zijn nu niet bereikbaar. Probeer het later opnieuw.';

  @override
  String get watchOffline =>
      'Offline. Je ziet de kijklijst; wijzigen kan pas met verbinding.';

  @override
  String get watchStatusWant => 'Wil ik zien';

  @override
  String get watchStatusWatching => 'Aan het kijken';

  @override
  String get watchStatusWatched => 'Gezien';

  @override
  String get watchSearchButton => 'Zoek een film of serie';

  @override
  String get watchSearchHint => 'Titel van een film of serie';

  @override
  String get watchSearchPrompt => 'Typ een titel om te zoeken.';

  @override
  String watchSearchNoResults(String query) {
    return 'Niets gevonden voor “$query”.';
  }

  @override
  String watchAdd(String title) {
    return '$title op de kijklijst zetten';
  }

  @override
  String watchAdded(String title) {
    return '$title staat op de kijklijst.';
  }

  @override
  String get watchOnList => 'Op de lijst';

  @override
  String get watchTypeMovie => 'Film';

  @override
  String get watchTypeSeries => 'Serie';

  @override
  String watchRatingLabel(String rating) {
    return 'Beoordeeld met $rating op 10';
  }

  @override
  String watchAddedBy(String name) {
    return 'Toegevoegd door $name';
  }

  @override
  String get watchPickButton => 'Kies iets voor vanavond';

  @override
  String get watchPickTitle => 'Vanavond';

  @override
  String get watchPickAnother => 'Kies iets anders';

  @override
  String get watchStartWatching => 'Beginnen met kijken';

  @override
  String get watchEmptyWant =>
      'Nog niets om te kijken. Zoek een film of serie om toe te voegen.';

  @override
  String get watchEmptyWatching =>
      'Niets bezig. Zet een titel hier als je begint met kijken.';

  @override
  String get watchEmptyWatched => 'Nog niets gezien.';

  @override
  String get watchHouseholdRating => 'Onze beoordeling';

  @override
  String watchHouseholdRatingValue(int count) {
    return 'Onze beoordeling: $count van 5';
  }

  @override
  String watchRateStars(int count) {
    return '$count van 5 geven';
  }

  @override
  String get watchClearRating => 'Beoordeling wissen';

  @override
  String get watchRemove => 'Van de kijklijst halen';

  @override
  String watchRemoved(String title) {
    return '$title is van de kijklijst gehaald.';
  }

  @override
  String get tmdbAttribution =>
      'Dit product gebruikt de TMDB API, maar wordt niet onderschreven of gecertificeerd door TMDB.';

  @override
  String get dashboardTonight => 'Vanavond';

  @override
  String get dashboardNothingPlanned => 'Nog niets gepland voor vanavond.';

  @override
  String get dashboardOpenRecipe => 'Recept openen';

  @override
  String dashboardTasksToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count taken vandaag',
      one: '1 taak vandaag',
      zero: 'Niets voor vandaag',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTodayTitle => 'Taken voor vandaag';

  @override
  String get dashboardNoTasksToday => 'Niets te doen vandaag.';

  @override
  String get dashboardAllTasks => 'Alle taken';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountTitle => 'Je account verwijderen?';

  @override
  String get deleteAccountConfirm =>
      'Hiermee verwijder je je account voorgoed. Huishoudens waar je het enige lid bent, worden verwijderd met al hun lijsten, recepten, taken en foto\'s. In andere huishoudens wordt iemand anders eigenaar. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get deleteAccountButton => 'Definitief verwijderen';

  @override
  String get accountDeleted => 'Je account is verwijderd.';

  @override
  String get orDivider => 'of';

  @override
  String get continueWithApple => 'Doorgaan met Apple';

  @override
  String get continueWithGoogle => 'Doorgaan met Google';

  @override
  String get useAnotherGoogleAccount => 'Ander Google-account gebruiken';

  @override
  String get signInMethodsTitle => 'Aanmeldmethoden';

  @override
  String get signInMethodsHint =>
      'Koppel Apple of Google één keer, dan melden ze je aan bij dit account.';

  @override
  String signInMethodHint(String provider) {
    return 'Koppel $provider één keer, dan kun je er voortaan mee aanmelden bij dit account.';
  }

  @override
  String get linkButton => 'Koppelen';

  @override
  String get signInMethodLinkedLabel => 'Gekoppeld';

  @override
  String signInMethodLinked(String provider) {
    return '$provider is nu gekoppeld aan je account.';
  }

  @override
  String get errorAlreadyLinked =>
      'Dit Apple- of Google-account hoort al bij een ander Hoomly-account.';

  @override
  String seasonalNightsUntilChristmas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count keer slapen tot Kerstmis',
      one: 'Nog 1 keer slapen tot Kerstmis',
    );
    return '$_temp0';
  }

  @override
  String get seasonalMerryChristmas => 'Vrolijk kerstfeest';

  @override
  String get seasonalHappyHolidays => 'Fijne feestdagen';

  @override
  String seasonalHoursUntilNewYear(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count uur tot $year',
      one: 'Nog 1 uur tot $year',
    );
    return '$_temp0';
  }

  @override
  String get seasonalHappyNewYear => 'Gelukkig nieuwjaar!';

  @override
  String get seasonalLightsLabel => 'Lichtjes laten flikkeren';

  @override
  String get settingsSeasonalTitle => 'Feestversiering';

  @override
  String get settingsSeasonalSubtitle =>
      'Lichtjes, sneeuw en vuurwerk rond de feestdagen';

  @override
  String get tabMore => 'Meer';

  @override
  String get moreTitle => 'Meer';

  @override
  String get moreCalendarSubtitle => 'De agenda van je telefoon';

  @override
  String get moreWatchSubtitle => 'Films en series om samen te kijken';

  @override
  String get moreSettingsSubtitle => 'Account, huishouden, taal';

  @override
  String get calendarTitle => 'Agenda';

  @override
  String get calendarConnectTitle => 'Zie je dag in één oogopslag';

  @override
  String get calendarConnectBody =>
      'Hoomly leest de agenda\'s van je telefoon om afspraken van vandaag te tonen en drukke avonden te markeren terwijl je maaltijden plant. Dit blijft op je telefoon en wordt nooit met je huishouden gedeeld.';

  @override
  String get calendarConnectButton => 'Toegang tot agenda toestaan';

  @override
  String get calendarDeniedBody =>
      'Toegang tot de agenda staat uit voor Hoomly. Zet die aan in de instellingen van je telefoon om je afspraken hier te zien.';

  @override
  String get calendarOpenSettings => 'Instellingen openen';

  @override
  String get calendarNothingPlanned => 'Niets gepland';

  @override
  String get calendarAllDay => 'Hele dag';

  @override
  String get calendarAddEvent => 'Afspraak toevoegen';

  @override
  String get calendarChoose => 'Kies agenda\'s';

  @override
  String get calendarChooseHint =>
      'Kies welke agenda\'s Hoomly toont. Dit blijft op deze telefoon.';

  @override
  String get calendarPreviousMonth => 'Vorige maand';

  @override
  String get calendarNextMonth => 'Volgende maand';

  @override
  String get calendarBusyEvening => 'Drukke avond';

  @override
  String calendarBusyEveningAt(String title, String time) {
    return 'Drukke avond: $title $time';
  }

  @override
  String calendarMoreCount(int count) {
    return '+$count meer';
  }

  @override
  String calendarEveningOf(String date) {
    return 'Avond van $date';
  }

  @override
  String get calendarAddToCalendar => 'Zet in agenda';

  @override
  String calendarMealEventTitle(String meal, String title) {
    return '$meal: $title';
  }

  @override
  String get calendarOpenFailed => 'Kon de agenda niet openen';

  @override
  String get homeCalendarToday => 'Vandaag in je agenda';

  @override
  String get homeCalendarNothing => 'Niets in je agenda vandaag';

  @override
  String get homeCalendarConnect => 'Toon de afspraken van vandaag';

  @override
  String get homeCalendarDone => 'Niets meer vandaag';

  @override
  String get notifyTaskDueTitle => 'Taken die vandaag moeten of te laat zijn';

  @override
  String get notifyTaskDueSubtitle =>
      'Een melding de ochtend dat een taak moet (of 30 minuten voor het tijdstip) en de ochtend erna als hij nog openstaat';
}
