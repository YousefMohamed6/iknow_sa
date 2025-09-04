import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Iknow'**
  String get appName;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @onBoarding1.
  ///
  /// In en, this message translates to:
  /// **'Make learning more fun!'**
  String get onBoarding1;

  /// No description provided for @onBoarding2.
  ///
  /// In en, this message translates to:
  /// **'Test, learn, and progress!'**
  String get onBoarding2;

  /// No description provided for @onBoarding3.
  ///
  /// In en, this message translates to:
  /// **'One account for the whole family'**
  String get onBoarding3;

  /// No description provided for @onBoarding1_subTitle.
  ///
  /// In en, this message translates to:
  /// **'\'I Know\' helps students test their knowledge and accurately assess their level, making learning more interactive and exciting. 🚀'**
  String get onBoarding1_subTitle;

  /// No description provided for @onBoarding2_subTitle.
  ///
  /// In en, this message translates to:
  /// **'The app allows you to take smart exams that evaluate the student’s level based on their answers and help them improve continuously. 🎯'**
  String get onBoarding2_subTitle;

  /// No description provided for @onBoarding3_subTitle.
  ///
  /// In en, this message translates to:
  /// **'The app enables parents to create one account and add profiles for their children, with the ability to track their results and academic progress. ✅'**
  String get onBoarding3_subTitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @signUpToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign Up to Continue'**
  String get signUpToContinue;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @enterFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter Full Name'**
  String get enterFullName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterEmail;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone;

  /// No description provided for @enterPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterPhone;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccount;

  /// No description provided for @loginNow.
  ///
  /// In en, this message translates to:
  /// **'Login Now'**
  String get loginNow;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @main.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get main;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @tryAgainError.
  ///
  /// In en, this message translates to:
  /// **'Something Went Wrong While Saving'**
  String get tryAgainError;

  /// No description provided for @passwordChangedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed Successfully'**
  String get passwordChangedSuccessfully;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'welcome Back'**
  String get welcomeBack;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign In to Continue'**
  String get signInToContinue;

  /// No description provided for @loginWithParent.
  ///
  /// In en, this message translates to:
  /// **'Login As Parent'**
  String get loginWithParent;

  /// No description provided for @loginWithSon.
  ///
  /// In en, this message translates to:
  /// **'Login As Son'**
  String get loginWithSon;

  /// No description provided for @userName.
  ///
  /// In en, this message translates to:
  /// **'User Name'**
  String get userName;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Password'**
  String get enterPassword;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'Other Login Options'**
  String get or;

  /// No description provided for @loginWithPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'login With Phone Number'**
  String get loginWithPhoneNumber;

  /// No description provided for @signUpWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'SignUp With Google'**
  String get signUpWithGoogle;

  /// No description provided for @signUpWithApple.
  ///
  /// In en, this message translates to:
  /// **'SignUp With Apple'**
  String get signUpWithApple;

  /// No description provided for @signUpWithFacebook.
  ///
  /// In en, this message translates to:
  /// **'SignUp With Facebook'**
  String get signUpWithFacebook;

  /// No description provided for @loginWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue With Google'**
  String get loginWithGoogle;

  /// No description provided for @loginWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue With Apple'**
  String get loginWithApple;

  /// No description provided for @loginWithFacebook.
  ///
  /// In en, this message translates to:
  /// **'Continue With Facebook'**
  String get loginWithFacebook;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'don\'t Have Account?'**
  String get dontHaveAccount;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'User Not Found'**
  String get userNotFound;

  /// No description provided for @invalidEmailorPassword.
  ///
  /// In en, this message translates to:
  /// **'Invalid Email Or Password'**
  String get invalidEmailorPassword;

  /// No description provided for @invalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid Verification Code'**
  String get invalidVerificationCode;

  /// No description provided for @weakPassword.
  ///
  /// In en, this message translates to:
  /// **'Weak Password'**
  String get weakPassword;

  /// No description provided for @emailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'Email Already In Use'**
  String get emailAlreadyInUse;

  /// No description provided for @phoneAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'Phone Already In Use'**
  String get phoneAlreadyInUse;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid Email'**
  String get invalidEmail;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something Went Wrong'**
  String get somethingWentWrong;

  /// No description provided for @networkRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Network Request Failed'**
  String get networkRequestFailed;

  /// No description provided for @continue_button.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_button;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @forgetPasswordInstructions.
  ///
  /// In en, this message translates to:
  /// **'We are sorry to see you go, but we understand that things happen. Don\'t worry, we are here to help you recover your account. Follow the steps below to reset your password:'**
  String get forgetPasswordInstructions;

  /// No description provided for @confirm_otp.
  ///
  /// In en, this message translates to:
  /// **'Confirm OTP'**
  String get confirm_otp;

  /// No description provided for @confirm_otp_email.
  ///
  /// In en, this message translates to:
  /// **'We have sent a 6 digit code to your email'**
  String get confirm_otp_email;

  /// No description provided for @confirm_otp_phone.
  ///
  /// In en, this message translates to:
  /// **'We have sent a 6 digit code to your phone'**
  String get confirm_otp_phone;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Your Password?'**
  String get changePassword;

  /// No description provided for @chanegPasswordMessage.
  ///
  /// In en, this message translates to:
  /// **'You can change your password or skip this step'**
  String get chanegPasswordMessage;

  /// No description provided for @confimPassword.
  ///
  /// In en, this message translates to:
  /// **'Confim Password'**
  String get confimPassword;

  /// No description provided for @enterConfimPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Confim Password'**
  String get enterConfimPassword;

  /// No description provided for @skipChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Skip Change Password'**
  String get skipChangePassword;

  /// No description provided for @userNameError.
  ///
  /// In en, this message translates to:
  /// **'Enter User Name'**
  String get userNameError;

  /// No description provided for @fullNameError.
  ///
  /// In en, this message translates to:
  /// **'Enter Full Name'**
  String get fullNameError;

  /// No description provided for @phoneError.
  ///
  /// In en, this message translates to:
  /// **'Invalid Phone Number'**
  String get phoneError;

  /// No description provided for @emailError.
  ///
  /// In en, this message translates to:
  /// **'Invalid Email'**
  String get emailError;

  /// No description provided for @passwordError.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordError;

  /// No description provided for @enterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get enterOtp;

  /// No description provided for @matchPassword.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get matchPassword;

  /// No description provided for @verifyAccount.
  ///
  /// In en, this message translates to:
  /// **'You need to verify your account to login'**
  String get verifyAccount;

  /// No description provided for @successfullyRegistered.
  ///
  /// In en, this message translates to:
  /// **'Account Successfully Registered'**
  String get successfullyRegistered;

  /// No description provided for @loginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Login Success'**
  String get loginSuccess;

  /// No description provided for @loginSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Thanks for joining us! We have successfully created your account and enabled a free trial period. Enjoy all the features for the specified period.'**
  String get loginSuccessMessage;

  /// No description provided for @descoverFeatures.
  ///
  /// In en, this message translates to:
  /// **'Discover Features'**
  String get descoverFeatures;

  /// No description provided for @subscribeExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'Your subscribe period ends in'**
  String get subscribeExpiryDate;

  /// No description provided for @subscribeExpiryDateMessage.
  ///
  /// In en, this message translates to:
  /// **'Enjoy all the features of the app during the remaining period, and do not worry about upgrading to keep accessing the app without interruption.'**
  String get subscribeExpiryDateMessage;

  /// No description provided for @addImageTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Image'**
  String get addImageTitle;

  /// No description provided for @addImageMessage.
  ///
  /// In en, this message translates to:
  /// **'Add Image to your account to make it easier to remember you inside the app. You can choose an image from your phone or take a new one now!'**
  String get addImageMessage;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add Image'**
  String get addImage;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No Users Found'**
  String get noUsersFound;

  /// No description provided for @noUsersFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'You have not entered any son to follow yet, please enter at least one son to continue and follow'**
  String get noUsersFoundMessage;

  /// No description provided for @addStudent.
  ///
  /// In en, this message translates to:
  /// **'Add Student'**
  String get addStudent;

  /// No description provided for @editStudent.
  ///
  /// In en, this message translates to:
  /// **'Edit Student'**
  String get editStudent;

  /// No description provided for @welcomeHome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcomeHome;

  /// No description provided for @imoji.
  ///
  /// In en, this message translates to:
  /// **'👋!'**
  String get imoji;

  /// No description provided for @expiryDateMessage.
  ///
  /// In en, this message translates to:
  /// **'Your trial period ends in'**
  String get expiryDateMessage;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get day;

  /// No description provided for @saveInformationSuccess.
  ///
  /// In en, this message translates to:
  /// **'Information Saved Successfully'**
  String get saveInformationSuccess;

  /// No description provided for @addedStudentsList.
  ///
  /// In en, this message translates to:
  /// **'Added Students List'**
  String get addedStudentsList;

  /// No description provided for @addMore.
  ///
  /// In en, this message translates to:
  /// **'Add More'**
  String get addMore;

  /// No description provided for @viewStudentProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewStudentProfile;

  /// No description provided for @welcomeHomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Let\'s add your students and manage their exams.'**
  String get welcomeHomeMessage;

  /// No description provided for @addNewStudent.
  ///
  /// In en, this message translates to:
  /// **'Add New Student'**
  String get addNewStudent;

  /// No description provided for @selectUniqueName.
  ///
  /// In en, this message translates to:
  /// **'Select a unique name for the student to make it easier to login.'**
  String get selectUniqueName;

  /// No description provided for @grade.
  ///
  /// In en, this message translates to:
  /// **'Grade'**
  String get grade;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @term.
  ///
  /// In en, this message translates to:
  /// **'term'**
  String get term;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get years;

  /// No description provided for @firstTerm.
  ///
  /// In en, this message translates to:
  /// **'First Term'**
  String get firstTerm;

  /// No description provided for @secondTerm.
  ///
  /// In en, this message translates to:
  /// **'Second Term'**
  String get secondTerm;

  /// No description provided for @thirdTerm.
  ///
  /// In en, this message translates to:
  /// **'Third Term'**
  String get thirdTerm;

  /// No description provided for @saveInformation.
  ///
  /// In en, this message translates to:
  /// **'Save Information'**
  String get saveInformation;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// No description provided for @editPersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit Personal Info'**
  String get editPersonalInfo;

  /// No description provided for @changeAccountPassword.
  ///
  /// In en, this message translates to:
  /// **'Change Account Password'**
  String get changeAccountPassword;

  /// No description provided for @addStudentAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Student Account'**
  String get addStudentAccount;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get generalSettings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms And Conditions'**
  String get termsAndConditions;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'SignOut'**
  String get signOut;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @signOutMessage.
  ///
  /// In en, this message translates to:
  /// **'SignOut From App'**
  String get signOutMessage;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get ok;

  /// No description provided for @nextExamDate.
  ///
  /// In en, this message translates to:
  /// **'Next Exam Date'**
  String get nextExamDate;

  /// No description provided for @cancelExam.
  ///
  /// In en, this message translates to:
  /// **'Cancel Exam'**
  String get cancelExam;

  /// No description provided for @onHour.
  ///
  /// In en, this message translates to:
  /// **'On Hour'**
  String get onHour;

  /// No description provided for @delayExam.
  ///
  /// In en, this message translates to:
  /// **'Delay Exam'**
  String get delayExam;

  /// No description provided for @weWillDelay.
  ///
  /// In en, this message translates to:
  /// **'We Will Delay'**
  String get weWillDelay;

  /// No description provided for @automatic.
  ///
  /// In en, this message translates to:
  /// **'Automaticly'**
  String get automatic;

  /// No description provided for @weWillCancelExam.
  ///
  /// In en, this message translates to:
  /// **'We Will Cancel Exam'**
  String get weWillCancelExam;

  /// No description provided for @weWillCancelExamMessage.
  ///
  /// In en, this message translates to:
  /// **' We Will Cancel Exam, Student Will Have The Same Classification And Will Lose His Rank, We Will Do The Exam After A Month'**
  String get weWillCancelExamMessage;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @notificationsNotFound.
  ///
  /// In en, this message translates to:
  /// **'No Notifications Found'**
  String get notificationsNotFound;

  /// No description provided for @notificationsNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'No Notifications Found, We will notify you directly when they arrive to you.'**
  String get notificationsNotFoundMessage;

  /// No description provided for @subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptions;

  /// No description provided for @subscribeInApp.
  ///
  /// In en, this message translates to:
  /// **'Subscribe In App'**
  String get subscribeInApp;

  /// No description provided for @subscribeInAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Paid Plans (Every 3 Months) For 3 Academic Sessions'**
  String get subscribeInAppMessage;

  /// No description provided for @until.
  ///
  /// In en, this message translates to:
  /// **'Until'**
  String get until;

  /// No description provided for @students.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get students;

  /// No description provided for @featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured;

  /// No description provided for @startNow.
  ///
  /// In en, this message translates to:
  /// **'Start Now'**
  String get startNow;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get months;

  /// No description provided for @subscribeHint.
  ///
  /// In en, this message translates to:
  /// **'All Plans Include Access To All Subjects, Audio Lectures, And Specialized Exams.'**
  String get subscribeHint;

  /// No description provided for @continuePayment.
  ///
  /// In en, this message translates to:
  /// **'Continue Pay'**
  String get continuePayment;

  /// No description provided for @studentProfile.
  ///
  /// In en, this message translates to:
  /// **'Student Profile'**
  String get studentProfile;

  /// No description provided for @studentOrder.
  ///
  /// In en, this message translates to:
  /// **'Student Order'**
  String get studentOrder;

  /// No description provided for @resultOfLastExam.
  ///
  /// In en, this message translates to:
  /// **'Result Of Last Exam'**
  String get resultOfLastExam;

  /// No description provided for @currentClassification.
  ///
  /// In en, this message translates to:
  /// **'Classification'**
  String get currentClassification;

  /// No description provided for @dateOfLastExam.
  ///
  /// In en, this message translates to:
  /// **'Date Of Last Exam'**
  String get dateOfLastExam;

  /// No description provided for @menuChoices.
  ///
  /// In en, this message translates to:
  /// **'Menu Choices'**
  String get menuChoices;

  /// No description provided for @viewPreviousExams.
  ///
  /// In en, this message translates to:
  /// **'View Previous Exams'**
  String get viewPreviousExams;

  /// No description provided for @deleteChildAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Child Account'**
  String get deleteChildAccount;

  /// No description provided for @areYouReady.
  ///
  /// In en, this message translates to:
  /// **'Are You Ready'**
  String get areYouReady;

  /// No description provided for @areYouReadyMessage.
  ///
  /// In en, this message translates to:
  /// **' You Can Start To Play Interactive Tests Or Start A Fun Conversation To Help You Improve Your Skills. 🎉'**
  String get areYouReadyMessage;

  /// No description provided for @test.
  ///
  /// In en, this message translates to:
  /// **'Tests'**
  String get test;

  /// No description provided for @lessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get lessons;

  /// No description provided for @chooesMaterial.
  ///
  /// In en, this message translates to:
  /// **'Choose Material'**
  String get chooesMaterial;

  /// No description provided for @chooesMaterialMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose the material you want to explore or study'**
  String get chooesMaterialMessage;

  /// No description provided for @sciences.
  ///
  /// In en, this message translates to:
  /// **'Sciences'**
  String get sciences;

  /// No description provided for @math.
  ///
  /// In en, this message translates to:
  /// **'Math'**
  String get math;

  /// No description provided for @geography.
  ///
  /// In en, this message translates to:
  /// **'Geography'**
  String get geography;

  /// No description provided for @computerScience.
  ///
  /// In en, this message translates to:
  /// **'Computer Science'**
  String get computerScience;

  /// No description provided for @startTest.
  ///
  /// In en, this message translates to:
  /// **'Start Test'**
  String get startTest;

  /// No description provided for @startlesson.
  ///
  /// In en, this message translates to:
  /// **'Start Lesson'**
  String get startlesson;

  /// No description provided for @studentOnboardingTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to your first test'**
  String get studentOnboardingTestTitle;

  /// No description provided for @studentOnboardingTestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get ready for your first adventure in the world of tests! 🚀 Answer the questions and discover your level. Don\'t worry, it\'s fun and easy! 🎉'**
  String get studentOnboardingTestSubtitle;

  /// No description provided for @studentOnboardingLessonTitle.
  ///
  /// In en, this message translates to:
  /// **'Start Lesson'**
  String get studentOnboardingLessonTitle;

  /// No description provided for @studentOnboardingLessonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Begin to learn concepts in simple and clear steps. Press to start a smooth educational journey.'**
  String get studentOnboardingLessonSubtitle;

  /// No description provided for @studentAppBarMessage.
  ///
  /// In en, this message translates to:
  /// **'Be ready for your upcoming exam.'**
  String get studentAppBarMessage;

  /// No description provided for @contentTable.
  ///
  /// In en, this message translates to:
  /// **'Content Table'**
  String get contentTable;

  /// No description provided for @mainPage.
  ///
  /// In en, this message translates to:
  /// **'Main Page'**
  String get mainPage;

  /// No description provided for @selectOneAnswer.
  ///
  /// In en, this message translates to:
  /// **'Select One Answer'**
  String get selectOneAnswer;

  /// No description provided for @availableChoices.
  ///
  /// In en, this message translates to:
  /// **'Available Choices'**
  String get availableChoices;

  /// No description provided for @answerRightOrWrong.
  ///
  /// In en, this message translates to:
  /// **'Answer Right Or Wrong'**
  String get answerRightOrWrong;

  /// No description provided for @completeTheBlankWithTheRightWord.
  ///
  /// In en, this message translates to:
  /// **'Complete The Blank With The Right Word'**
  String get completeTheBlankWithTheRightWord;

  /// No description provided for @selectTheRightImage.
  ///
  /// In en, this message translates to:
  /// **'Select The Right Image'**
  String get selectTheRightImage;

  /// No description provided for @submitAnswer.
  ///
  /// In en, this message translates to:
  /// **'Submit Answer'**
  String get submitAnswer;

  /// No description provided for @testCompleted.
  ///
  /// In en, this message translates to:
  /// **'Test is completed'**
  String get testCompleted;

  /// No description provided for @testCompletedSubTitle.
  ///
  /// In en, this message translates to:
  /// **' You have completed the test successfully! 🚀 You can now view the results and wait for the next test! 🎉'**
  String get testCompletedSubTitle;

  /// No description provided for @viewResult.
  ///
  /// In en, this message translates to:
  /// **' View Result'**
  String get viewResult;

  /// No description provided for @testResult.
  ///
  /// In en, this message translates to:
  /// **'Test Result'**
  String get testResult;

  /// No description provided for @questionsCount.
  ///
  /// In en, this message translates to:
  /// **'Questions Count'**
  String get questionsCount;

  /// No description provided for @correctQuestionsCount.
  ///
  /// In en, this message translates to:
  /// **'Correct Questions Count'**
  String get correctQuestionsCount;

  /// No description provided for @wrongQuestionsCount.
  ///
  /// In en, this message translates to:
  /// **'Wrong Questions Count'**
  String get wrongQuestionsCount;

  /// No description provided for @skippedQuestionsCount.
  ///
  /// In en, this message translates to:
  /// **'Skipped Questions Count'**
  String get skippedQuestionsCount;

  /// No description provided for @explanationOfLessons.
  ///
  /// In en, this message translates to:
  /// **'Explanation Of Lessons'**
  String get explanationOfLessons;

  /// No description provided for @viewCorrection.
  ///
  /// In en, this message translates to:
  /// **'View Correction'**
  String get viewCorrection;

  /// No description provided for @chapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// No description provided for @pages.
  ///
  /// In en, this message translates to:
  /// **'Pages'**
  String get pages;

  /// No description provided for @yourAnswerWrong.
  ///
  /// In en, this message translates to:
  /// **'Your Answer is Wrong'**
  String get yourAnswerWrong;

  /// No description provided for @yourAnswerCorrect.
  ///
  /// In en, this message translates to:
  /// **'Your Answer is Correct'**
  String get yourAnswerCorrect;

  /// No description provided for @youSkipedThisQuestion.
  ///
  /// In en, this message translates to:
  /// **' You Skipped This Question, You Can Return To It Later From The List Of Questions.'**
  String get youSkipedThisQuestion;

  /// No description provided for @nextQuestion.
  ///
  /// In en, this message translates to:
  /// **'Next Question'**
  String get nextQuestion;

  /// No description provided for @previousQuestion.
  ///
  /// In en, this message translates to:
  /// **'Previous Question'**
  String get previousQuestion;

  /// No description provided for @previousTests.
  ///
  /// In en, this message translates to:
  /// **'Previous Tests'**
  String get previousTests;

  /// No description provided for @book.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get book;

  /// No description provided for @allMessages.
  ///
  /// In en, this message translates to:
  /// **'All Messages'**
  String get allMessages;

  /// No description provided for @writeYourMessage.
  ///
  /// In en, this message translates to:
  /// **'Write Your Message Here'**
  String get writeYourMessage;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @ageRequired.
  ///
  /// In en, this message translates to:
  /// **'Age Required'**
  String get ageRequired;

  /// No description provided for @gradeRequired.
  ///
  /// In en, this message translates to:
  /// **'Grade Required'**
  String get gradeRequired;

  /// No description provided for @termRequired.
  ///
  /// In en, this message translates to:
  /// **'Term Required'**
  String get termRequired;

  /// No description provided for @imageRequired.
  ///
  /// In en, this message translates to:
  /// **'Image Required'**
  String get imageRequired;

  /// No description provided for @reload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get reload;

  /// No description provided for @addStudentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Add Student Success'**
  String get addStudentSuccess;

  /// No description provided for @updateStudentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Update Student Success'**
  String get updateStudentSuccess;

  /// No description provided for @selectImageFailed.
  ///
  /// In en, this message translates to:
  /// **'Select Image Failed'**
  String get selectImageFailed;

  /// No description provided for @deleteStudentMessage.
  ///
  /// In en, this message translates to:
  /// **'Are You Sure You Want To Delete The Student?'**
  String get deleteStudentMessage;

  /// No description provided for @deleteStudentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Delete Student Success'**
  String get deleteStudentSuccess;

  /// No description provided for @noInternet.
  ///
  /// In en, this message translates to:
  /// **'No Internet'**
  String get noInternet;

  /// No description provided for @noInternetMessage.
  ///
  /// In en, this message translates to:
  /// **'Please Check Your Internet Connection'**
  String get noInternetMessage;

  /// No description provided for @selectUniqueNameError.
  ///
  /// In en, this message translates to:
  /// **'User Name Already Exists'**
  String get selectUniqueNameError;

  /// No description provided for @noTestDate.
  ///
  /// In en, this message translates to:
  /// **'No Test Date'**
  String get noTestDate;

  /// No description provided for @selectDateError.
  ///
  /// In en, this message translates to:
  /// **'Please Select Test Date'**
  String get selectDateError;

  /// No description provided for @selectPastDate.
  ///
  /// In en, this message translates to:
  /// **'Can\'t Select Past Date'**
  String get selectPastDate;

  /// No description provided for @updateParentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Update Parent Success'**
  String get updateParentSuccess;

  /// No description provided for @studentLoginError.
  ///
  /// In en, this message translates to:
  /// **'Student Login Error'**
  String get studentLoginError;

  /// No description provided for @notificationWillBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Notifications Will Be Deleted After 90 Days From Sending Date.'**
  String get notificationWillBeDeleted;

  /// No description provided for @selectMaterial.
  ///
  /// In en, this message translates to:
  /// **'Please Select Material'**
  String get selectMaterial;

  /// No description provided for @q1.
  ///
  /// In en, this message translates to:
  /// **'Question One'**
  String get q1;

  /// No description provided for @q2.
  ///
  /// In en, this message translates to:
  /// **'Question Two'**
  String get q2;

  /// No description provided for @q3.
  ///
  /// In en, this message translates to:
  /// **'Question Three'**
  String get q3;

  /// No description provided for @q4.
  ///
  /// In en, this message translates to:
  /// **' Question Four'**
  String get q4;

  /// No description provided for @q5.
  ///
  /// In en, this message translates to:
  /// **'Question Five'**
  String get q5;

  /// No description provided for @q6.
  ///
  /// In en, this message translates to:
  /// **'Question Six'**
  String get q6;

  /// No description provided for @q7.
  ///
  /// In en, this message translates to:
  /// **'Question Seven'**
  String get q7;

  /// No description provided for @q8.
  ///
  /// In en, this message translates to:
  /// **'Question Eight'**
  String get q8;

  /// No description provided for @q9.
  ///
  /// In en, this message translates to:
  /// **'Question Nine'**
  String get q9;

  /// No description provided for @q10.
  ///
  /// In en, this message translates to:
  /// **'Question Ten'**
  String get q10;

  /// No description provided for @q11.
  ///
  /// In en, this message translates to:
  /// **'Question Eleven'**
  String get q11;

  /// No description provided for @q12.
  ///
  /// In en, this message translates to:
  /// **'Question Twelve'**
  String get q12;

  /// No description provided for @q13.
  ///
  /// In en, this message translates to:
  /// **'Question Thirteen'**
  String get q13;

  /// No description provided for @q14.
  ///
  /// In en, this message translates to:
  /// **'Question Fourteen'**
  String get q14;

  /// No description provided for @q15.
  ///
  /// In en, this message translates to:
  /// **'Question Fifteen'**
  String get q15;

  /// No description provided for @q16.
  ///
  /// In en, this message translates to:
  /// **'Question Sixteen'**
  String get q16;

  /// No description provided for @q17.
  ///
  /// In en, this message translates to:
  /// **'Question Seventeen'**
  String get q17;

  /// No description provided for @q18.
  ///
  /// In en, this message translates to:
  /// **'Question Eighteen'**
  String get q18;

  /// No description provided for @q19.
  ///
  /// In en, this message translates to:
  /// **'Question Nineteen'**
  String get q19;

  /// No description provided for @q20.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty'**
  String get q20;

  /// No description provided for @q21.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty One'**
  String get q21;

  /// No description provided for @q22.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty Two'**
  String get q22;

  /// No description provided for @q23.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty Three'**
  String get q23;

  /// No description provided for @q24.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty Four'**
  String get q24;

  /// No description provided for @q25.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty Five'**
  String get q25;

  /// No description provided for @q26.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty Six'**
  String get q26;

  /// No description provided for @q27.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty Seven'**
  String get q27;

  /// No description provided for @q28.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty Eight'**
  String get q28;

  /// No description provided for @q29.
  ///
  /// In en, this message translates to:
  /// **'Question Twenty Nine'**
  String get q29;

  /// No description provided for @q30.
  ///
  /// In en, this message translates to:
  /// **'Question Thirty'**
  String get q30;

  /// No description provided for @t1.
  ///
  /// In en, this message translates to:
  /// **'Test One'**
  String get t1;

  /// No description provided for @t2.
  ///
  /// In en, this message translates to:
  /// **'Test Two'**
  String get t2;

  /// No description provided for @t3.
  ///
  /// In en, this message translates to:
  /// **'Test Three'**
  String get t3;

  /// No description provided for @t4.
  ///
  /// In en, this message translates to:
  /// **'Test Four'**
  String get t4;

  /// No description provided for @t5.
  ///
  /// In en, this message translates to:
  /// **'Test Five'**
  String get t5;

  /// No description provided for @t6.
  ///
  /// In en, this message translates to:
  /// **'Test Six'**
  String get t6;

  /// No description provided for @t7.
  ///
  /// In en, this message translates to:
  /// **'Test Seven'**
  String get t7;

  /// No description provided for @t8.
  ///
  /// In en, this message translates to:
  /// **'Test Eight'**
  String get t8;

  /// No description provided for @t9.
  ///
  /// In en, this message translates to:
  /// **'Test Nine'**
  String get t9;

  /// No description provided for @t10.
  ///
  /// In en, this message translates to:
  /// **'Test Ten'**
  String get t10;

  /// No description provided for @t11.
  ///
  /// In en, this message translates to:
  /// **'Test Eleven'**
  String get t11;

  /// No description provided for @t12.
  ///
  /// In en, this message translates to:
  /// **'Test Twelve'**
  String get t12;

  /// No description provided for @t13.
  ///
  /// In en, this message translates to:
  /// **'Test Thirteen'**
  String get t13;

  /// No description provided for @t14.
  ///
  /// In en, this message translates to:
  /// **'Test Fourteen'**
  String get t14;

  /// No description provided for @t15.
  ///
  /// In en, this message translates to:
  /// **'Test Fifteen'**
  String get t15;

  /// No description provided for @t16.
  ///
  /// In en, this message translates to:
  /// **'Test Sixteen'**
  String get t16;

  /// No description provided for @t17.
  ///
  /// In en, this message translates to:
  /// **'Test Seventeen'**
  String get t17;

  /// No description provided for @t18.
  ///
  /// In en, this message translates to:
  /// **'Test Eighteen'**
  String get t18;

  /// No description provided for @t19.
  ///
  /// In en, this message translates to:
  /// **'Test Nineteen'**
  String get t19;

  /// No description provided for @t20.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty'**
  String get t20;

  /// No description provided for @t21.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty One'**
  String get t21;

  /// No description provided for @t22.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty Two'**
  String get t22;

  /// No description provided for @t23.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty Three'**
  String get t23;

  /// No description provided for @t24.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty Four'**
  String get t24;

  /// No description provided for @t25.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty Five'**
  String get t25;

  /// No description provided for @t26.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty Six'**
  String get t26;

  /// No description provided for @t27.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty Seven'**
  String get t27;

  /// No description provided for @t28.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty Eight'**
  String get t28;

  /// No description provided for @t29.
  ///
  /// In en, this message translates to:
  /// **'Test Twenty Nine'**
  String get t29;

  /// No description provided for @t30.
  ///
  /// In en, this message translates to:
  /// **'Test Thirty'**
  String get t30;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'year'**
  String get year;

  /// No description provided for @persitent.
  ///
  /// In en, this message translates to:
  /// **'Persitent'**
  String get persitent;

  /// No description provided for @trialExpired.
  ///
  /// In en, this message translates to:
  /// **'Trial Expired'**
  String get trialExpired;

  /// No description provided for @trialExpiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Upgrade now to continue using all the features and full access to all the properties.'**
  String get trialExpiredMessage;

  /// No description provided for @trialAccount.
  ///
  /// In en, this message translates to:
  /// **'Trial'**
  String get trialAccount;

  /// No description provided for @subscribedAccount.
  ///
  /// In en, this message translates to:
  /// **'Verifyed'**
  String get subscribedAccount;

  /// No description provided for @enterPageNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Page Number'**
  String get enterPageNumber;

  /// No description provided for @invalidPageNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid Page Number'**
  String get invalidPageNumber;

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page Not Found'**
  String get pageNotFound;

  /// No description provided for @gift.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get gift;

  /// No description provided for @emailSent.
  ///
  /// In en, this message translates to:
  /// **'Rest Password Link is sent to your email'**
  String get emailSent;

  /// No description provided for @yourOrder.
  ///
  /// In en, this message translates to:
  /// **'Your Order'**
  String get yourOrder;

  /// No description provided for @yourPoints.
  ///
  /// In en, this message translates to:
  /// **'Your Points'**
  String get yourPoints;

  /// No description provided for @pdfExpired.
  ///
  /// In en, this message translates to:
  /// **'PDF Invalid'**
  String get pdfExpired;

  /// No description provided for @emptyLessons.
  ///
  /// In en, this message translates to:
  /// **'Not started yet?'**
  String get emptyLessons;

  /// No description provided for @emptyLessonsMessage.
  ///
  /// In en, this message translates to:
  /// **'Start your first lesson now, and we’ll show your conversations here.'**
  String get emptyLessonsMessage;

  /// No description provided for @emptyExams.
  ///
  /// In en, this message translates to:
  /// **'Not started yet?'**
  String get emptyExams;

  /// No description provided for @emptyExamsMessage.
  ///
  /// In en, this message translates to:
  /// **'Start your first exam now, and we’ll show your exams here.'**
  String get emptyExamsMessage;

  /// No description provided for @emptyStudentTests.
  ///
  /// In en, this message translates to:
  /// **'No previous tests'**
  String get emptyStudentTests;

  /// No description provided for @emptyStudentTestsMessage.
  ///
  /// In en, this message translates to:
  /// **'Your child’s test results will appear here after completing their first test.'**
  String get emptyStudentTestsMessage;

  /// No description provided for @emptyMaterial.
  ///
  /// In en, this message translates to:
  /// **'No learning materials available'**
  String get emptyMaterial;

  /// No description provided for @emptyMaterialMessage.
  ///
  /// In en, this message translates to:
  /// **'Learning units will be shown here as soon as they are added.'**
  String get emptyMaterialMessage;

  /// No description provided for @emptyUnits.
  ///
  /// In en, this message translates to:
  /// **'No learning units available'**
  String get emptyUnits;

  /// No description provided for @emptyUnitsMessage.
  ///
  /// In en, this message translates to:
  /// **'Learning units will be shown here as soon as they are added.'**
  String get emptyUnitsMessage;

  /// No description provided for @testDate.
  ///
  /// In en, this message translates to:
  /// **'Test Date:'**
  String get testDate;

  /// No description provided for @pressLong.
  ///
  /// In en, this message translates to:
  /// **'Press Long to go to the child\'s account'**
  String get pressLong;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account?'**
  String get deleteAccountMessage;

  /// No description provided for @paymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment Success'**
  String get paymentSuccess;

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment Failed'**
  String get paymentFailed;

  /// No description provided for @referenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Ref Number'**
  String get referenceNumber;

  /// No description provided for @data.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get data;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @subscripeNow.
  ///
  /// In en, this message translates to:
  /// **'Subscripe Now'**
  String get subscripeNow;

  /// No description provided for @reachMaxLimit.
  ///
  /// In en, this message translates to:
  /// **' Reach Max Limit of Students'**
  String get reachMaxLimit;

  /// No description provided for @selectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Select Answer'**
  String get selectAnswer;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @classification.
  ///
  /// In en, this message translates to:
  /// **'Classification'**
  String get classification;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Subscription'**
  String get restorePurchases;

  /// No description provided for @purchaseNotFound.
  ///
  /// In en, this message translates to:
  /// **'Purchase Not Found'**
  String get purchaseNotFound;

  /// No description provided for @processIsCancelled.
  ///
  /// In en, this message translates to:
  /// **'Process Is Cancelled'**
  String get processIsCancelled;

  /// No description provided for @supscriptionDetails.
  ///
  /// In en, this message translates to:
  /// **'Subscription Details'**
  String get supscriptionDetails;

  /// No description provided for @unSubscribed.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribed'**
  String get unSubscribed;

  /// No description provided for @noPlans.
  ///
  /// In en, this message translates to:
  /// **'No Plans'**
  String get noPlans;

  /// No description provided for @noPlansMessage.
  ///
  /// In en, this message translates to:
  /// **'Please contact admin to update available plans.'**
  String get noPlansMessage;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @feedbackPrompt.
  ///
  /// In en, this message translates to:
  /// **'Provide Your Feedback'**
  String get feedbackPrompt;

  /// No description provided for @feedbackHint.
  ///
  /// In en, this message translates to:
  /// **'What was the issue with the response?'**
  String get feedbackHint;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @lastLessons.
  ///
  /// In en, this message translates to:
  /// **'Last Lessons'**
  String get lastLessons;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
