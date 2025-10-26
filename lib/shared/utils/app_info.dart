import 'package:flutter/services.dart';

class AppInfo {
  AppInfo._();

  static final _instance = AppInfo._();

  factory AppInfo() => _instance;

  Future<String> getReleaseVersion() async {
    final contents = await rootBundle.loadString('pubspec.yaml');
    final lines = contents.split('\n');
    for (var line in lines) {
      if (line.startsWith('version:')) {
        final version = line.split(':')[1].trim();
        return version;
      }
    }
    return 'Error: Version not found';
  }

  Future<String> getBuildNumber() async {
    final contents = await rootBundle.loadString('pubspec.yaml');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('build:')) {
        final build = line.split(':')[1].trim();
        return build;
      }
    }
    return 'Error: Build number not found';
  }

  Future<String> getApplicationId() async {
    final contents = await rootBundle.loadString('android/app/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('applicationId')) {
        final applicationId = line.split(' ')[1].replaceAll('"', '');
        return applicationId;
      }
    }
    return 'Error: Application ID not found';
  }

  Future<String> getPackageName() async {
    final contents = await rootBundle.loadString('pubspec.yaml');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('name:')) {
        final packageName = line.split(':')[1].trim();
        return packageName;
      }
    }
    return 'Error: Package name not found';
  }

  Future<String> getAppName() async {
    final contents = await rootBundle.loadString('pubspec.yaml');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('name:')) {
        final appName = line.split(':')[1].trim();
        return appName;
      }
    }
    return 'Error: App name not found';
  }

  Future<String> getBuildType() async {
    final contents = await rootBundle.loadString('android/app/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('buildTypes {')) {
        final buildType = line.split(' ')[1];
        return buildType;
      }
    }
    return 'Error: Build type not found';
  }

  Future<String> getFlavor() async {
    final contents = await rootBundle.loadString('android/app/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('flavorDimensions')) {
        final flavor = line.split(' ')[1];
        return flavor;
      }
    }
    return 'Error: Flavor not found';
  }

  Future<String> getDartVersion() async {
    final contents = await rootBundle.loadString('pubspec.yaml');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('environment:')) {
        final dartVersion = line.split(':')[1].trim();
        return dartVersion;
      }
    }
    return 'Error: Dart version not found';
  }

  Future<String> getFlutterVersion() async {
    final contents = await rootBundle.loadString('pubspec.yaml');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('flutter:')) {
        final flutterVersion = line.split(':')[1].trim();
        return flutterVersion;
      }
    }
    return 'Error: Flutter version not found';
  }

  Future<String> getDartSdk() async {
    final contents = await rootBundle.loadString('pubspec.yaml');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('sdk:')) {
        final dartSdk = line.split(':')[1].trim();
        return dartSdk;
      }
    }
    return 'Error: Dart SDK not found';
  }

  Future<String> getFlutterSdk() async {
    final contents = await rootBundle.loadString('pubspec.yaml');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('sdk: flutter')) {
        final flutterSdk = line.split(':')[1].trim();
        return flutterSdk;
      }
    }
    return 'Error: Flutter SDK not found';
  }

  Future<String> getAndroidSdk() async {
    final contents = await rootBundle.loadString('android/app/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('compileSdkVersion')) {
        final androidSdk = line.split(' ')[1];
        return androidSdk;
      }
    }
    return 'Error: Android SDK not found';
  }

  Future<String> getTargetSdk() async {
    final contents = await rootBundle.loadString('android/app/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('targetSdkVersion')) {
        final targetSdk = line.split(' ')[1];
        return targetSdk;
      }
    }
    return 'Error: Target SDK not found';
  }

  Future<String> getMinSdk() async {
    final contents = await rootBundle.loadString('android/app/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('minSdkVersion')) {
        final minSdk = line.split(' ')[1];
        return minSdk;
      }
    }
    return 'Error: Min SDK not found';
  }

  Future<String> getKotlinVersion() async {
    final contents = await rootBundle.loadString('android/app/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('ext.kotlin_version')) {
        final kotlinVersion = line.split(' ')[1];
        return kotlinVersion;
      }
    }
    return 'Error: Kotlin version not found';
  }

  Future<String> getGradleVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('classpath')) {
        final gradleVersion = line.split(' ')[1];
        return gradleVersion;
      }
    }
    return 'Error: Gradle version not found';
  }

  Future<String> getGradlePluginVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('com.android.tools.build:gradle')) {
        final gradlePluginVersion = line.split(' ')[1];
        return gradlePluginVersion;
      }
    }
    return 'Error: Gradle plugin version not found';
  }

  Future<String> getBuildToolsVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('buildToolsVersion')) {
        final buildToolsVersion = line.split(' ')[1];
        return buildToolsVersion;
      }
    }
    return 'Error: Build tools version not found';
  }

  Future<String> getSupportLibVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('supportLibVersion')) {
        final supportLibVersion = line.split(' ')[1];
        return supportLibVersion;
      }
    }
    return 'Error: Support lib version not found';
  }

  Future<String> getConstraintLayoutVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('constraintLayoutVersion')) {
        final constraintLayoutVersion = line.split(' ')[1];
        return constraintLayoutVersion;
      }
    }
    return 'Error: Constraint layout version not found';
  }

  Future<String> getKtxVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('ktxVersion')) {
        final ktxVersion = line.split(' ')[1];
        return ktxVersion;
      }
    }
    return 'Error: KTX version not found';
  }

  Future<String> getNavigationVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('navigationVersion')) {
        final navigationVersion = line.split(' ')[1];
        return navigationVersion;
      }
    }
    return 'Error: Navigation version not found';
  }

  Future<String> getLifecycleVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('lifecycleVersion')) {
        final lifecycleVersion = line.split(' ')[1];
        return lifecycleVersion;
      }
    }
    return 'Error: Lifecycle version not found';
  }

  Future<String> getRetrofitVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('retrofitVersion')) {
        final retrofitVersion = line.split(' ')[1];
        return retrofitVersion;
      }
    }
    return 'Error: Retrofit version not found';
  }

  Future<String> getOkhttpVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('okhttpVersion')) {
        final okhttpVersion = line.split(' ')[1];
        return okhttpVersion;
      }
    }
    return 'Error: Okhttp version not found';
  }

  Future<String> getGsonVersion() async {
    final contents = await rootBundle.loadString('android/build.gradle');
    final lines = contents.split('\n');

    for (var line in lines) {
      if (line.startsWith('gsonVersion')) {
        final gsonVersion = line.split(' ')[1];
        return gsonVersion;
      }
    }
    return 'Error: Gson version not found';
  }
}
