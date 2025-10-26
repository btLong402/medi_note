// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `My Flutter Base`
  String get appName {
    return Intl.message('My Flutter Base', name: 'appName', desc: '', args: []);
  }

  /// `Welcome`
  String get welcome {
    return Intl.message('Welcome', name: 'welcome', desc: '', args: []);
  }

  /// `Loading...`
  String get loading {
    return Intl.message('Loading...', name: 'loading', desc: '', args: []);
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Network connection failed. Please try again.`
  String get network_error {
    return Intl.message(
      'Network connection failed. Please try again.',
      name: 'network_error',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again later.`
  String get unknown_error {
    return Intl.message(
      'Something went wrong. Please try again later.',
      name: 'unknown_error',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login_title {
    return Intl.message('Login', name: 'login_title', desc: '', args: []);
  }

  /// `Please sign in to continue.`
  String get login_description {
    return Intl.message(
      'Please sign in to continue.',
      name: 'login_description',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get login_email {
    return Intl.message('Email', name: 'login_email', desc: '', args: []);
  }

  /// `Password`
  String get login_password {
    return Intl.message('Password', name: 'login_password', desc: '', args: []);
  }

  /// `Sign In`
  String get login_button {
    return Intl.message('Sign In', name: 'login_button', desc: '', args: []);
  }

  /// `Sign in with Google`
  String get login_with_google {
    return Intl.message(
      'Sign in with Google',
      name: 'login_with_google',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Apple`
  String get login_with_apple {
    return Intl.message(
      'Sign in with Apple',
      name: 'login_with_apple',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get login_forgot_password {
    return Intl.message(
      'Forgot password?',
      name: 'login_forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get login_no_account {
    return Intl.message(
      'Don\'t have an account?',
      name: 'login_no_account',
      desc: '',
      args: [],
    );
  }

  /// `Register now`
  String get login_register_now {
    return Intl.message(
      'Register now',
      name: 'login_register_now',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register_title {
    return Intl.message('Register', name: 'register_title', desc: '', args: []);
  }

  /// `Create your account.`
  String get register_description {
    return Intl.message(
      'Create your account.',
      name: 'register_description',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get register_name {
    return Intl.message('Full Name', name: 'register_name', desc: '', args: []);
  }

  /// `Email`
  String get register_email {
    return Intl.message('Email', name: 'register_email', desc: '', args: []);
  }

  /// `Password`
  String get register_password {
    return Intl.message(
      'Password',
      name: 'register_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get register_confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'register_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get register_button {
    return Intl.message('Sign Up', name: 'register_button', desc: '', args: []);
  }

  /// `Registration successful! Please check your email.`
  String get register_success {
    return Intl.message(
      'Registration successful! Please check your email.',
      name: 'register_success',
      desc: '',
      args: [],
    );
  }

  /// `Verify your email`
  String get verify_email_title {
    return Intl.message(
      'Verify your email',
      name: 'verify_email_title',
      desc: '',
      args: [],
    );
  }

  /// `We’ve sent a verification link to your email. Please confirm to continue.`
  String get verify_email_description {
    return Intl.message(
      'We’ve sent a verification link to your email. Please confirm to continue.',
      name: 'verify_email_description',
      desc: '',
      args: [],
    );
  }

  /// `I’ve verified my email`
  String get verify_email_button {
    return Intl.message(
      'I’ve verified my email',
      name: 'verify_email_button',
      desc: '',
      args: [],
    );
  }

  /// `Resend email`
  String get verify_email_resend {
    return Intl.message(
      'Resend email',
      name: 'verify_email_resend',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile_title {
    return Intl.message('Profile', name: 'profile_title', desc: '', args: []);
  }

  /// `Edit Profile`
  String get profile_edit {
    return Intl.message(
      'Edit Profile',
      name: 'profile_edit',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get profile_name {
    return Intl.message('Name', name: 'profile_name', desc: '', args: []);
  }

  /// `Email`
  String get profile_email {
    return Intl.message('Email', name: 'profile_email', desc: '', args: []);
  }

  /// `Profile updated successfully.`
  String get profile_update_success {
    return Intl.message(
      'Profile updated successfully.',
      name: 'profile_update_success',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Are you sure you want to log out?`
  String get logout_confirm {
    return Intl.message(
      'Are you sure you want to log out?',
      name: 'logout_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Initializing application...`
  String get splash_message {
    return Intl.message(
      'Initializing application...',
      name: 'splash_message',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get onboarding_skip {
    return Intl.message('Skip', name: 'onboarding_skip', desc: '', args: []);
  }

  /// `Next`
  String get onboarding_next {
    return Intl.message('Next', name: 'onboarding_next', desc: '', args: []);
  }

  /// `Get Started`
  String get onboarding_done {
    return Intl.message(
      'Get Started',
      name: 'onboarding_done',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home_title {
    return Intl.message('Home', name: 'home_title', desc: '', args: []);
  }

  /// `Welcome back, {name}!`
  String home_welcome(Object name) {
    return Intl.message(
      'Welcome back, $name!',
      name: 'home_welcome',
      desc: 'Personalized welcome message with user name',
      args: [name],
    );
  }

  /// `Version {version}`
  String version(Object version) {
    return Intl.message(
      'Version $version',
      name: 'version',
      desc: 'App version display',
      args: [version],
    );
  }

  /// `Success`
  String get notifySuccessTitle {
    return Intl.message(
      'Success',
      name: 'notifySuccessTitle',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get notifyErrorTitle {
    return Intl.message('Error', name: 'notifyErrorTitle', desc: '', args: []);
  }

  /// `Warning`
  String get notifyWarningTitle {
    return Intl.message(
      'Warning',
      name: 'notifyWarningTitle',
      desc: '',
      args: [],
    );
  }

  /// `Information`
  String get notifyInfoTitle {
    return Intl.message(
      'Information',
      name: 'notifyInfoTitle',
      desc: '',
      args: [],
    );
  }

  /// `The operation completed successfully.`
  String get notifySuccessMessage {
    return Intl.message(
      'The operation completed successfully.',
      name: 'notifySuccessMessage',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred during the operation.`
  String get notifyErrorMessage {
    return Intl.message(
      'An error occurred during the operation.',
      name: 'notifyErrorMessage',
      desc: '',
      args: [],
    );
  }

  /// `Please be cautious while performing this operation.`
  String get notifyWarningMessage {
    return Intl.message(
      'Please be cautious while performing this operation.',
      name: 'notifyWarningMessage',
      desc: '',
      args: [],
    );
  }

  /// `Here is some important information regarding the operation.`
  String get notifyInfoMessage {
    return Intl.message(
      'Here is some important information regarding the operation.',
      name: 'notifyInfoMessage',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'vi'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
