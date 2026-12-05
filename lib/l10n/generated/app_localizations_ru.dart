// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginEmailInvalid => 'Введите корректный email';

  @override
  String get loginPasswordLabel => 'Пароль';

  @override
  String get loginPasswordTooShort => 'Минимум 6 символов';

  @override
  String get loginSubmitButton => 'Войти';

  @override
  String get loginNoAccount => 'Нет аккаунта? Зарегистрироваться';

  @override
  String get loginGenericError =>
      'Не удалось войти. Проверьте подключение к интернету.';

  @override
  String get registerTitle => 'Регистрация';

  @override
  String get registerEstablishmentSectionTitle => 'Регистрация заведения';

  @override
  String get registerFullNameLabel => 'Имя';

  @override
  String get registerFullNameRequired => 'Введите имя';

  @override
  String get registerPhoneLabel => 'Телефон';

  @override
  String get registerPhoneRequired => 'Введите телефон';

  @override
  String get registerYourEstablishmentTitle => 'Ваше заведение';

  @override
  String get registerIcoLabel => 'IČO';

  @override
  String get registerIcoHint => '8 цифр';

  @override
  String get registerIcoInvalid => 'Введите корректный IČO (8 цифр)';

  @override
  String get registerEstablishmentNameLabel => 'Название заведения';

  @override
  String get registerEstablishmentNameHint =>
      'Подставится из ARES или введите вручную';

  @override
  String get registerEstablishmentNameRequired => 'Введите название заведения';

  @override
  String get registerAddressLabel => 'Адрес';

  @override
  String get registerAddressRequired => 'Введите адрес заведения';

  @override
  String get registerSubmitButton => 'Зарегистрироваться';

  @override
  String get registerIcoNotFoundInAres =>
      'Не нашли организацию в ARES — заполните название и адрес вручную.';

  @override
  String get registerIcoFoundInAres => 'Данные подтянуты из ARES.';

  @override
  String get registerEmailConfirmationNeeded =>
      'Регистрация почти завершена! Подтвердите email по ссылке из письма, а затем войдите.';

  @override
  String get registerGenericError =>
      'Не удалось зарегистрироваться. Проверьте введённые данные и подключение к интернету.';

  @override
  String get registerIcoAlreadyRegistered =>
      'Заведение с таким IČO уже зарегистрировано в системе. Обратитесь к администратору сервисной компании.';

  @override
  String get registerEmailAlreadyRegistered =>
      'Пользователь с таким email уже зарегистрирован.';

  @override
  String get authGateProfileNotFound =>
      'Не удалось найти профиль пользователя.\nПохоже, регистрация не завершена: подтвердите email.';

  @override
  String get authGateSignOutRetry => 'Выйти и попробовать снова';

  @override
  String get statusRequestNew => 'Новая';

  @override
  String get statusRequestScheduled => 'Согласовано время';

  @override
  String get statusRequestDone => 'Выполнено';

  @override
  String get statusRequestCancelled => 'Отменено';

  @override
  String get statusEquipmentActive => 'Работает';

  @override
  String get statusEquipmentInRepair => 'В ремонте';

  @override
  String get statusEquipmentDecommissioned => 'Списано';

  @override
  String get adminHomeActiveTab => 'Активные заявки';

  @override
  String get adminHomeDoneTab => 'Выполненные заявки';

  @override
  String get adminHomeClientsTab => 'Клиенты';

  @override
  String get signOutTooltip => 'Выйти';

  @override
  String get navActive => 'Активные';

  @override
  String get navDone => 'Выполненные';

  @override
  String requestsLoadError(String error) {
    return 'Не удалось загрузить заявки: $error';
  }

  @override
  String get noActiveRequests => 'Активных заявок пока нет';

  @override
  String get noDoneRequests => 'Выполненных заявок пока нет';

  @override
  String get mapsOpenError => 'Не удалось открыть карты';

  @override
  String get callError => 'Не удалось начать звонок';

  @override
  String visitLabel(String time) {
    return 'Визит: $time';
  }

  @override
  String establishmentsLoadError(String error) {
    return 'Не удалось загрузить заведения: $error';
  }

  @override
  String get noEstablishments => 'Заведений пока нет';

  @override
  String get requestFallbackTitle => 'Заявка';

  @override
  String requestDetailTitle(String id) {
    return 'Заявка #$id';
  }

  @override
  String get chatWithClient => 'Чат с клиентом';

  @override
  String get clientLabel => 'Клиент';

  @override
  String get equipmentLabel => 'Оборудование';

  @override
  String get notSpecified => 'Не указано';

  @override
  String get descriptionLabel => 'Описание';

  @override
  String get assignTimeButton => 'Назначить время';

  @override
  String changeTimeButton(String time) {
    return 'Изменить время ($time)';
  }

  @override
  String get technicianCommentTitle => 'Комментарий мастера';

  @override
  String get technicianCommentHint => 'Что сделано, что заменено...';

  @override
  String get saveCommentButton => 'Сохранить комментарий';

  @override
  String get markDoneButton => 'Отметить выполненной';

  @override
  String get cancelRequestButton => 'Отменить заявку';

  @override
  String get cancelRequestDialogTitle => 'Отменить заявку?';

  @override
  String get cancelRequestDialogContent =>
      'Это действие можно будет отменить только вручную в базе.';

  @override
  String get cancelRequestDialogDismiss => 'Не отменять';

  @override
  String get saveChangesError => 'Не удалось сохранить изменения';

  @override
  String get chatWithTechnician => 'Чат с мастером';

  @override
  String get technicianName => 'Мастер';

  @override
  String get visitTimeLabel => 'Время визита';

  @override
  String get chatSendError => 'Не удалось отправить сообщение';

  @override
  String chatTitle(String title) {
    return 'Чат · $title';
  }

  @override
  String chatLoadError(String error) {
    return 'Не удалось загрузить чат: $error';
  }

  @override
  String get chatEmpty => 'Сообщений пока нет — напишите первым';

  @override
  String get chatMessageHint => 'Сообщение...';

  @override
  String get addEquipmentTooltip => 'Добавить оборудование';

  @override
  String get entranceSectionTitle => 'Входная группа';

  @override
  String get photoSaveError => 'Не удалось сохранить фото';

  @override
  String get photoDeleteError => 'Не удалось удалить фото';

  @override
  String get addEntrancePhotoLabel => 'Добавить фото входной группы';

  @override
  String equipmentLoadError(String error) {
    return 'Не удалось загрузить оборудование: $error';
  }

  @override
  String get noEquipmentYet => 'Оборудование пока не добавлено';

  @override
  String get equipmentFormEditTitle => 'Изменить оборудование';

  @override
  String get equipmentFormNewTitle => 'Новое оборудование';

  @override
  String get equipmentTypeSectionTitle => 'Тип оборудования';

  @override
  String get equipmentSubtypeSectionTitle => 'Вид оборудования';

  @override
  String get equipmentTypeOther => 'Другое';

  @override
  String get equipmentTypeRequired => 'Выберите тип оборудования';

  @override
  String get equipmentTypeCustomLabel => 'Укажите тип оборудования';

  @override
  String get equipmentTypeCustomRequired => 'Введите тип оборудования';

  @override
  String get modelLabel => 'Модель';

  @override
  String get stickerPhotoSectionTitle => 'Фото стикера';

  @override
  String get stickerPhotoHint =>
      'Сфотографируйте бирку на оборудовании — код вводить не нужно.';

  @override
  String get equipmentPhotosSectionTitle => 'Фото оборудования';

  @override
  String get statusDropdownLabel => 'Статус';

  @override
  String get installedAtNotSet => 'Дата установки не указана';

  @override
  String installedAtSet(String date) {
    return 'Установлено: $date';
  }

  @override
  String get saveButton => 'Сохранить';

  @override
  String equipmentSaveError(String error) {
    return 'Не удалось сохранить оборудование: $error';
  }

  @override
  String get cameraOption => 'Камера';

  @override
  String get galleryOption => 'Галерея';

  @override
  String get languageSwitcherTooltip => 'Язык';

  @override
  String get systemLanguageOption => 'Как в системе';

  @override
  String get equipmentTypeFridge => 'Холодильники';

  @override
  String get equipmentTypeFreezer => 'Морозильники';

  @override
  String get equipmentTypeCombiOven => 'Конвектоматы';

  @override
  String get equipmentTypeStove => 'Плиты';

  @override
  String get equipmentTypeDishwasher => 'Посудомойки';

  @override
  String get equipmentTypeGrill => 'Грили';

  @override
  String get equipmentTypeCoffeeMachine => 'Кофемашины';

  @override
  String get equipmentTypeMixer => 'Миксеры';

  @override
  String get equipmentTypeCuttingTable => 'Разделочный стол';

  @override
  String get equipmentCategoryThermal => 'Тепловое оборудование';

  @override
  String get equipmentCategoryRefrigeration => 'Холодильное оборудование';

  @override
  String get equipmentCategoryDishwashing => 'Посудомоечное оборудование';

  @override
  String get equipmentCategoryFoodPrep =>
      'Оборудование для обработки продуктов';

  @override
  String get equipmentCategoryPizzaBakery => 'Пицца и пекарня';

  @override
  String get equipmentCategoryBar => 'Бар и напитки';

  @override
  String get equipmentCategoryWater => 'Вода и водоподготовка';

  @override
  String get equipmentTypeOven => 'Печи';

  @override
  String get equipmentTypeFryer => 'Фритюрницы';

  @override
  String get equipmentTypeSalamander => 'Саламандры';

  @override
  String get equipmentTypeBainMarie => 'Мармиты';

  @override
  String get equipmentTypeMicrowave => 'Микроволновки';

  @override
  String get equipmentTypeColdTable => 'Холодильные столы';

  @override
  String get equipmentTypeDisplayCase => 'Витрины';

  @override
  String get equipmentTypeBlastChiller => 'Шокеры';

  @override
  String get equipmentTypeGlasswasher => 'Стаканомойки';

  @override
  String get equipmentTypeHoodDishwasher => 'Купольные машины';

  @override
  String get equipmentTypeConveyorDishwasher => 'Конвейерные машины';

  @override
  String get equipmentTypeMeatGrinder => 'Мясорубки';

  @override
  String get equipmentTypeSlicer => 'Слайсеры';

  @override
  String get equipmentTypeVegetableCutter => 'Овощерезки';

  @override
  String get equipmentTypeCutter => 'Куттеры';

  @override
  String get equipmentTypeBlender => 'Блендеры';

  @override
  String get equipmentTypePizzaOven => 'Пицца-печи';

  @override
  String get equipmentTypeDoughMixer => 'Тестомесы';

  @override
  String get equipmentTypeDoughSheeter => 'Тестораскатки';

  @override
  String get equipmentTypeProvingCabinet => 'Расстоечные шкафы';

  @override
  String get equipmentTypeCoffeeGrinder => 'Кофемолки';

  @override
  String get equipmentTypeIceMaker => 'Льдогенераторы';

  @override
  String get equipmentTypeDrinkCooler => 'Охладители напитков';

  @override
  String get equipmentTypePostMix => 'Постмиксы';

  @override
  String get equipmentTypeWaterSoftener => 'Умягчители';

  @override
  String get equipmentTypeWaterFilter => 'Фильтры';

  @override
  String get equipmentTypePump => 'Насосы';

  @override
  String get equipmentTypeReverseOsmosis => 'Обратный осмос';

  @override
  String get clientEquipmentTab => 'Моё оборудование';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get profilePersonalDataTitle => 'Личные данные';

  @override
  String get profileSaved => 'Данные сохранены';

  @override
  String get profileSaveError => 'Не удалось сохранить данные';

  @override
  String get profileEmailSectionTitle => 'Email';

  @override
  String get profileEmailHint =>
      'После смены email может понадобиться подтверждение по ссылке из письма.';

  @override
  String get profileChangeEmailButton => 'Изменить email';

  @override
  String get emailChangeRequested =>
      'Запрос отправлен. Проверьте почту, если потребуется подтверждение.';

  @override
  String get emailChangeError => 'Не удалось изменить email';

  @override
  String get profilePasswordSectionTitle => 'Пароль';

  @override
  String get profileNewPasswordLabel => 'Новый пароль';

  @override
  String get profileChangePasswordButton => 'Изменить пароль';

  @override
  String get passwordChanged => 'Пароль изменён';

  @override
  String get passwordChangeError => 'Не удалось изменить пароль';

  @override
  String get clientCreateRequestButton => 'Создать заявку на ремонт';

  @override
  String get createRequestTitle => 'Новая заявка';

  @override
  String get createRequestTypeSectionTitle => 'Вид техники';

  @override
  String get createRequestEquipmentSectionTitle => 'Оборудование';

  @override
  String get createRequestEquipmentRequired => 'Выберите оборудование';

  @override
  String get createRequestDescriptionSectionTitle => 'Опишите проблему';

  @override
  String get createRequestDescriptionHint => 'Кратко расскажите, что случилось';

  @override
  String get createRequestDescriptionRequired => 'Добавьте описание проблемы';

  @override
  String get createRequestSubmitButton => 'Отправить заявку';

  @override
  String createRequestError(String error) {
    return 'Не удалось создать заявку: $error';
  }

  @override
  String get establishmentSwitcherTooltip => 'Сменить заведение';

  @override
  String get establishmentSwitcherAddNew => 'Добавить заведение';

  @override
  String get addEstablishmentTitle => 'Новое заведение';

  @override
  String get addEstablishmentPhoneLabel => 'Контактный телефон заведения';

  @override
  String get addEstablishmentPhoneRequired => 'Введите контактный телефон';

  @override
  String get addEstablishmentSubmitButton => 'Добавить';

  @override
  String get addEstablishmentGenericError =>
      'Не удалось добавить заведение. Проверьте введённые данные и подключение к интернету.';

  @override
  String get markDoneDialogTitle => 'Закрыть заявку';

  @override
  String get markDoneRepairCostLabel => 'Стоимость ремонта';

  @override
  String get markDonePartsCostLabel => 'Стоимость запчастей';

  @override
  String get markDoneCostRequired => 'Введите сумму';

  @override
  String get markDoneCostInvalid => 'Введите корректную сумму';

  @override
  String get markDoneDialogCancel => 'Отмена';

  @override
  String get markDoneDialogConfirm => 'Закрыть заявку';

  @override
  String get requestCostRepairLabel => 'Ремонт';

  @override
  String get requestCostPartsLabel => 'Запчасти';

  @override
  String get adminHomeStatsTab => 'Статистика';

  @override
  String get statsPeriodWeek => 'Неделя';

  @override
  String get statsPeriodMonth => 'Месяц';

  @override
  String get statsPeriodYear => 'Год';

  @override
  String get statsPeriodCustom => 'Свой период';

  @override
  String get statsClosedCount => 'Закрыто заявок';

  @override
  String get statsRevenue => 'Доход';

  @override
  String get statsExpenses => 'Расход';

  @override
  String get statsProfit => 'Прибыль';

  @override
  String statsLoadError(String error) {
    return 'Не удалось загрузить статистику: $error';
  }

  @override
  String get searchByAddressOrPhoneHint => 'Поиск по адресу или телефону';

  @override
  String get searchNoResults => 'Ничего не найдено';

  @override
  String get callUsTooltip => 'Позвонить нам';

  @override
  String get loginForgotPassword => 'Забыли пароль?';

  @override
  String get forgotPasswordTitle => 'Восстановление пароля';

  @override
  String get forgotPasswordHint =>
      'Введите email, указанный при регистрации — пришлём на него ссылку для сброса пароля.';

  @override
  String get forgotPasswordSubmitButton => 'Отправить ссылку';

  @override
  String get forgotPasswordSentMessage =>
      'Если такой email зарегистрирован, на него отправлена ссылка для восстановления пароля. Проверьте почту (в том числе папку «Спам»).';

  @override
  String get forgotPasswordBackToLogin => 'Вернуться ко входу';

  @override
  String get forgotPasswordGenericError =>
      'Не удалось отправить письмо. Проверьте подключение к интернету.';

  @override
  String get resetPasswordTitle => 'Новый пароль';

  @override
  String get resetPasswordHint => 'Задайте новый пароль для входа.';

  @override
  String get resetPasswordConfirmLabel => 'Повторите пароль';

  @override
  String get resetPasswordMismatch => 'Пароли не совпадают';

  @override
  String get resetPasswordSubmitButton => 'Сохранить пароль';

  @override
  String get resetPasswordGenericError =>
      'Не удалось сохранить пароль. Попробуйте отправить ссылку восстановления ещё раз.';

  @override
  String get registerPrivacyConsentPrefix => 'Я согласен(на) с';

  @override
  String get registerPrivacyConsentLinkText =>
      'политикой обработки персональных данных';

  @override
  String get registerPrivacyConsentRequired =>
      'Нужно подтвердить согласие с обработкой персональных данных';

  @override
  String get privacyPolicyTitle => 'Политика конфиденциальности';

  @override
  String get privacyPolicyPlaceholder =>
      'Текст политики обработки персональных данных будет добавлен позже. По вопросам обработки данных обращайтесь к администратору сервиса.';

  @override
  String get deleteAccountSectionTitle => 'Удаление аккаунта';

  @override
  String get deleteAccountHint =>
      'Личные данные (имя, телефон) будут удалены, войти в аккаунт станет невозможно. История ваших заявок останется в системе без привязки к имени — это нужно нам для бухгалтерского учёта.';

  @override
  String get deleteAccountButton => 'Удалить аккаунт';

  @override
  String get deleteAccountDialogTitle => 'Удалить аккаунт?';

  @override
  String get deleteAccountDialogContent =>
      'Это действие нельзя отменить. Личные данные будут удалены, войти в аккаунт больше не получится.';

  @override
  String get deleteAccountDialogCancel => 'Отмена';

  @override
  String get deleteAccountDialogConfirm => 'Удалить';

  @override
  String get deleteAccountError =>
      'Не удалось удалить аккаунт. Попробуйте ещё раз или напишите нам.';

  @override
  String get plannerTitle => 'Планировщик';

  @override
  String get plannerToday => 'Сегодня';

  @override
  String get plannerUnassignedTitle => 'Ждут назначения';

  @override
  String get plannerUnassignedEmpty => 'Все заявки распределены';

  @override
  String get plannerNoTechnicians => 'Техников пока нет. Добавьте их, чтобы увидеть расписание.';

  @override
  String get plannerLoadError => 'Не удалось загрузить расписание';

  @override
  String get plannerRetry => 'Повторить';

  @override
  String get plannerPickRequestTitle => 'Какую заявку поставить?';

  @override
  String get techniciansTitle => 'Техники';

  @override
  String get technicianAddButton => 'Добавить техника';

  @override
  String get technicianLabel => 'Техник';

  @override
  String get technicianNameLabel => 'Имя';

  @override
  String get technicianNameRequired => 'Введите имя';

  @override
  String get technicianPhoneLabel => 'Телефон';

  @override
  String get technicianColorLabel => 'Цвет в планировщике';

  @override
  String get technicianActiveLabel => 'Показывать в планировщике';

  @override
  String get technicianHidden => 'Скрыт';

  @override
  String get technicianSaveButton => 'Сохранить';

  @override
  String get technicianCancelButton => 'Отмена';

  @override
  String get techniciansEmpty => 'Список пуст';

  @override
  String get visitSectionTitle => 'Визит техника';

  @override
  String get visitNotAssigned => 'Пока не назначен';

  @override
  String get visitAssignButton => 'Назначить техника и время';

  @override
  String get visitChangeButton => 'Изменить';

  @override
  String get visitDateLabel => 'Дата';

  @override
  String get visitStartLabel => 'Начало';

  @override
  String get visitDurationLabel => 'Длительность';

  @override
  String visitHoursShort(int count) {
    return '$count ч';
  }

  @override
  String get visitConflict => 'У техника в это время другой визит';

  @override
  String get visitNoTechnicians => 'Сначала добавьте техников в планировщике';

  @override
  String get visitSaveButton => 'Назначить';

  @override
  String get webPushBannerText => 'Включите уведомления, чтобы сразу узнавать о новых сообщениях и изменениях по заявкам.';

  @override
  String get webPushEnableButton => 'Включить';

  @override
  String get webPushInstallHint => 'Чтобы получать уведомления на iPhone, добавьте приложение на экран «Домой»: кнопка «Поделиться» → «На экран „Домой“», и открывайте его оттуда.';

  @override
  String get webPushEnabled => 'Уведомления включены';

  @override
  String get webPushFailed => 'Не удалось включить уведомления. Проверьте разрешение в настройках браузера.';

  @override
  String get webPushDismissTooltip => 'Скрыть';

  @override
  String requestCreatedAt(String date) {
    return 'Создана: $date';
  }

  @override
  String get pendingApprovalTitle => 'Регистрация ждёт подтверждения';

  @override
  String get pendingApprovalText => 'Спасибо за регистрацию! Мы проверим ваш аккаунт. Как только подтвердим, вы сможете пользоваться приложением.';

  @override
  String get pendingApprovalCheck => 'Проверить снова';

  @override
  String get pendingApprovalStillWaiting => 'Регистрация пока ждёт подтверждения';

  @override
  String get registrationRejectedTitle => 'Регистрация отклонена';

  @override
  String get registrationRejectedText => 'Пожалуйста, свяжитесь с нами для уточнения.';

  @override
  String get callUsButton => 'Позвонить нам';

  @override
  String get signOutButton => 'Выйти';

  @override
  String get pendingRegistrationsTitle => 'Ждут подтверждения';

  @override
  String get approveButton => 'Подтвердить';

  @override
  String get rejectButton => 'Отклонить';

  @override
  String get rejectRegistrationConfirm => 'Отклонить эту регистрацию?';

  @override
  String get registrationApprovedSnack => 'Регистрация подтверждена';

  @override
  String get registrationRejectedSnack => 'Регистрация отклонена';

  @override
  String get registrationActionError => 'Не удалось выполнить действие';
}
