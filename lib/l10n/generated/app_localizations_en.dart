// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginEmailInvalid => 'Enter a valid email';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordTooShort => 'At least 6 characters';

  @override
  String get loginSubmitButton => 'Sign in';

  @override
  String get loginNoAccount => 'Don\'t have an account? Sign up';

  @override
  String get loginGenericError =>
      'Couldn\'t sign in. Check your internet connection.';

  @override
  String get registerTitle => 'Registration';

  @override
  String get registerEstablishmentSectionTitle =>
      'Registering your establishment';

  @override
  String get registerFullNameLabel => 'Name';

  @override
  String get registerFullNameRequired => 'Enter your name';

  @override
  String get registerPhoneLabel => 'Phone';

  @override
  String get registerPhoneRequired => 'Enter your phone number';

  @override
  String get registerYourEstablishmentTitle => 'Your establishment';

  @override
  String get registerIcoLabel => 'IČO';

  @override
  String get registerIcoHint => '8 digits';

  @override
  String get registerIcoInvalid => 'Enter a valid IČO (8 digits)';

  @override
  String get registerEstablishmentNameLabel => 'Establishment name';

  @override
  String get registerEstablishmentNameHint =>
      'Auto-filled from ARES, or enter manually';

  @override
  String get registerEstablishmentNameRequired =>
      'Enter the establishment name';

  @override
  String get registerAddressLabel => 'Address';

  @override
  String get registerAddressRequired => 'Enter the establishment\'s address';

  @override
  String get registerSubmitButton => 'Sign up';

  @override
  String get registerIcoNotFoundInAres =>
      'We couldn\'t find this organization in ARES — fill in the name and address manually.';

  @override
  String get registerIcoFoundInAres => 'Details pulled in from ARES.';

  @override
  String get registerEmailConfirmationNeeded =>
      'Registration almost done! Confirm your email via the link we sent you, then sign in.';

  @override
  String get registerGenericError =>
      'Couldn\'t sign up. Check the details you entered and your internet connection.';

  @override
  String get registerIcoAlreadyRegistered =>
      'An establishment with this IČO is already registered. Contact the service company\'s administrator.';

  @override
  String get registerEmailAlreadyRegistered =>
      'A user with this email is already registered.';

  @override
  String get authGateProfileNotFound =>
      'Couldn\'t find a user profile.\nRegistration may not be finished yet — confirm your email.';

  @override
  String get authGateSignOutRetry => 'Sign out and try again';

  @override
  String get statusRequestNew => 'New';

  @override
  String get statusRequestScheduled => 'Time scheduled';

  @override
  String get statusRequestDone => 'Done';

  @override
  String get statusRequestCancelled => 'Cancelled';

  @override
  String get statusEquipmentActive => 'Working';

  @override
  String get statusEquipmentInRepair => 'Being repaired';

  @override
  String get statusEquipmentDecommissioned => 'Decommissioned';

  @override
  String get adminHomeActiveTab => 'Active requests';

  @override
  String get adminHomeDoneTab => 'Completed requests';

  @override
  String get adminHomeClientsTab => 'Clients';

  @override
  String get signOutTooltip => 'Sign out';

  @override
  String get navActive => 'Active';

  @override
  String get navDone => 'Done';

  @override
  String requestsLoadError(String error) {
    return 'Couldn\'t load requests: $error';
  }

  @override
  String get noActiveRequests => 'No active requests yet';

  @override
  String get noDoneRequests => 'No completed requests yet';

  @override
  String get mapsOpenError => 'Couldn\'t open maps';

  @override
  String get callError => 'Couldn\'t start the call';

  @override
  String visitLabel(String time) {
    return 'Visit: $time';
  }

  @override
  String establishmentsLoadError(String error) {
    return 'Couldn\'t load establishments: $error';
  }

  @override
  String get noEstablishments => 'No establishments yet';

  @override
  String get requestFallbackTitle => 'Request';

  @override
  String requestDetailTitle(String id) {
    return 'Request #$id';
  }

  @override
  String get chatWithClient => 'Chat with client';

  @override
  String get clientLabel => 'Client';

  @override
  String get equipmentLabel => 'Equipment';

  @override
  String get notSpecified => 'Not specified';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get assignTimeButton => 'Schedule a time';

  @override
  String changeTimeButton(String time) {
    return 'Change time ($time)';
  }

  @override
  String get technicianCommentTitle => 'Technician\'s note';

  @override
  String get technicianCommentHint => 'What was done, what was replaced...';

  @override
  String get saveCommentButton => 'Save comment';

  @override
  String get markDoneButton => 'Mark as done';

  @override
  String get cancelRequestButton => 'Cancel request';

  @override
  String get cancelRequestDialogTitle => 'Cancel request?';

  @override
  String get cancelRequestDialogContent =>
      'This action can only be undone manually in the database.';

  @override
  String get cancelRequestDialogDismiss => 'Don\'t cancel';

  @override
  String get saveChangesError => 'Couldn\'t save changes';

  @override
  String get chatWithTechnician => 'Chat with technician';

  @override
  String get technicianName => 'Technician';

  @override
  String get visitTimeLabel => 'Visit time';

  @override
  String get chatSendError => 'Couldn\'t send the message';

  @override
  String chatTitle(String title) {
    return 'Chat · $title';
  }

  @override
  String chatLoadError(String error) {
    return 'Couldn\'t load the chat: $error';
  }

  @override
  String get chatEmpty => 'No messages yet — be the first to write';

  @override
  String get chatMessageHint => 'Message...';

  @override
  String get addEquipmentTooltip => 'Add equipment';

  @override
  String get entranceSectionTitle => 'Entrance';

  @override
  String get photoSaveError => 'Couldn\'t save the photo';

  @override
  String get photoDeleteError => 'Couldn\'t delete the photo';

  @override
  String get addEntrancePhotoLabel => 'Add an entrance photo';

  @override
  String equipmentLoadError(String error) {
    return 'Couldn\'t load equipment: $error';
  }

  @override
  String get noEquipmentYet => 'No equipment added yet';

  @override
  String get equipmentFormEditTitle => 'Edit equipment';

  @override
  String get equipmentFormNewTitle => 'New equipment';

  @override
  String get equipmentTypeSectionTitle => 'Equipment type';

  @override
  String get equipmentSubtypeSectionTitle => 'Equipment kind';

  @override
  String get equipmentTypeOther => 'Other';

  @override
  String get equipmentTypeRequired => 'Choose an equipment type';

  @override
  String get equipmentTypeCustomLabel => 'Specify the equipment type';

  @override
  String get equipmentTypeCustomRequired => 'Enter the equipment type';

  @override
  String get modelLabel => 'Model';

  @override
  String get stickerPhotoSectionTitle => 'Sticker photo';

  @override
  String get stickerPhotoHint =>
      'Photograph the sticker on the equipment — no need to type in the code.';

  @override
  String get equipmentPhotosSectionTitle => 'Equipment photos';

  @override
  String get statusDropdownLabel => 'Status';

  @override
  String get installedAtNotSet => 'Installation date not set';

  @override
  String installedAtSet(String date) {
    return 'Installed: $date';
  }

  @override
  String get saveButton => 'Save';

  @override
  String equipmentSaveError(String error) {
    return 'Couldn\'t save the equipment: $error';
  }

  @override
  String get cameraOption => 'Camera';

  @override
  String get galleryOption => 'Gallery';

  @override
  String get languageSwitcherTooltip => 'Language';

  @override
  String get systemLanguageOption => 'System language';

  @override
  String get equipmentTypeFridge => 'Fridges';

  @override
  String get equipmentTypeFreezer => 'Freezers';

  @override
  String get equipmentTypeCombiOven => 'Combi ovens';

  @override
  String get equipmentTypeStove => 'Stoves';

  @override
  String get equipmentTypeDishwasher => 'Dishwashers';

  @override
  String get equipmentTypeGrill => 'Grills';

  @override
  String get equipmentTypeCoffeeMachine => 'Coffee machines';

  @override
  String get equipmentTypeMixer => 'Mixers';

  @override
  String get equipmentTypeCuttingTable => 'Cutting table';

  @override
  String get equipmentCategoryThermal => 'Heating equipment';

  @override
  String get equipmentCategoryRefrigeration => 'Refrigeration equipment';

  @override
  String get equipmentCategoryDishwashing => 'Dishwashing equipment';

  @override
  String get equipmentCategoryFoodPrep => 'Food prep equipment';

  @override
  String get equipmentCategoryPizzaBakery => 'Pizza & bakery';

  @override
  String get equipmentCategoryBar => 'Bar & drinks';

  @override
  String get equipmentCategoryWater => 'Water treatment';

  @override
  String get equipmentTypeOven => 'Ovens';

  @override
  String get equipmentTypeFryer => 'Fryers';

  @override
  String get equipmentTypeSalamander => 'Salamanders';

  @override
  String get equipmentTypeBainMarie => 'Bain-maries';

  @override
  String get equipmentTypeMicrowave => 'Microwaves';

  @override
  String get equipmentTypeColdTable => 'Cold tables';

  @override
  String get equipmentTypeDisplayCase => 'Display cases';

  @override
  String get equipmentTypeBlastChiller => 'Blast chillers';

  @override
  String get equipmentTypeGlasswasher => 'Glasswashers';

  @override
  String get equipmentTypeHoodDishwasher => 'Hood dishwashers';

  @override
  String get equipmentTypeConveyorDishwasher => 'Conveyor dishwashers';

  @override
  String get equipmentTypeMeatGrinder => 'Meat grinders';

  @override
  String get equipmentTypeSlicer => 'Slicers';

  @override
  String get equipmentTypeVegetableCutter => 'Vegetable cutters';

  @override
  String get equipmentTypeCutter => 'Bowl cutters';

  @override
  String get equipmentTypeBlender => 'Blenders';

  @override
  String get equipmentTypePizzaOven => 'Pizza ovens';

  @override
  String get equipmentTypeDoughMixer => 'Dough mixers';

  @override
  String get equipmentTypeDoughSheeter => 'Dough sheeters';

  @override
  String get equipmentTypeProvingCabinet => 'Proving cabinets';

  @override
  String get equipmentTypeCoffeeGrinder => 'Coffee grinders';

  @override
  String get equipmentTypeIceMaker => 'Ice makers';

  @override
  String get equipmentTypeDrinkCooler => 'Drink coolers';

  @override
  String get equipmentTypePostMix => 'Post-mix dispensers';

  @override
  String get equipmentTypeWaterSoftener => 'Water softeners';

  @override
  String get equipmentTypeWaterFilter => 'Filters';

  @override
  String get equipmentTypePump => 'Pumps';

  @override
  String get equipmentTypeReverseOsmosis => 'Reverse osmosis';

  @override
  String get clientEquipmentTab => 'My equipment';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profilePersonalDataTitle => 'Personal details';

  @override
  String get profileSaved => 'Details saved';

  @override
  String get profileSaveError => 'Couldn\'t save the details';

  @override
  String get profileEmailSectionTitle => 'Email';

  @override
  String get profileEmailHint =>
      'After changing your email, you may need to confirm it via the link we send.';

  @override
  String get profileChangeEmailButton => 'Change email';

  @override
  String get emailChangeRequested =>
      'Request sent. Check your inbox if confirmation is needed.';

  @override
  String get emailChangeError => 'Couldn\'t change the email';

  @override
  String get profilePasswordSectionTitle => 'Password';

  @override
  String get profileNewPasswordLabel => 'New password';

  @override
  String get profileChangePasswordButton => 'Change password';

  @override
  String get passwordChanged => 'Password changed';

  @override
  String get passwordChangeError => 'Couldn\'t change the password';

  @override
  String get clientCreateRequestButton => 'Create repair request';

  @override
  String get createRequestTitle => 'New request';

  @override
  String get createRequestTypeSectionTitle => 'Equipment type';

  @override
  String get createRequestEquipmentSectionTitle => 'Equipment';

  @override
  String get createRequestEquipmentRequired => 'Select equipment';

  @override
  String get createRequestDescriptionSectionTitle => 'Describe the problem';

  @override
  String get createRequestDescriptionHint => 'Briefly describe what happened';

  @override
  String get createRequestDescriptionRequired => 'Add a problem description';

  @override
  String get createRequestSubmitButton => 'Submit request';

  @override
  String createRequestError(String error) {
    return 'Failed to create request: $error';
  }

  @override
  String get establishmentSwitcherTooltip => 'Switch establishment';

  @override
  String get establishmentSwitcherAddNew => 'Add establishment';

  @override
  String get addEstablishmentTitle => 'New establishment';

  @override
  String get addEstablishmentPhoneLabel => 'Establishment contact phone';

  @override
  String get addEstablishmentPhoneRequired => 'Enter a contact phone number';

  @override
  String get addEstablishmentSubmitButton => 'Add';

  @override
  String get addEstablishmentGenericError =>
      'Failed to add the establishment. Check the details and your internet connection.';

  @override
  String get markDoneDialogTitle => 'Close request';

  @override
  String get markDoneRepairCostLabel => 'Repair cost';

  @override
  String get markDonePartsCostLabel => 'Parts cost';

  @override
  String get markDoneCostRequired => 'Enter an amount';

  @override
  String get markDoneCostInvalid => 'Enter a valid amount';

  @override
  String get markDoneDialogCancel => 'Cancel';

  @override
  String get markDoneDialogConfirm => 'Close request';

  @override
  String get requestCostRepairLabel => 'Repair';

  @override
  String get requestCostPartsLabel => 'Parts';

  @override
  String get adminHomeStatsTab => 'Statistics';

  @override
  String get statsPeriodWeek => 'Week';

  @override
  String get statsPeriodMonth => 'Month';

  @override
  String get statsPeriodYear => 'Year';

  @override
  String get statsPeriodCustom => 'Custom period';

  @override
  String get statsClosedCount => 'Closed requests';

  @override
  String get statsRevenue => 'Revenue';

  @override
  String get statsExpenses => 'Expenses';

  @override
  String get statsProfit => 'Profit';

  @override
  String statsLoadError(String error) {
    return 'Failed to load statistics: $error';
  }

  @override
  String get searchByAddressOrPhoneHint => 'Search by address or phone';

  @override
  String get searchNoResults => 'No results found';

  @override
  String get callUsTooltip => 'Call us';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get forgotPasswordTitle => 'Password recovery';

  @override
  String get forgotPasswordHint =>
      'Enter the email you registered with — we\'ll send a password reset link to it.';

  @override
  String get forgotPasswordSubmitButton => 'Send link';

  @override
  String get forgotPasswordSentMessage =>
      'If that email is registered, a password reset link has been sent to it. Check your inbox (including Spam).';

  @override
  String get forgotPasswordBackToLogin => 'Back to sign in';

  @override
  String get forgotPasswordGenericError =>
      'Couldn\'t send the email. Check your internet connection.';

  @override
  String get resetPasswordTitle => 'New password';

  @override
  String get resetPasswordHint => 'Set a new password to sign in with.';

  @override
  String get resetPasswordConfirmLabel => 'Repeat password';

  @override
  String get resetPasswordMismatch => 'Passwords don\'t match';

  @override
  String get resetPasswordSubmitButton => 'Save password';

  @override
  String get resetPasswordGenericError =>
      'Couldn\'t save the password. Try sending the reset link again.';

  @override
  String get registerPrivacyConsentPrefix => 'I agree to the';

  @override
  String get registerPrivacyConsentLinkText =>
      'personal data processing policy';

  @override
  String get registerPrivacyConsentRequired =>
      'Please confirm you agree to the personal data processing policy';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String get privacyPolicyPlaceholder =>
      'The personal data processing policy text will be added later. For questions about data processing, contact the service administrator.';

  @override
  String get deleteAccountSectionTitle => 'Delete account';

  @override
  String get deleteAccountHint =>
      'Your personal data (name, phone) will be deleted and you won\'t be able to sign in anymore. Your request history stays in the system without a name attached — we need it for bookkeeping.';

  @override
  String get deleteAccountButton => 'Delete account';

  @override
  String get deleteAccountDialogTitle => 'Delete account?';

  @override
  String get deleteAccountDialogContent =>
      'This can\'t be undone. Your personal data will be deleted and you won\'t be able to sign in anymore.';

  @override
  String get deleteAccountDialogCancel => 'Cancel';

  @override
  String get deleteAccountDialogConfirm => 'Delete';

  @override
  String get deleteAccountError =>
      'Couldn\'t delete the account. Try again or contact us.';

  @override
  String get plannerTitle => 'Planner';

  @override
  String get plannerToday => 'Today';

  @override
  String get plannerUnassignedTitle => 'Awaiting assignment';

  @override
  String get plannerUnassignedEmpty => 'All requests are assigned';

  @override
  String get plannerNoTechnicians => 'No technicians yet. Add them to see the schedule.';

  @override
  String get plannerLoadError => 'Couldn\'t load the schedule';

  @override
  String get plannerRetry => 'Try again';

  @override
  String get plannerPickRequestTitle => 'Which request to schedule?';

  @override
  String get techniciansTitle => 'Technicians';

  @override
  String get technicianAddButton => 'Add technician';

  @override
  String get technicianLabel => 'Technician';

  @override
  String get technicianNameLabel => 'Name';

  @override
  String get technicianNameRequired => 'Enter a name';

  @override
  String get technicianPhoneLabel => 'Phone';

  @override
  String get technicianColorLabel => 'Color in the planner';

  @override
  String get technicianActiveLabel => 'Show in the planner';

  @override
  String get technicianHidden => 'Hidden';

  @override
  String get technicianSaveButton => 'Save';

  @override
  String get technicianCancelButton => 'Cancel';

  @override
  String get techniciansEmpty => 'The list is empty';

  @override
  String get visitSectionTitle => 'Technician visit';

  @override
  String get visitNotAssigned => 'Not assigned yet';

  @override
  String get visitAssignButton => 'Assign technician and time';

  @override
  String get visitChangeButton => 'Change';

  @override
  String get visitDateLabel => 'Date';

  @override
  String get visitStartLabel => 'Start';

  @override
  String get visitDurationLabel => 'Duration';

  @override
  String visitHoursShort(int count) {
    return '$count h';
  }

  @override
  String get visitConflict => 'The technician has another visit at this time';

  @override
  String get visitNoTechnicians => 'Add technicians in the planner first';

  @override
  String get visitSaveButton => 'Schedule';

  @override
  String get webPushBannerText => 'Turn on notifications to hear right away about new messages and request updates.';

  @override
  String get webPushEnableButton => 'Turn on';

  @override
  String get webPushInstallHint => 'To get notifications on iPhone, add the app to your Home Screen: Share button → Add to Home Screen, and open it from there.';

  @override
  String get webPushEnabled => 'Notifications are on';

  @override
  String get webPushFailed => 'Couldn\'t turn on notifications. Check the permission in your browser settings.';

  @override
  String get webPushDismissTooltip => 'Hide';

  @override
  String requestCreatedAt(String date) {
    return 'Created: $date';
  }

  @override
  String get pendingApprovalTitle => 'Registration awaiting approval';

  @override
  String get pendingApprovalText => 'Thank you for registering! We will now review your account. Once it is approved, you can start using the app.';

  @override
  String get pendingApprovalCheck => 'Check again';

  @override
  String get pendingApprovalStillWaiting => 'Your registration is still awaiting approval';

  @override
  String get registrationRejectedTitle => 'Registration was not approved';

  @override
  String get registrationRejectedText => 'Please contact us for more information.';

  @override
  String get callUsButton => 'Call us';

  @override
  String get signOutButton => 'Sign out';

  @override
  String get pendingRegistrationsTitle => 'Awaiting approval';

  @override
  String get approveButton => 'Approve';

  @override
  String get rejectButton => 'Reject';

  @override
  String get rejectRegistrationConfirm => 'Reject this registration?';

  @override
  String get registrationApprovedSnack => 'Registration approved';

  @override
  String get registrationRejectedSnack => 'Registration rejected';

  @override
  String get registrationActionError => 'The action could not be completed';
}
