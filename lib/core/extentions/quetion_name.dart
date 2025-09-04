import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/generated/app_localizations.dart';

extension QuestionName on int {
  String questionName() {
    final appLocalizations =
        AppLocalizations.of(AppRouter.navigationKey.currentContext!)!;
    switch (this) {
      case 0:
        return appLocalizations.q1;
      case 1:
        return appLocalizations.q2;
      case 2:
        return appLocalizations.q3;
      case 3:
        return appLocalizations.q4;
      case 4:
        return appLocalizations.q5;
      case 5:
        return appLocalizations.q6;
      case 6:
        return appLocalizations.q7;
      case 7:
        return appLocalizations.q8;
      case 8:
        return appLocalizations.q9;
      case 9:
        return appLocalizations.q10;
      case 10:
        return appLocalizations.q11;
      case 11:
        return appLocalizations.q12;
      case 12:
        return appLocalizations.q13;
      case 13:
        return appLocalizations.q14;
      case 14:
        return appLocalizations.q15;
      case 15:
        return appLocalizations.q16;
      case 16:
        return appLocalizations.q17;
      case 17:
        return appLocalizations.q18;
      case 18:
        return appLocalizations.q19;
      case 19:
        return appLocalizations.q20;
      case 20:
        return appLocalizations.q21;
      case 21:
        return appLocalizations.q22;
      case 22:
        return appLocalizations.q23;
      case 23:
        return appLocalizations.q24;
      case 24:
        return appLocalizations.q25;
      case 25:
        return appLocalizations.q26;
      case 26:
        return appLocalizations.q27;
      case 27:
        return appLocalizations.q28;
      case 28:
        return appLocalizations.q29;
      case 29:
        return appLocalizations.q30;
      default:
        return appLocalizations.q1;
    }
  }
}
