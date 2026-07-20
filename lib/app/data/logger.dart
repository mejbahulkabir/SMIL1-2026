import 'dart:developer';

enum LogMode { debug, live }

class AppLog {
  static LogMode _logMode = LogMode.debug;

  static void init(LogMode mode) {
    AppLog._logMode = mode;
  }

  static void logPrint(dynamic value, {dynamic className, String? errorOn}) {
    if (_logMode == LogMode.debug) {
      if (errorOn != null) {
        log("my-tag: ${className ?? ""} ===> $errorOn ===>  $value");
      } else {
        log("my-tag: ${className ?? ""} ===>   $value");
      }
    }
  }
}