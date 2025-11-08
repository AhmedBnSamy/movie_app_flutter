import 'package:sentry_flutter/sentry_flutter.dart';

/// Centralized error logging utility
/// Currently using Sentry - can be switched to Firebase Crashlytics
class ErrorLogger {
  /// Log an error with context
  static Future<void> logError(
      dynamic error,
      StackTrace? stackTrace, {
        String? hint,
        Map<String, dynamic>? extras,
      }) async {
    try {
      // Using Sentry
      await Sentry.captureException(
        error,
        stackTrace: stackTrace,
        hint: hint != null ? Hint.withMap({'hint': hint}) : null,
        withScope: (scope) {
          if (extras != null) {
            extras.forEach((key, value) {
              scope.setExtra(key, value);
            });
          }
        },
      );

      // To switch to Firebase Crashlytics, replace above with:
      /*
      await FirebaseCrashlytics.instance.recordError(
        error,
        stackTrace,
        reason: hint,
        information: extras?.entries.map((e) => '${e.key}: ${e.value}').toList() ?? [],
        fatal: false,
      );
      */
    } catch (e) {
      // Fallback to print if logging service fails
      print('Error logging failed: $e');
      print('Original error: $error');
    }
  }

  /// Log a custom message
  static Future<void> logMessage(
      String message, {
        SentryLevel level = SentryLevel.info,
      }) async {
    try {
      await Sentry.captureMessage(message, level: level);

      // Firebase Crashlytics alternative:
      /*
      await FirebaseCrashlytics.instance.log(message);
      */
    } catch (e) {
      print('Message logging failed: $e');
    }
  }

  /// Set user context for error tracking
  static Future<void> setUser(String userId, {String? email}) async {
    try {
      await Sentry.configureScope((scope) {
        scope.setUser(SentryUser(id: userId, email: email));
      });

      // Firebase Crashlytics alternative:
      /*
      await FirebaseCrashlytics.instance.setUserIdentifier(userId);
      if (email != null) {
        await FirebaseCrashlytics.instance.setCustomKey('user_email', email);
      }
      */
    } catch (e) {
      print('User context setting failed: $e');
    }
  }
}