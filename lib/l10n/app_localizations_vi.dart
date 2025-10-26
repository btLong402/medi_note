// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Nền tảng Flutter Base';

  @override
  String get welcome => 'Chào mừng';

  @override
  String get loading => 'Đang tải...';

  @override
  String get retry => 'Thử lại';

  @override
  String get cancel => 'Hủy';

  @override
  String get ok => 'Đồng ý';

  @override
  String get save => 'Lưu';

  @override
  String get delete => 'Xóa';

  @override
  String get edit => 'Chỉnh sửa';

  @override
  String get confirm => 'Xác nhận';

  @override
  String get error => 'Lỗi';

  @override
  String get network_error => 'Kết nối mạng không ổn định. Vui lòng thử lại.';

  @override
  String get unknown_error => 'Đã xảy ra lỗi. Vui lòng thử lại sau.';

  @override
  String get login_title => 'Đăng nhập';

  @override
  String get login_description => 'Vui lòng đăng nhập để tiếp tục.';

  @override
  String get login_email => 'Email';

  @override
  String get login_password => 'Mật khẩu';

  @override
  String get login_button => 'Đăng nhập';

  @override
  String get login_with_google => 'Đăng nhập bằng Google';

  @override
  String get login_with_apple => 'Đăng nhập bằng Apple';

  @override
  String get login_forgot_password => 'Quên mật khẩu?';

  @override
  String get login_no_account => 'Chưa có tài khoản?';

  @override
  String get login_register_now => 'Đăng ký ngay';

  @override
  String get register_title => 'Đăng ký';

  @override
  String get register_description => 'Tạo tài khoản mới của bạn.';

  @override
  String get register_name => 'Họ và tên';

  @override
  String get register_email => 'Email';

  @override
  String get register_password => 'Mật khẩu';

  @override
  String get register_confirm_password => 'Xác nhận mật khẩu';

  @override
  String get register_button => 'Đăng ký';

  @override
  String get register_success =>
      'Đăng ký thành công! Vui lòng kiểm tra email để xác thực.';

  @override
  String get verify_email_title => 'Xác minh email';

  @override
  String get verify_email_description =>
      'Chúng tôi đã gửi liên kết xác minh đến email của bạn. Hãy xác nhận để tiếp tục.';

  @override
  String get verify_email_button => 'Tôi đã xác minh';

  @override
  String get verify_email_resend => 'Gửi lại email';

  @override
  String get profile_title => 'Hồ sơ cá nhân';

  @override
  String get profile_edit => 'Chỉnh sửa hồ sơ';

  @override
  String get profile_name => 'Họ tên';

  @override
  String get profile_email => 'Email';

  @override
  String get profile_update_success => 'Cập nhật hồ sơ thành công.';

  @override
  String get logout => 'Đăng xuất';

  @override
  String get logout_confirm => 'Bạn có chắc chắn muốn đăng xuất không?';

  @override
  String get splash_message => 'Đang khởi tạo ứng dụng...';

  @override
  String get onboarding_skip => 'Bỏ qua';

  @override
  String get onboarding_next => 'Tiếp tục';

  @override
  String get onboarding_done => 'Bắt đầu ngay';

  @override
  String get home_title => 'Trang chủ';

  @override
  String home_welcome(Object name) {
    return 'Chào mừng trở lại, $name!';
  }

  @override
  String version(Object version) {
    return 'Phiên bản $version';
  }

  @override
  String get notifySuccessTitle => 'Thành công';

  @override
  String get notifyErrorTitle => 'Lỗi';

  @override
  String get notifyWarningTitle => 'Cảnh báo';

  @override
  String get notifyInfoTitle => 'Thông tin';

  @override
  String get notifySuccessMessage => 'Hoạt động đã hoàn tất thành công.';

  @override
  String get notifyErrorMessage => 'Đã xảy ra lỗi trong quá trình thực hiện.';

  @override
  String get notifyWarningMessage =>
      'Vui lòng cẩn thận khi thực hiện hoạt động này.';

  @override
  String get notifyInfoMessage =>
      'Đây là một số thông tin quan trọng liên quan đến hoạt động.';
}
