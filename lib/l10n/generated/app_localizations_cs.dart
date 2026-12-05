// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get loginEmailLabel => 'E-mail';

  @override
  String get loginEmailInvalid => 'Zadejte platný e-mail';

  @override
  String get loginPasswordLabel => 'Heslo';

  @override
  String get loginPasswordTooShort => 'Minimálně 6 znaků';

  @override
  String get loginSubmitButton => 'Přihlásit se';

  @override
  String get loginNoAccount => 'Nemáte účet? Zaregistrujte se';

  @override
  String get loginGenericError =>
      'Přihlášení se nezdařilo. Zkontrolujte připojení k internetu.';

  @override
  String get registerTitle => 'Registrace';

  @override
  String get registerEstablishmentSectionTitle => 'Registrace podniku';

  @override
  String get registerFullNameLabel => 'Jméno';

  @override
  String get registerFullNameRequired => 'Zadejte jméno';

  @override
  String get registerPhoneLabel => 'Telefon';

  @override
  String get registerPhoneRequired => 'Zadejte telefon';

  @override
  String get registerYourEstablishmentTitle => 'Váš podnik';

  @override
  String get registerIcoLabel => 'IČO';

  @override
  String get registerIcoHint => '8 číslic';

  @override
  String get registerIcoInvalid => 'Zadejte platné IČO (8 číslic)';

  @override
  String get registerEstablishmentNameLabel => 'Název podniku';

  @override
  String get registerEstablishmentNameHint =>
      'Doplní se z ARES, nebo zadejte ručně';

  @override
  String get registerEstablishmentNameRequired => 'Zadejte název podniku';

  @override
  String get registerAddressLabel => 'Adresa';

  @override
  String get registerAddressRequired => 'Zadejte adresu podniku';

  @override
  String get registerSubmitButton => 'Zaregistrovat se';

  @override
  String get registerIcoNotFoundInAres =>
      'Organizaci jsme v ARES nenašli — vyplňte název a adresu ručně.';

  @override
  String get registerIcoFoundInAres => 'Údaje byly načteny z ARES.';

  @override
  String get registerEmailConfirmationNeeded =>
      'Registrace je téměř dokončena! Potvrďte e-mail odkazem z dopisu a poté se přihlaste.';

  @override
  String get registerGenericError =>
      'Registrace se nezdařila. Zkontrolujte zadané údaje a připojení k internetu.';

  @override
  String get registerIcoAlreadyRegistered =>
      'Podnik s tímto IČO je již v systému zaregistrován. Obraťte se na administrátora servisní společnosti.';

  @override
  String get registerEmailAlreadyRegistered =>
      'Uživatel s tímto e-mailem je již zaregistrován.';

  @override
  String get authGateProfileNotFound =>
      'Nepodařilo se najít profil uživatele.\nRegistrace zřejmě není dokončena — potvrďte e-mail.';

  @override
  String get authGateSignOutRetry => 'Odhlásit se a zkusit znovu';

  @override
  String get statusRequestNew => 'Nová';

  @override
  String get statusRequestScheduled => 'Domluven čas';

  @override
  String get statusRequestDone => 'Hotovo';

  @override
  String get statusRequestCancelled => 'Zrušeno';

  @override
  String get statusEquipmentActive => 'Funguje';

  @override
  String get statusEquipmentInRepair => 'V opravě';

  @override
  String get statusEquipmentDecommissioned => 'Vyřazeno';

  @override
  String get adminHomeActiveTab => 'Aktivní zakázky';

  @override
  String get adminHomeDoneTab => 'Dokončené zakázky';

  @override
  String get adminHomeClientsTab => 'Klienti';

  @override
  String get signOutTooltip => 'Odhlásit se';

  @override
  String get navActive => 'Aktivní';

  @override
  String get navDone => 'Dokončené';

  @override
  String requestsLoadError(String error) {
    return 'Nepodařilo se načíst zakázky: $error';
  }

  @override
  String get noActiveRequests => 'Zatím žádné aktivní zakázky';

  @override
  String get noDoneRequests => 'Zatím žádné dokončené zakázky';

  @override
  String get mapsOpenError => 'Nepodařilo se otevřít mapy';

  @override
  String get callError => 'Nepodařilo se zahájit hovor';

  @override
  String visitLabel(String time) {
    return 'Návštěva: $time';
  }

  @override
  String establishmentsLoadError(String error) {
    return 'Nepodařilo se načíst podniky: $error';
  }

  @override
  String get noEstablishments => 'Zatím žádné podniky';

  @override
  String get requestFallbackTitle => 'Zakázka';

  @override
  String requestDetailTitle(String id) {
    return 'Zakázka #$id';
  }

  @override
  String get chatWithClient => 'Chat s klientem';

  @override
  String get clientLabel => 'Klient';

  @override
  String get equipmentLabel => 'Vybavení';

  @override
  String get notSpecified => 'Neuvedeno';

  @override
  String get descriptionLabel => 'Popis';

  @override
  String get assignTimeButton => 'Naplánovat čas';

  @override
  String changeTimeButton(String time) {
    return 'Změnit čas ($time)';
  }

  @override
  String get technicianCommentTitle => 'Poznámka technika';

  @override
  String get technicianCommentHint => 'Co bylo uděláno, co bylo vyměněno...';

  @override
  String get saveCommentButton => 'Uložit poznámku';

  @override
  String get markDoneButton => 'Označit jako dokončeno';

  @override
  String get cancelRequestButton => 'Zrušit zakázku';

  @override
  String get cancelRequestDialogTitle => 'Zrušit zakázku?';

  @override
  String get cancelRequestDialogContent =>
      'Tuto akci bude možné vrátit zpět jen ručně v databázi.';

  @override
  String get cancelRequestDialogDismiss => 'Nerušit';

  @override
  String get saveChangesError => 'Nepodařilo se uložit změny';

  @override
  String get chatWithTechnician => 'Chat s technikem';

  @override
  String get technicianName => 'Technik';

  @override
  String get visitTimeLabel => 'Čas návštěvy';

  @override
  String get chatSendError => 'Nepodařilo se odeslat zprávu';

  @override
  String chatTitle(String title) {
    return 'Chat · $title';
  }

  @override
  String chatLoadError(String error) {
    return 'Nepodařilo se načíst chat: $error';
  }

  @override
  String get chatEmpty => 'Zatím žádné zprávy — napište první';

  @override
  String get chatMessageHint => 'Zpráva...';

  @override
  String get addEquipmentTooltip => 'Přidat vybavení';

  @override
  String get entranceSectionTitle => 'Vstup';

  @override
  String get photoSaveError => 'Nepodařilo se uložit fotku';

  @override
  String get photoDeleteError => 'Nepodařilo se smazat fotku';

  @override
  String get addEntrancePhotoLabel => 'Přidat fotku vstupu';

  @override
  String equipmentLoadError(String error) {
    return 'Nepodařilo se načíst vybavení: $error';
  }

  @override
  String get noEquipmentYet => 'Zatím nebylo přidáno žádné vybavení';

  @override
  String get equipmentFormEditTitle => 'Upravit vybavení';

  @override
  String get equipmentFormNewTitle => 'Nové vybavení';

  @override
  String get equipmentTypeSectionTitle => 'Typ vybavení';

  @override
  String get equipmentSubtypeSectionTitle => 'Druh vybavení';

  @override
  String get equipmentTypeOther => 'Jiné';

  @override
  String get equipmentTypeRequired => 'Vyberte typ vybavení';

  @override
  String get equipmentTypeCustomLabel => 'Uveďte typ vybavení';

  @override
  String get equipmentTypeCustomRequired => 'Zadejte typ vybavení';

  @override
  String get modelLabel => 'Model';

  @override
  String get stickerPhotoSectionTitle => 'Fotka štítku';

  @override
  String get stickerPhotoHint =>
      'Vyfoťte štítek na vybavení — kód zadávat nemusíte.';

  @override
  String get equipmentPhotosSectionTitle => 'Fotky vybavení';

  @override
  String get statusDropdownLabel => 'Stav';

  @override
  String get installedAtNotSet => 'Datum instalace neuvedeno';

  @override
  String installedAtSet(String date) {
    return 'Instalováno: $date';
  }

  @override
  String get saveButton => 'Uložit';

  @override
  String equipmentSaveError(String error) {
    return 'Nepodařilo se uložit vybavení: $error';
  }

  @override
  String get cameraOption => 'Fotoaparát';

  @override
  String get galleryOption => 'Galerie';

  @override
  String get languageSwitcherTooltip => 'Jazyk';

  @override
  String get systemLanguageOption => 'Jako v systému';

  @override
  String get equipmentTypeFridge => 'Lednice';

  @override
  String get equipmentTypeFreezer => 'Mrazničky';

  @override
  String get equipmentTypeCombiOven => 'Konvektomaty';

  @override
  String get equipmentTypeStove => 'Sporáky';

  @override
  String get equipmentTypeDishwasher => 'Myčky nádobí';

  @override
  String get equipmentTypeGrill => 'Grily';

  @override
  String get equipmentTypeCoffeeMachine => 'Kávovary';

  @override
  String get equipmentTypeMixer => 'Mixéry';

  @override
  String get equipmentTypeCuttingTable => 'Krájecí stůl';

  @override
  String get equipmentCategoryThermal => 'Tepelná technika';

  @override
  String get equipmentCategoryRefrigeration => 'Chladicí technika';

  @override
  String get equipmentCategoryDishwashing => 'Mycí technika';

  @override
  String get equipmentCategoryFoodPrep => 'Příprava potravin';

  @override
  String get equipmentCategoryPizzaBakery => 'Pizza & pekárna';

  @override
  String get equipmentCategoryBar => 'Barová technika';

  @override
  String get equipmentCategoryWater => 'Úprava vody';

  @override
  String get equipmentTypeOven => 'Pece';

  @override
  String get equipmentTypeFryer => 'Fritézy';

  @override
  String get equipmentTypeSalamander => 'Salamandry';

  @override
  String get equipmentTypeBainMarie => 'Marmity';

  @override
  String get equipmentTypeMicrowave => 'Mikrovlnky';

  @override
  String get equipmentTypeColdTable => 'Chladicí stoly';

  @override
  String get equipmentTypeDisplayCase => 'Vitríny';

  @override
  String get equipmentTypeBlastChiller => 'Šokery';

  @override
  String get equipmentTypeGlasswasher => 'Myčky skla';

  @override
  String get equipmentTypeHoodDishwasher => 'Kapotové myčky';

  @override
  String get equipmentTypeConveyorDishwasher => 'Pásové myčky';

  @override
  String get equipmentTypeMeatGrinder => 'Mlýnky na maso';

  @override
  String get equipmentTypeSlicer => 'Kráječe';

  @override
  String get equipmentTypeVegetableCutter => 'Kráječe zeleniny';

  @override
  String get equipmentTypeCutter => 'Kutry';

  @override
  String get equipmentTypeBlender => 'Tyčové mixéry';

  @override
  String get equipmentTypePizzaOven => 'Pizza pece';

  @override
  String get equipmentTypeDoughMixer => 'Hnětače těsta';

  @override
  String get equipmentTypeDoughSheeter => 'Válcovačky těsta';

  @override
  String get equipmentTypeProvingCabinet => 'Kynárny';

  @override
  String get equipmentTypeCoffeeGrinder => 'Mlýnky na kávu';

  @override
  String get equipmentTypeIceMaker => 'Výrobníky ledu';

  @override
  String get equipmentTypeDrinkCooler => 'Chladiče nápojů';

  @override
  String get equipmentTypePostMix => 'Postmixy';

  @override
  String get equipmentTypeWaterSoftener => 'Změkčovače vody';

  @override
  String get equipmentTypeWaterFilter => 'Filtry';

  @override
  String get equipmentTypePump => 'Čerpadla';

  @override
  String get equipmentTypeReverseOsmosis => 'Reverzní osmóza';

  @override
  String get clientEquipmentTab => 'Moje vybavení';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profilePersonalDataTitle => 'Osobní údaje';

  @override
  String get profileSaved => 'Údaje uloženy';

  @override
  String get profileSaveError => 'Nepodařilo se uložit údaje';

  @override
  String get profileEmailSectionTitle => 'E-mail';

  @override
  String get profileEmailHint =>
      'Po změně e-mailu může být potřeba potvrzení odkazem z dopisu.';

  @override
  String get profileChangeEmailButton => 'Změnit e-mail';

  @override
  String get emailChangeRequested =>
      'Žádost odeslána. Zkontrolujte poštu, pokud je potřeba potvrzení.';

  @override
  String get emailChangeError => 'Nepodařilo se změnit e-mail';

  @override
  String get profilePasswordSectionTitle => 'Heslo';

  @override
  String get profileNewPasswordLabel => 'Nové heslo';

  @override
  String get profileChangePasswordButton => 'Změnit heslo';

  @override
  String get passwordChanged => 'Heslo bylo změněno';

  @override
  String get passwordChangeError => 'Nepodařilo se změnit heslo';

  @override
  String get clientCreateRequestButton => 'Vytvořit žádost o opravu';

  @override
  String get createRequestTitle => 'Nová žádost';

  @override
  String get createRequestTypeSectionTitle => 'Typ vybavení';

  @override
  String get createRequestEquipmentSectionTitle => 'Vybavení';

  @override
  String get createRequestEquipmentRequired => 'Vyberte vybavení';

  @override
  String get createRequestDescriptionSectionTitle => 'Popište problém';

  @override
  String get createRequestDescriptionHint => 'Stručně popište, co se stalo';

  @override
  String get createRequestDescriptionRequired => 'Přidejte popis problému';

  @override
  String get createRequestSubmitButton => 'Odeslat žádost';

  @override
  String createRequestError(String error) {
    return 'Nepodařilo se vytvořit žádost: $error';
  }

  @override
  String get establishmentSwitcherTooltip => 'Přepnout podnik';

  @override
  String get establishmentSwitcherAddNew => 'Přidat podnik';

  @override
  String get addEstablishmentTitle => 'Nový podnik';

  @override
  String get addEstablishmentPhoneLabel => 'Kontaktní telefon podniku';

  @override
  String get addEstablishmentPhoneRequired => 'Zadejte kontaktní telefon';

  @override
  String get addEstablishmentSubmitButton => 'Přidat';

  @override
  String get addEstablishmentGenericError =>
      'Nepodařilo se přidat podnik. Zkontrolujte zadané údaje a připojení k internetu.';

  @override
  String get markDoneDialogTitle => 'Uzavřít zakázku';

  @override
  String get markDoneRepairCostLabel => 'Cena opravy';

  @override
  String get markDonePartsCostLabel => 'Cena náhradních dílů';

  @override
  String get markDoneCostRequired => 'Zadejte částku';

  @override
  String get markDoneCostInvalid => 'Zadejte platnou částku';

  @override
  String get markDoneDialogCancel => 'Zrušit';

  @override
  String get markDoneDialogConfirm => 'Uzavřít zakázku';

  @override
  String get requestCostRepairLabel => 'Oprava';

  @override
  String get requestCostPartsLabel => 'Díly';

  @override
  String get adminHomeStatsTab => 'Statistika';

  @override
  String get statsPeriodWeek => 'Týden';

  @override
  String get statsPeriodMonth => 'Měsíc';

  @override
  String get statsPeriodYear => 'Rok';

  @override
  String get statsPeriodCustom => 'Vlastní období';

  @override
  String get statsClosedCount => 'Uzavřené zakázky';

  @override
  String get statsRevenue => 'Příjem';

  @override
  String get statsExpenses => 'Výdaje';

  @override
  String get statsProfit => 'Zisk';

  @override
  String statsLoadError(String error) {
    return 'Nepodařilo se načíst statistiku: $error';
  }

  @override
  String get searchByAddressOrPhoneHint => 'Hledat podle adresy nebo telefonu';

  @override
  String get searchNoResults => 'Nic nenalezeno';

  @override
  String get callUsTooltip => 'Zavolejte nám';

  @override
  String get loginForgotPassword => 'Zapomněli jste heslo?';

  @override
  String get forgotPasswordTitle => 'Obnovení hesla';

  @override
  String get forgotPasswordHint =>
      'Zadejte email, se kterým jste se zaregistrovali — pošleme na něj odkaz pro obnovení hesla.';

  @override
  String get forgotPasswordSubmitButton => 'Odeslat odkaz';

  @override
  String get forgotPasswordSentMessage =>
      'Pokud je tento email zaregistrován, byl na něj odeslán odkaz pro obnovení hesla. Zkontrolujte poštu (i složku Spam).';

  @override
  String get forgotPasswordBackToLogin => 'Zpět na přihlášení';

  @override
  String get forgotPasswordGenericError =>
      'Nepodařilo se odeslat email. Zkontrolujte připojení k internetu.';

  @override
  String get resetPasswordTitle => 'Nové heslo';

  @override
  String get resetPasswordHint => 'Nastavte nové heslo pro přihlášení.';

  @override
  String get resetPasswordConfirmLabel => 'Zopakujte heslo';

  @override
  String get resetPasswordMismatch => 'Hesla se neshodují';

  @override
  String get resetPasswordSubmitButton => 'Uložit heslo';

  @override
  String get resetPasswordGenericError =>
      'Nepodařilo se uložit heslo. Zkuste odkaz pro obnovení odeslat znovu.';

  @override
  String get registerPrivacyConsentPrefix => 'Souhlasím se';

  @override
  String get registerPrivacyConsentLinkText => 'zpracováním osobních údajů';

  @override
  String get registerPrivacyConsentRequired =>
      'Je třeba potvrdit souhlas se zpracováním osobních údajů';

  @override
  String get privacyPolicyTitle => 'Zásady ochrany osobních údajů';

  @override
  String get privacyPolicyPlaceholder =>
      'Text zásad zpracování osobních údajů bude doplněn později. S dotazy ohledně zpracování údajů se obraťte na administrátora služby.';

  @override
  String get deleteAccountSectionTitle => 'Smazání účtu';

  @override
  String get deleteAccountHint =>
      'Osobní údaje (jméno, telefon) budou smazány a přihlášení už nebude možné. Historie vašich zakázek zůstane v systému bez vazby na jméno — potřebujeme ji pro účetnictví.';

  @override
  String get deleteAccountButton => 'Smazat účet';

  @override
  String get deleteAccountDialogTitle => 'Smazat účet?';

  @override
  String get deleteAccountDialogContent =>
      'Tuto akci nelze vrátit zpět. Osobní údaje budou smazány a přihlášení už nebude možné.';

  @override
  String get deleteAccountDialogCancel => 'Zrušit';

  @override
  String get deleteAccountDialogConfirm => 'Smazat';

  @override
  String get deleteAccountError =>
      'Účet se nepodařilo smazat. Zkuste to znovu nebo nás kontaktujte.';

  @override
  String get plannerTitle => 'Plánovač';

  @override
  String get plannerToday => 'Dnes';

  @override
  String get plannerUnassignedTitle => 'Čeká na přiřazení';

  @override
  String get plannerUnassignedEmpty => 'Všechny požadavky jsou rozdělené';

  @override
  String get plannerNoTechnicians => 'Zatím nemáte žádné techniky. Přidejte je, aby se zobrazil plán.';

  @override
  String get plannerLoadError => 'Plán se nepodařilo načíst';

  @override
  String get plannerRetry => 'Zkusit znovu';

  @override
  String get plannerPickRequestTitle => 'Který požadavek naplánovat?';

  @override
  String get techniciansTitle => 'Technici';

  @override
  String get technicianAddButton => 'Přidat technika';

  @override
  String get technicianLabel => 'Technik';

  @override
  String get technicianNameLabel => 'Jméno';

  @override
  String get technicianNameRequired => 'Zadejte jméno';

  @override
  String get technicianPhoneLabel => 'Telefon';

  @override
  String get technicianColorLabel => 'Barva v plánovači';

  @override
  String get technicianActiveLabel => 'Zobrazovat v plánovači';

  @override
  String get technicianHidden => 'Skrytý';

  @override
  String get technicianSaveButton => 'Uložit';

  @override
  String get technicianCancelButton => 'Zrušit';

  @override
  String get techniciansEmpty => 'Seznam je prázdný';

  @override
  String get visitSectionTitle => 'Návštěva technika';

  @override
  String get visitNotAssigned => 'Zatím nepřiřazeno';

  @override
  String get visitAssignButton => 'Přiřadit technika a čas';

  @override
  String get visitChangeButton => 'Změnit';

  @override
  String get visitDateLabel => 'Datum';

  @override
  String get visitStartLabel => 'Začátek';

  @override
  String get visitDurationLabel => 'Délka';

  @override
  String visitHoursShort(int count) {
    return '$count h';
  }

  @override
  String get visitConflict => 'Technik má v tuto dobu jinou návštěvu';

  @override
  String get visitNoTechnicians => 'Nejdřív přidejte techniky v plánovači';

  @override
  String get visitSaveButton => 'Naplánovat';

  @override
  String get webPushBannerText => 'Zapněte si oznámení, ať hned víte o nových zprávách a změnách v požadavcích.';

  @override
  String get webPushEnableButton => 'Zapnout';

  @override
  String get webPushInstallHint => 'Chcete-li dostávat oznámení na iPhonu, přidejte si aplikaci na plochu: tlačítko Sdílet → Přidat na plochu, a otevírejte ji odtamtud.';

  @override
  String get webPushEnabled => 'Oznámení jsou zapnutá';

  @override
  String get webPushFailed => 'Oznámení se nepodařilo zapnout. Zkontrolujte povolení v nastavení prohlížeče.';

  @override
  String get webPushDismissTooltip => 'Skrýt';

  @override
  String requestCreatedAt(String date) {
    return 'Vytvořeno: $date';
  }

  @override
  String get pendingApprovalTitle => 'Registrace čeká na schválení';

  @override
  String get pendingApprovalText => 'Děkujeme za registraci! Váš účet nyní zkontrolujeme. Jakmile ho schválíme, budete moci aplikaci používat.';

  @override
  String get pendingApprovalCheck => 'Zkontrolovat znovu';

  @override
  String get pendingApprovalStillWaiting => 'Registrace zatím čeká na schválení';

  @override
  String get registrationRejectedTitle => 'Registrace nebyla schválena';

  @override
  String get registrationRejectedText => 'Pro více informací nás prosím kontaktujte.';

  @override
  String get callUsButton => 'Zavolat nám';

  @override
  String get signOutButton => 'Odhlásit se';

  @override
  String get pendingRegistrationsTitle => 'Čekají na schválení';

  @override
  String get approveButton => 'Schválit';

  @override
  String get rejectButton => 'Zamítnout';

  @override
  String get rejectRegistrationConfirm => 'Opravdu zamítnout tuto registraci?';

  @override
  String get registrationApprovedSnack => 'Registrace schválena';

  @override
  String get registrationRejectedSnack => 'Registrace zamítnuta';

  @override
  String get registrationActionError => 'Akci se nepodařilo provést';
}
