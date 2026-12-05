// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginEmailInvalid => 'Nhập email hợp lệ';

  @override
  String get loginPasswordLabel => 'Mật khẩu';

  @override
  String get loginPasswordTooShort => 'Tối thiểu 6 ký tự';

  @override
  String get loginSubmitButton => 'Đăng nhập';

  @override
  String get loginNoAccount => 'Chưa có tài khoản? Đăng ký';

  @override
  String get loginGenericError =>
      'Không thể đăng nhập. Kiểm tra kết nối internet.';

  @override
  String get registerTitle => 'Đăng ký';

  @override
  String get registerEstablishmentSectionTitle => 'Đăng ký cơ sở';

  @override
  String get registerFullNameLabel => 'Họ tên';

  @override
  String get registerFullNameRequired => 'Nhập họ tên';

  @override
  String get registerPhoneLabel => 'Số điện thoại';

  @override
  String get registerPhoneRequired => 'Nhập số điện thoại';

  @override
  String get registerYourEstablishmentTitle => 'Cơ sở của bạn';

  @override
  String get registerIcoLabel => 'IČO';

  @override
  String get registerIcoHint => '8 chữ số';

  @override
  String get registerIcoInvalid => 'Nhập IČO hợp lệ (8 chữ số)';

  @override
  String get registerEstablishmentNameLabel => 'Tên cơ sở';

  @override
  String get registerEstablishmentNameHint =>
      'Tự động điền từ ARES hoặc nhập thủ công';

  @override
  String get registerEstablishmentNameRequired => 'Nhập tên cơ sở';

  @override
  String get registerAddressLabel => 'Địa chỉ';

  @override
  String get registerAddressRequired => 'Nhập địa chỉ cơ sở';

  @override
  String get registerSubmitButton => 'Đăng ký';

  @override
  String get registerIcoNotFoundInAres =>
      'Không tìm thấy tổ chức trong ARES — vui lòng nhập tên và địa chỉ thủ công.';

  @override
  String get registerIcoFoundInAres => 'Đã lấy dữ liệu từ ARES.';

  @override
  String get registerEmailConfirmationNeeded =>
      'Đăng ký gần hoàn tất! Xác nhận email qua liên kết trong thư, sau đó đăng nhập.';

  @override
  String get registerGenericError =>
      'Không thể đăng ký. Kiểm tra thông tin đã nhập và kết nối internet.';

  @override
  String get registerIcoAlreadyRegistered =>
      'Cơ sở có IČO này đã được đăng ký trong hệ thống. Vui lòng liên hệ quản trị viên công ty dịch vụ.';

  @override
  String get registerEmailAlreadyRegistered =>
      'Người dùng với email này đã được đăng ký.';

  @override
  String get authGateProfileNotFound =>
      'Không tìm thấy hồ sơ người dùng.\nCó vẻ đăng ký chưa hoàn tất — hãy xác nhận email.';

  @override
  String get authGateSignOutRetry => 'Đăng xuất và thử lại';

  @override
  String get statusRequestNew => 'Mới';

  @override
  String get statusRequestScheduled => 'Đã hẹn thời gian';

  @override
  String get statusRequestDone => 'Đã hoàn thành';

  @override
  String get statusRequestCancelled => 'Đã hủy';

  @override
  String get statusEquipmentActive => 'Đang hoạt động';

  @override
  String get statusEquipmentInRepair => 'Đang sửa chữa';

  @override
  String get statusEquipmentDecommissioned => 'Đã ngừng sử dụng';

  @override
  String get adminHomeActiveTab => 'Yêu cầu đang xử lý';

  @override
  String get adminHomeDoneTab => 'Yêu cầu đã hoàn thành';

  @override
  String get adminHomeClientsTab => 'Khách hàng';

  @override
  String get signOutTooltip => 'Đăng xuất';

  @override
  String get navActive => 'Đang xử lý';

  @override
  String get navDone => 'Đã hoàn thành';

  @override
  String requestsLoadError(String error) {
    return 'Không thể tải yêu cầu: $error';
  }

  @override
  String get noActiveRequests => 'Chưa có yêu cầu đang xử lý';

  @override
  String get noDoneRequests => 'Chưa có yêu cầu đã hoàn thành';

  @override
  String get mapsOpenError => 'Không thể mở bản đồ';

  @override
  String get callError => 'Không thể bắt đầu cuộc gọi';

  @override
  String visitLabel(String time) {
    return 'Thăm khám: $time';
  }

  @override
  String establishmentsLoadError(String error) {
    return 'Không thể tải danh sách cơ sở: $error';
  }

  @override
  String get noEstablishments => 'Chưa có cơ sở nào';

  @override
  String get requestFallbackTitle => 'Yêu cầu';

  @override
  String requestDetailTitle(String id) {
    return 'Yêu cầu #$id';
  }

  @override
  String get chatWithClient => 'Trò chuyện với khách hàng';

  @override
  String get clientLabel => 'Khách hàng';

  @override
  String get equipmentLabel => 'Thiết bị';

  @override
  String get notSpecified => 'Chưa xác định';

  @override
  String get descriptionLabel => 'Mô tả';

  @override
  String get assignTimeButton => 'Đặt lịch hẹn';

  @override
  String changeTimeButton(String time) {
    return 'Đổi thời gian ($time)';
  }

  @override
  String get technicianCommentTitle => 'Ghi chú của kỹ thuật viên';

  @override
  String get technicianCommentHint => 'Đã làm gì, đã thay gì...';

  @override
  String get saveCommentButton => 'Lưu ghi chú';

  @override
  String get markDoneButton => 'Đánh dấu đã hoàn thành';

  @override
  String get cancelRequestButton => 'Hủy yêu cầu';

  @override
  String get cancelRequestDialogTitle => 'Hủy yêu cầu?';

  @override
  String get cancelRequestDialogContent =>
      'Hành động này chỉ có thể hoàn tác thủ công trong cơ sở dữ liệu.';

  @override
  String get cancelRequestDialogDismiss => 'Không hủy';

  @override
  String get saveChangesError => 'Không thể lưu thay đổi';

  @override
  String get chatWithTechnician => 'Trò chuyện với kỹ thuật viên';

  @override
  String get technicianName => 'Kỹ thuật viên';

  @override
  String get visitTimeLabel => 'Thời gian thăm khám';

  @override
  String get chatSendError => 'Không thể gửi tin nhắn';

  @override
  String chatTitle(String title) {
    return 'Trò chuyện · $title';
  }

  @override
  String chatLoadError(String error) {
    return 'Không thể tải cuộc trò chuyện: $error';
  }

  @override
  String get chatEmpty => 'Chưa có tin nhắn nào — hãy là người đầu tiên';

  @override
  String get chatMessageHint => 'Tin nhắn...';

  @override
  String get addEquipmentTooltip => 'Thêm thiết bị';

  @override
  String get entranceSectionTitle => 'Lối vào';

  @override
  String get photoSaveError => 'Không thể lưu ảnh';

  @override
  String get photoDeleteError => 'Không thể xóa ảnh';

  @override
  String get addEntrancePhotoLabel => 'Thêm ảnh lối vào';

  @override
  String equipmentLoadError(String error) {
    return 'Không thể tải thiết bị: $error';
  }

  @override
  String get noEquipmentYet => 'Chưa có thiết bị nào được thêm';

  @override
  String get equipmentFormEditTitle => 'Chỉnh sửa thiết bị';

  @override
  String get equipmentFormNewTitle => 'Thiết bị mới';

  @override
  String get equipmentTypeSectionTitle => 'Loại thiết bị';

  @override
  String get equipmentSubtypeSectionTitle => 'Loại thiết bị cụ thể';

  @override
  String get equipmentTypeOther => 'Khác';

  @override
  String get equipmentTypeRequired => 'Chọn loại thiết bị';

  @override
  String get equipmentTypeCustomLabel => 'Nhập loại thiết bị';

  @override
  String get equipmentTypeCustomRequired => 'Nhập loại thiết bị';

  @override
  String get modelLabel => 'Model';

  @override
  String get stickerPhotoSectionTitle => 'Ảnh tem nhãn';

  @override
  String get stickerPhotoHint =>
      'Chụp ảnh tem nhãn trên thiết bị — không cần nhập mã.';

  @override
  String get equipmentPhotosSectionTitle => 'Ảnh thiết bị';

  @override
  String get statusDropdownLabel => 'Trạng thái';

  @override
  String get installedAtNotSet => 'Chưa xác định ngày lắp đặt';

  @override
  String installedAtSet(String date) {
    return 'Đã lắp đặt: $date';
  }

  @override
  String get saveButton => 'Lưu';

  @override
  String equipmentSaveError(String error) {
    return 'Không thể lưu thiết bị: $error';
  }

  @override
  String get cameraOption => 'Máy ảnh';

  @override
  String get galleryOption => 'Thư viện ảnh';

  @override
  String get languageSwitcherTooltip => 'Ngôn ngữ';

  @override
  String get systemLanguageOption => 'Theo hệ thống';

  @override
  String get equipmentTypeFridge => 'Tủ lạnh';

  @override
  String get equipmentTypeFreezer => 'Tủ đông';

  @override
  String get equipmentTypeCombiOven => 'Lò hấp nướng đa năng';

  @override
  String get equipmentTypeStove => 'Bếp';

  @override
  String get equipmentTypeDishwasher => 'Máy rửa bát';

  @override
  String get equipmentTypeGrill => 'Vỉ nướng';

  @override
  String get equipmentTypeCoffeeMachine => 'Máy pha cà phê';

  @override
  String get equipmentTypeMixer => 'Máy trộn';

  @override
  String get equipmentTypeCuttingTable => 'Bàn sơ chế';

  @override
  String get equipmentCategoryThermal => 'Thiết bị gia nhiệt';

  @override
  String get equipmentCategoryRefrigeration => 'Thiết bị làm lạnh';

  @override
  String get equipmentCategoryDishwashing => 'Thiết bị rửa bát';

  @override
  String get equipmentCategoryFoodPrep => 'Thiết bị sơ chế thực phẩm';

  @override
  String get equipmentCategoryPizzaBakery => 'Pizza & lò bánh';

  @override
  String get equipmentCategoryBar => 'Thiết bị pha chế';

  @override
  String get equipmentCategoryWater => 'Xử lý nước';

  @override
  String get equipmentTypeOven => 'Lò nướng';

  @override
  String get equipmentTypeFryer => 'Nồi chiên';

  @override
  String get equipmentTypeSalamander => 'Lò salamander';

  @override
  String get equipmentTypeBainMarie => 'Nồi hâm cách thủy';

  @override
  String get equipmentTypeMicrowave => 'Lò vi sóng';

  @override
  String get equipmentTypeColdTable => 'Bàn lạnh';

  @override
  String get equipmentTypeDisplayCase => 'Tủ trưng bày';

  @override
  String get equipmentTypeBlastChiller => 'Tủ đông nhanh';

  @override
  String get equipmentTypeGlasswasher => 'Máy rửa ly';

  @override
  String get equipmentTypeHoodDishwasher => 'Máy rửa dạng vòm';

  @override
  String get equipmentTypeConveyorDishwasher => 'Máy rửa băng chuyền';

  @override
  String get equipmentTypeMeatGrinder => 'Máy xay thịt';

  @override
  String get equipmentTypeSlicer => 'Máy thái lát';

  @override
  String get equipmentTypeVegetableCutter => 'Máy cắt rau củ';

  @override
  String get equipmentTypeCutter => 'Máy cắt trộn';

  @override
  String get equipmentTypeBlender => 'Máy xay sinh tố';

  @override
  String get equipmentTypePizzaOven => 'Lò pizza';

  @override
  String get equipmentTypeDoughMixer => 'Máy trộn bột';

  @override
  String get equipmentTypeDoughSheeter => 'Máy cán bột';

  @override
  String get equipmentTypeProvingCabinet => 'Tủ ủ bột';

  @override
  String get equipmentTypeCoffeeGrinder => 'Máy xay cà phê';

  @override
  String get equipmentTypeIceMaker => 'Máy làm đá';

  @override
  String get equipmentTypeDrinkCooler => 'Tủ làm lạnh đồ uống';

  @override
  String get equipmentTypePostMix => 'Máy pha nước ngọt';

  @override
  String get equipmentTypeWaterSoftener => 'Máy làm mềm nước';

  @override
  String get equipmentTypeWaterFilter => 'Bộ lọc nước';

  @override
  String get equipmentTypePump => 'Máy bơm';

  @override
  String get equipmentTypeReverseOsmosis => 'Thẩm thấu ngược';

  @override
  String get clientEquipmentTab => 'Thiết bị của tôi';

  @override
  String get profileTitle => 'Hồ sơ';

  @override
  String get profilePersonalDataTitle => 'Thông tin cá nhân';

  @override
  String get profileSaved => 'Đã lưu thông tin';

  @override
  String get profileSaveError => 'Không thể lưu thông tin';

  @override
  String get profileEmailSectionTitle => 'Email';

  @override
  String get profileEmailHint =>
      'Sau khi đổi email, có thể cần xác nhận qua liên kết trong thư.';

  @override
  String get profileChangeEmailButton => 'Đổi email';

  @override
  String get emailChangeRequested =>
      'Đã gửi yêu cầu. Kiểm tra hộp thư nếu cần xác nhận.';

  @override
  String get emailChangeError => 'Không thể đổi email';

  @override
  String get profilePasswordSectionTitle => 'Mật khẩu';

  @override
  String get profileNewPasswordLabel => 'Mật khẩu mới';

  @override
  String get profileChangePasswordButton => 'Đổi mật khẩu';

  @override
  String get passwordChanged => 'Đã đổi mật khẩu';

  @override
  String get passwordChangeError => 'Không thể đổi mật khẩu';

  @override
  String get clientCreateRequestButton => 'Tạo yêu cầu sửa chữa';

  @override
  String get createRequestTitle => 'Yêu cầu mới';

  @override
  String get createRequestTypeSectionTitle => 'Loại thiết bị';

  @override
  String get createRequestEquipmentSectionTitle => 'Thiết bị';

  @override
  String get createRequestEquipmentRequired => 'Chọn thiết bị';

  @override
  String get createRequestDescriptionSectionTitle => 'Mô tả sự cố';

  @override
  String get createRequestDescriptionHint => 'Mô tả ngắn gọn điều đã xảy ra';

  @override
  String get createRequestDescriptionRequired => 'Thêm mô tả sự cố';

  @override
  String get createRequestSubmitButton => 'Gửi yêu cầu';

  @override
  String createRequestError(String error) {
    return 'Không thể tạo yêu cầu: $error';
  }

  @override
  String get establishmentSwitcherTooltip => 'Chuyển cơ sở';

  @override
  String get establishmentSwitcherAddNew => 'Thêm cơ sở';

  @override
  String get addEstablishmentTitle => 'Cơ sở mới';

  @override
  String get addEstablishmentPhoneLabel => 'Số điện thoại liên hệ của cơ sở';

  @override
  String get addEstablishmentPhoneRequired => 'Nhập số điện thoại liên hệ';

  @override
  String get addEstablishmentSubmitButton => 'Thêm';

  @override
  String get addEstablishmentGenericError =>
      'Không thể thêm cơ sở. Kiểm tra thông tin đã nhập và kết nối internet.';

  @override
  String get markDoneDialogTitle => 'Đóng yêu cầu';

  @override
  String get markDoneRepairCostLabel => 'Chi phí sửa chữa';

  @override
  String get markDonePartsCostLabel => 'Chi phí phụ tùng';

  @override
  String get markDoneCostRequired => 'Nhập số tiền';

  @override
  String get markDoneCostInvalid => 'Nhập số tiền hợp lệ';

  @override
  String get markDoneDialogCancel => 'Hủy';

  @override
  String get markDoneDialogConfirm => 'Đóng yêu cầu';

  @override
  String get requestCostRepairLabel => 'Sửa chữa';

  @override
  String get requestCostPartsLabel => 'Phụ tùng';

  @override
  String get adminHomeStatsTab => 'Thống kê';

  @override
  String get statsPeriodWeek => 'Tuần';

  @override
  String get statsPeriodMonth => 'Tháng';

  @override
  String get statsPeriodYear => 'Năm';

  @override
  String get statsPeriodCustom => 'Khoảng thời gian tùy chỉnh';

  @override
  String get statsClosedCount => 'Yêu cầu đã đóng';

  @override
  String get statsRevenue => 'Doanh thu';

  @override
  String get statsExpenses => 'Chi phí';

  @override
  String get statsProfit => 'Lợi nhuận';

  @override
  String statsLoadError(String error) {
    return 'Không thể tải thống kê: $error';
  }

  @override
  String get searchByAddressOrPhoneHint =>
      'Tìm theo địa chỉ hoặc số điện thoại';

  @override
  String get searchNoResults => 'Không tìm thấy kết quả';

  @override
  String get callUsTooltip => 'Gọi cho chúng tôi';

  @override
  String get loginForgotPassword => 'Quên mật khẩu?';

  @override
  String get forgotPasswordTitle => 'Khôi phục mật khẩu';

  @override
  String get forgotPasswordHint =>
      'Nhập email bạn đã dùng để đăng ký — chúng tôi sẽ gửi liên kết đặt lại mật khẩu tới đó.';

  @override
  String get forgotPasswordSubmitButton => 'Gửi liên kết';

  @override
  String get forgotPasswordSentMessage =>
      'Nếu email này đã được đăng ký, liên kết đặt lại mật khẩu đã được gửi tới đó. Kiểm tra hộp thư (kể cả mục Spam).';

  @override
  String get forgotPasswordBackToLogin => 'Quay lại đăng nhập';

  @override
  String get forgotPasswordGenericError =>
      'Không thể gửi email. Kiểm tra kết nối internet.';

  @override
  String get resetPasswordTitle => 'Mật khẩu mới';

  @override
  String get resetPasswordHint => 'Đặt mật khẩu mới để đăng nhập.';

  @override
  String get resetPasswordConfirmLabel => 'Nhập lại mật khẩu';

  @override
  String get resetPasswordMismatch => 'Mật khẩu không khớp';

  @override
  String get resetPasswordSubmitButton => 'Lưu mật khẩu';

  @override
  String get resetPasswordGenericError =>
      'Không thể lưu mật khẩu. Hãy thử gửi lại liên kết khôi phục.';

  @override
  String get registerPrivacyConsentPrefix => 'Tôi đồng ý với';

  @override
  String get registerPrivacyConsentLinkText =>
      'chính sách xử lý dữ liệu cá nhân';

  @override
  String get registerPrivacyConsentRequired =>
      'Vui lòng xác nhận đồng ý với chính sách xử lý dữ liệu cá nhân';

  @override
  String get privacyPolicyTitle => 'Chính sách bảo mật';

  @override
  String get privacyPolicyPlaceholder =>
      'Nội dung chính sách xử lý dữ liệu cá nhân sẽ được bổ sung sau. Nếu có thắc mắc về việc xử lý dữ liệu, hãy liên hệ quản trị viên dịch vụ.';

  @override
  String get deleteAccountSectionTitle => 'Xóa tài khoản';

  @override
  String get deleteAccountHint =>
      'Dữ liệu cá nhân (họ tên, số điện thoại) sẽ bị xóa và bạn sẽ không thể đăng nhập được nữa. Lịch sử yêu cầu của bạn vẫn được lưu trong hệ thống nhưng không gắn với tên — chúng tôi cần điều này cho mục đích kế toán.';

  @override
  String get deleteAccountButton => 'Xóa tài khoản';

  @override
  String get deleteAccountDialogTitle => 'Xóa tài khoản?';

  @override
  String get deleteAccountDialogContent =>
      'Không thể hoàn tác hành động này. Dữ liệu cá nhân sẽ bị xóa và bạn sẽ không thể đăng nhập được nữa.';

  @override
  String get deleteAccountDialogCancel => 'Hủy';

  @override
  String get deleteAccountDialogConfirm => 'Xóa';

  @override
  String get deleteAccountError =>
      'Không thể xóa tài khoản. Hãy thử lại hoặc liên hệ với chúng tôi.';

  @override
  String get plannerTitle => 'Lịch';

  @override
  String get plannerToday => 'Hôm nay';

  @override
  String get plannerUnassignedTitle => 'Chờ phân công';

  @override
  String get plannerUnassignedEmpty => 'Tất cả yêu cầu đã được phân công';

  @override
  String get plannerNoTechnicians => 'Chưa có kỹ thuật viên. Hãy thêm để xem lịch.';

  @override
  String get plannerLoadError => 'Không tải được lịch';

  @override
  String get plannerRetry => 'Thử lại';

  @override
  String get plannerPickRequestTitle => 'Lên lịch yêu cầu nào?';

  @override
  String get techniciansTitle => 'Kỹ thuật viên';

  @override
  String get technicianAddButton => 'Thêm kỹ thuật viên';

  @override
  String get technicianLabel => 'Kỹ thuật viên';

  @override
  String get technicianNameLabel => 'Tên';

  @override
  String get technicianNameRequired => 'Nhập tên';

  @override
  String get technicianPhoneLabel => 'Số điện thoại';

  @override
  String get technicianColorLabel => 'Màu trong lịch';

  @override
  String get technicianActiveLabel => 'Hiển thị trong lịch';

  @override
  String get technicianHidden => 'Đã ẩn';

  @override
  String get technicianSaveButton => 'Lưu';

  @override
  String get technicianCancelButton => 'Hủy';

  @override
  String get techniciansEmpty => 'Danh sách trống';

  @override
  String get visitSectionTitle => 'Lịch hẹn kỹ thuật viên';

  @override
  String get visitNotAssigned => 'Chưa phân công';

  @override
  String get visitAssignButton => 'Phân công kỹ thuật viên và giờ';

  @override
  String get visitChangeButton => 'Thay đổi';

  @override
  String get visitDateLabel => 'Ngày';

  @override
  String get visitStartLabel => 'Bắt đầu';

  @override
  String get visitDurationLabel => 'Thời lượng';

  @override
  String visitHoursShort(int count) {
    return '$count giờ';
  }

  @override
  String get visitConflict => 'Kỹ thuật viên đã có lịch khác vào giờ này';

  @override
  String get visitNoTechnicians => 'Hãy thêm kỹ thuật viên trong Lịch trước';

  @override
  String get visitSaveButton => 'Lên lịch';

  @override
  String get webPushBannerText => 'Bật thông báo để biết ngay tin nhắn mới và thay đổi của yêu cầu.';

  @override
  String get webPushEnableButton => 'Bật';

  @override
  String get webPushInstallHint => 'Để nhận thông báo trên iPhone, hãy thêm ứng dụng vào Màn hình chính: nút Chia sẻ → Thêm vào MH chính, rồi mở ứng dụng từ đó.';

  @override
  String get webPushEnabled => 'Đã bật thông báo';

  @override
  String get webPushFailed => 'Không bật được thông báo. Hãy kiểm tra quyền trong cài đặt trình duyệt.';

  @override
  String get webPushDismissTooltip => 'Ẩn';

  @override
  String requestCreatedAt(String date) {
    return 'Tạo lúc: $date';
  }

  @override
  String get pendingApprovalTitle => 'Đăng ký đang chờ duyệt';

  @override
  String get pendingApprovalText => 'Cảm ơn bạn đã đăng ký! Chúng tôi sẽ kiểm tra tài khoản của bạn. Sau khi được duyệt, bạn có thể bắt đầu sử dụng ứng dụng.';

  @override
  String get pendingApprovalCheck => 'Kiểm tra lại';

  @override
  String get pendingApprovalStillWaiting => 'Đăng ký vẫn đang chờ duyệt';

  @override
  String get registrationRejectedTitle => 'Đăng ký không được duyệt';

  @override
  String get registrationRejectedText => 'Vui lòng liên hệ với chúng tôi để biết thêm thông tin.';

  @override
  String get callUsButton => 'Gọi cho chúng tôi';

  @override
  String get signOutButton => 'Đăng xuất';

  @override
  String get pendingRegistrationsTitle => 'Chờ duyệt';

  @override
  String get approveButton => 'Duyệt';

  @override
  String get rejectButton => 'Từ chối';

  @override
  String get rejectRegistrationConfirm => 'Từ chối đăng ký này?';

  @override
  String get registrationApprovedSnack => 'Đã duyệt đăng ký';

  @override
  String get registrationRejectedSnack => 'Đã từ chối đăng ký';

  @override
  String get registrationActionError => 'Không thực hiện được thao tác';
}
