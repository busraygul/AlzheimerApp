// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get patientLogin => 'HASTA GİRİŞİ';

  @override
  String get caregiverLogin => 'YAKIN GİRİŞİ';

  @override
  String get assistantTitle => 'Asistanın';

  @override
  String get assistantSubtitle => 'Yardım için bir butona dokun';

  @override
  String get whoIsThis => 'Bu\nkim?';

  @override
  String get whatIsThis => 'Bu\nnedir?';

  @override
  String get myMedicines => 'İlaçlarım';

  @override
  String get helpHome => 'Yardım /\nAna Sayfa';
}
