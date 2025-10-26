import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @appName.
  ///
  /// In vi, this message translates to:
  /// **'Nền tảng Flutter Base'**
  String get appName;

  /// No description provided for @welcome.
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng'**
  String get welcome;

  /// No description provided for @loading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải...'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In vi, this message translates to:
  /// **'Hủy'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In vi, this message translates to:
  /// **'Đồng ý'**
  String get ok;

  /// No description provided for @save.
  ///
  /// In vi, this message translates to:
  /// **'Lưu'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In vi, this message translates to:
  /// **'Xóa'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa'**
  String get edit;

  /// No description provided for @confirm.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận'**
  String get confirm;

  /// No description provided for @error.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi'**
  String get error;

  /// No description provided for @network_error.
  ///
  /// In vi, this message translates to:
  /// **'Kết nối mạng không ổn định. Vui lòng thử lại.'**
  String get network_error;

  /// No description provided for @unknown_error.
  ///
  /// In vi, this message translates to:
  /// **'Đã xảy ra lỗi. Vui lòng thử lại sau.'**
  String get unknown_error;

  /// No description provided for @login_title.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập'**
  String get login_title;

  /// No description provided for @login_description.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng đăng nhập để tiếp tục.'**
  String get login_description;

  /// No description provided for @login_email.
  ///
  /// In vi, this message translates to:
  /// **'Email'**
  String get login_email;

  /// No description provided for @login_password.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get login_password;

  /// No description provided for @login_button.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập'**
  String get login_button;

  /// No description provided for @login_with_google.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập bằng Google'**
  String get login_with_google;

  /// No description provided for @login_with_apple.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập bằng Apple'**
  String get login_with_apple;

  /// No description provided for @login_forgot_password.
  ///
  /// In vi, this message translates to:
  /// **'Quên mật khẩu?'**
  String get login_forgot_password;

  /// No description provided for @login_no_account.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tài khoản?'**
  String get login_no_account;

  /// No description provided for @login_register_now.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký ngay'**
  String get login_register_now;

  /// No description provided for @register_title.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký'**
  String get register_title;

  /// No description provided for @register_description.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản mới của bạn.'**
  String get register_description;

  /// No description provided for @register_name.
  ///
  /// In vi, this message translates to:
  /// **'Họ và tên'**
  String get register_name;

  /// No description provided for @register_email.
  ///
  /// In vi, this message translates to:
  /// **'Email'**
  String get register_email;

  /// No description provided for @register_password.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get register_password;

  /// No description provided for @register_confirm_password.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận mật khẩu'**
  String get register_confirm_password;

  /// No description provided for @register_button.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký'**
  String get register_button;

  /// No description provided for @register_success.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký thành công! Vui lòng kiểm tra email để xác thực.'**
  String get register_success;

  /// No description provided for @verify_email_title.
  ///
  /// In vi, this message translates to:
  /// **'Xác minh email'**
  String get verify_email_title;

  /// No description provided for @verify_email_description.
  ///
  /// In vi, this message translates to:
  /// **'Chúng tôi đã gửi liên kết xác minh đến email của bạn. Hãy xác nhận để tiếp tục.'**
  String get verify_email_description;

  /// No description provided for @verify_email_button.
  ///
  /// In vi, this message translates to:
  /// **'Tôi đã xác minh'**
  String get verify_email_button;

  /// No description provided for @verify_email_resend.
  ///
  /// In vi, this message translates to:
  /// **'Gửi lại email'**
  String get verify_email_resend;

  /// No description provided for @profile_title.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ cá nhân'**
  String get profile_title;

  /// No description provided for @profile_edit.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa hồ sơ'**
  String get profile_edit;

  /// No description provided for @profile_name.
  ///
  /// In vi, this message translates to:
  /// **'Họ tên'**
  String get profile_name;

  /// No description provided for @profile_email.
  ///
  /// In vi, this message translates to:
  /// **'Email'**
  String get profile_email;

  /// No description provided for @profile_update_success.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật hồ sơ thành công.'**
  String get profile_update_success;

  /// No description provided for @logout.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get logout;

  /// No description provided for @logout_confirm.
  ///
  /// In vi, this message translates to:
  /// **'Bạn có chắc chắn muốn đăng xuất không?'**
  String get logout_confirm;

  /// No description provided for @splash_message.
  ///
  /// In vi, this message translates to:
  /// **'Đang khởi tạo ứng dụng...'**
  String get splash_message;

  /// No description provided for @onboarding_skip.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua'**
  String get onboarding_skip;

  /// No description provided for @onboarding_next.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục'**
  String get onboarding_next;

  /// No description provided for @onboarding_done.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu ngay'**
  String get onboarding_done;

  /// No description provided for @home_title.
  ///
  /// In vi, this message translates to:
  /// **'Trang chủ'**
  String get home_title;

  /// Thông điệp chào mừng có tên người dùng
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng trở lại, {name}!'**
  String home_welcome(Object name);

  /// Hiển thị phiên bản ứng dụng
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản {version}'**
  String version(Object version);

  /// No description provided for @notifySuccessTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thành công'**
  String get notifySuccessTitle;

  /// No description provided for @notifyErrorTitle.
  ///
  /// In vi, this message translates to:
  /// **'Lỗi'**
  String get notifyErrorTitle;

  /// No description provided for @notifyWarningTitle.
  ///
  /// In vi, this message translates to:
  /// **'Cảnh báo'**
  String get notifyWarningTitle;

  /// No description provided for @notifyInfoTitle.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin'**
  String get notifyInfoTitle;

  /// No description provided for @notifySuccessMessage.
  ///
  /// In vi, this message translates to:
  /// **'Hoạt động đã hoàn tất thành công.'**
  String get notifySuccessMessage;

  /// No description provided for @notifyErrorMessage.
  ///
  /// In vi, this message translates to:
  /// **'Đã xảy ra lỗi trong quá trình thực hiện.'**
  String get notifyErrorMessage;

  /// No description provided for @notifyWarningMessage.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng cẩn thận khi thực hiện hoạt động này.'**
  String get notifyWarningMessage;

  /// No description provided for @notifyInfoMessage.
  ///
  /// In vi, this message translates to:
  /// **'Đây là một số thông tin quan trọng liên quan đến hoạt động.'**
  String get notifyInfoMessage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
