import 'package:logger/logger.dart';

Logger get logger => Log.instance;

Logger get loggerWS => LogWS.instance;

class LogWS extends Logger {
  LogWS._()
      : super(
            printer: PrettyPrinter(printTime: true, lineLength: 200),
            level: Level.error);
  static final instance = Log._();
}

class Log extends Logger {
  Log._() : super(printer: PrettyPrinter(printTime: true, methodCount: 0));
  static final instance = Log._();
}
