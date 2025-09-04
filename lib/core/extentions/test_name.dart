import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/generated/app_localizations.dart';

extension TestName on int {
  String testName() {
    final appLocalizations =
        AppLocalizations.of(AppRouter.navigationKey.currentContext!)!;
    switch (this) {
      case 0:
        return appLocalizations.t1;
      case 1:
        return appLocalizations.t2;
      case 2:
        return appLocalizations.t3;
      case 3:
        return appLocalizations.t4;
      case 4:
        return appLocalizations.t5;
      case 5:
        return appLocalizations.t6;
      case 6:
        return appLocalizations.t7;
      case 7:
        return appLocalizations.t8;
      case 8:
        return appLocalizations.t9;
      case 9:
        return appLocalizations.t10;
      case 10:
        return appLocalizations.t11;
      case 11:
        return appLocalizations.t12;
      case 12:
        return appLocalizations.t13;
      case 13:
        return appLocalizations.t14;
      case 14:
        return appLocalizations.t15;
      case 15:
        return appLocalizations.t16;
      case 16:
        return appLocalizations.t17;
      case 17:
        return appLocalizations.t18;
      case 18:
        return appLocalizations.t19;
      case 19:
        return appLocalizations.t20;
      case 20:
        return appLocalizations.t21;
      case 21:
        return appLocalizations.t22;
      case 22:
        return appLocalizations.t23;
      case 23:
        return appLocalizations.t24;
      case 24:
        return appLocalizations.t25;
      case 25:
        return appLocalizations.t26;
      case 26:
        return appLocalizations.t27;
      case 27:
        return appLocalizations.t28;
      case 28:
        return appLocalizations.t29;
      case 29:
        return appLocalizations.t30;
      default:
        return appLocalizations.t1;
    }
  }
}
