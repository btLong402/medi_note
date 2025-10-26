// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'My Flutter Base';

  @override
  String get welcome => 'Welcome';

  @override
  String get loading => 'Loading...';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get confirm => 'Confirm';

  @override
  String get error => 'Error';

  @override
  String get network_error => 'Network connection failed. Please try again.';

  @override
  String get unknown_error => 'Something went wrong. Please try again later.';

  @override
  String get login_title => 'Login';

  @override
  String get login_description => 'Please sign in to continue.';

  @override
  String get login_email => 'Email';

  @override
  String get login_password => 'Password';

  @override
  String get login_button => 'Sign In';

  @override
  String get login_with_google => 'Sign in with Google';

  @override
  String get login_with_apple => 'Sign in with Apple';

  @override
  String get login_forgot_password => 'Forgot password?';

  @override
  String get login_no_account => 'Don\'t have an account?';

  @override
  String get login_register_now => 'Register now';

  @override
  String get register_title => 'Register';

  @override
  String get register_description => 'Create your account.';

  @override
  String get register_name => 'Full Name';

  @override
  String get register_email => 'Email';

  @override
  String get register_password => 'Password';

  @override
  String get register_confirm_password => 'Confirm Password';

  @override
  String get register_button => 'Sign Up';

  @override
  String get register_success =>
      'Registration successful! Please check your email.';

  @override
  String get verify_email_title => 'Verify your email';

  @override
  String get verify_email_description =>
      'We’ve sent a verification link to your email. Please confirm to continue.';

  @override
  String get verify_email_button => 'I’ve verified my email';

  @override
  String get verify_email_resend => 'Resend email';

  @override
  String get profile_title => 'Profile';

  @override
  String get profile_edit => 'Edit Profile';

  @override
  String get profile_name => 'Name';

  @override
  String get profile_email => 'Email';

  @override
  String get profile_update_success => 'Profile updated successfully.';

  @override
  String get logout => 'Logout';

  @override
  String get logout_confirm => 'Are you sure you want to log out?';

  @override
  String get splash_message => 'Initializing application...';

  @override
  String get onboarding_skip => 'Skip';

  @override
  String get onboarding_next => 'Next';

  @override
  String get onboarding_done => 'Get Started';

  @override
  String get home_title => 'Home';

  @override
  String home_welcome(Object name) {
    return 'Welcome back, $name!';
  }

  @override
  String version(Object version) {
    return 'Version $version';
  }

  @override
  String get notifySuccessTitle => 'Success';

  @override
  String get notifyErrorTitle => 'Error';

  @override
  String get notifyWarningTitle => 'Warning';

  @override
  String get notifyInfoTitle => 'Information';

  @override
  String get notifySuccessMessage => 'The operation completed successfully.';

  @override
  String get notifyErrorMessage => 'An error occurred during the operation.';

  @override
  String get notifyWarningMessage =>
      'Please be cautious while performing this operation.';

  @override
  String get notifyInfoMessage =>
      'Here is some important information regarding the operation.';
}
