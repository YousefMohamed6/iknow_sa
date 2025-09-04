import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/features/parent/presentation/manager/settings/setting_bloc.dart';
import 'package:iknow/features/parent/presentation/widgets/custom_navigation_button.dart';
import 'package:iknow/generated/app_localizations.dart';

class ChangeLanguage extends StatelessWidget {
  const ChangeLanguage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final settingBloc = context.watch<SettingsBloc>();
    return CustomNavigatorButton(
      title: appLocalizations.language,
      icon: PopupMenuButton<String>(
        child: Row(
          children: [
            Text(
              settingBloc.local == 'en'
                  ? appLocalizations.english
                  : appLocalizations.arabic,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            Icon(
              Icons.keyboard_arrow_down,
              color: Theme.of(context).colorScheme.primary,
              size: 20.w,
            ),
          ],
        ),
        onSelected: (value) => settingBloc.add(
          UpdateLocalization(local: value),
        ),
        itemBuilder: (_) => [
          PopupMenuItem(
            value: 'en',
            child: Text(
              appLocalizations.english,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
          PopupMenuItem(
            value: 'ar',
            child: Text(
              appLocalizations.arabic,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
