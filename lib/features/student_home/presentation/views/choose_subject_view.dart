import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:iknow/core/utils/helper/show_message.dart';
import 'package:iknow/core/widgets/custom_back_button.dart';
import 'package:iknow/core/widgets/custom_button.dart';
import 'package:iknow/core/widgets/empty_widget.dart';
import 'package:iknow/features/student_test/data/model/subject_model/subject_model.dart';
import 'package:iknow/features/student_home/presentation/views/units_table_view.dart';
import 'package:iknow/features/student_test/presentation/widgets/custom_card.dart';
import 'package:iknow/generated/app_localizations.dart';

class ChooseSubjectView extends StatelessWidget {
  const ChooseSubjectView({super.key, required this.subjects});
  static String routeName = "/student/chooseSubjects";
  final List<Subjects> subjects;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;
    ValueNotifier<Subjects?> selectedSubject = ValueNotifier(null);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          CustomBackButton(),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: IndexedStack(
            index: subjects.isEmpty ? 0 : 1,
            children: [
              EmptyWidget(
                title: AppLocalizations.of(context)!.emptyMaterial,
                message: AppLocalizations.of(context)!.emptyMaterialMessage,
              ),
              Column(
                children: [
                  SizedBox(height: 32.h),
                  Text(
                    appLocalizations.chooesMaterial,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    appLocalizations.chooesMaterialMessage,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(),
                  ),
                  SizedBox(height: 32.h),
                  Expanded(
                    child: SubjectsListView(
                      subjects: subjects,
                      onSelected: (Subjects subject) {
                        selectedSubject.value = subject;
                      },
                      selectedSubject: selectedSubject,
                    ),
                  ),
                  CustomButton(
                    text: appLocalizations.next,
                    onPressed: () async {
                      if (selectedSubject.value == null) {
                        ToastMessage.show(msg: appLocalizations.selectMaterial);
                        return;
                      }
                      context.pushNamed(
                        UnitsTableView.routeName,
                        extra: selectedSubject.value?.id,
                        queryParameters:
                            GoRouter.of(context).state.uri.queryParameters,
                      );
                    },
                  ),
                  SizedBox(height: 16.h),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SubjectsListView extends StatelessWidget {
  const SubjectsListView({
    super.key,
    required this.subjects,
    required this.onSelected,
    required this.selectedSubject,
  });
  final List<Subjects> subjects;
  final ValueNotifier<Subjects?> selectedSubject;
  final Function(Subjects) onSelected;
  @override
  Widget build(BuildContext context) {
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return ValueListenableBuilder<Subjects?>(
      valueListenable: selectedSubject,
      builder: (context, value, child) => GridView.builder(
        clipBehavior: Clip.none,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
        ),
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];
          final isSelected = subject.id == selectedSubject.value?.id;
          return CustomCard(
            imageUrl: subject.imageUrl,
            name: isArabic ? subject.arabicName : subject.englishName,
            color: isSelected ? Theme.of(context).colorScheme.primary : null,
            isSelected: isSelected,
            onPressed: () => onSelected(subject),
          );
        },
      ),
    );
  }
}
