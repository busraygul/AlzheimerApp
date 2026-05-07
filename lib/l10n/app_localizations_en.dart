// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get patientLogin => 'PATIENT LOGIN';

  @override
  String get caregiverLogin => 'CAREGIVER LOGIN';

  @override
  String get assistantTitle => 'Your Assistant';

  @override
  String get assistantSubtitle => 'Tap a button to get help';

  @override
  String get whoIsThis => 'Who is\nThis?';

  @override
  String get whatIsThis => 'What is\nThis?';

  @override
  String get myMedicines => 'My\nMedicines';

  @override
  String get helpHome => 'Help /\nHome';
}
