abstract class AppKeys {
  static const String isFristTimeParent = 'isFristTime';
  static const String isDarkMode = 'isDarkMode';
  static const String isShowNotification = 'isShowNotification';
  static const String local = 'local';
  static const String kPlanMonths = 'months';
  static const String kUserRole = 'role';
  static const String kStudentId = 'studentId';
  static const String kIsTest = 'isTest';
  static const String kMaxStudentsLength = 'maxStudentsLength';
  static const String kReceipt = 'kIsSendToVerification';
  static const String kParentId = 'parent_id';
  static const String kSubjectId = 'subject_id';
  static const String kIsRequiredUpdate = 'isRequiredUpdate';
  static const String kMinAppVersion = 'minAppVersion';
}

abstract class FirebaseAuthExceptionKeys {
  static const String kNotVerified = "not-verified";
  static const String kUserNotFound = "user-not-found";
  static const String kInvalidEmail = "invalid-email";
  static const String kStudentNotFound = "student-not-found";
  static const String kEmailExists = "email-already-in-use";
  static const String kInvalidCredential = "invalid-credential";
  static const String kInvalidVerificationCode = "invalid-verification-code";
  static const String kEmailAlreadyInUse = "email-already-in-use";
  static const String kPasswordAlreadyInUse = "credential-already-in-use";
}
