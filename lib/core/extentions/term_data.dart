import 'package:iknow/core/enums/student/school_term.dart';
import 'package:iknow/core/utils/constants/app_router.dart';
import 'package:iknow/generated/app_localizations.dart';

extension TermData on SchoolTerm {
  String termName() {
    final context = AppRouter.navigationKey.currentContext!;
    final appLocalizations = AppLocalizations.of(context)!;
    switch (this) {
      case SchoolTerm.first:
        return appLocalizations.firstTerm;
      case SchoolTerm.second:
        return appLocalizations.secondTerm;
      case SchoolTerm.third:
        return appLocalizations.thirdTerm;
    }
  }
}
