extension MaskEmail on String {
  String maskEmail({required String email}) {
    if (email.isEmpty) return '';
    final emailLength = email.split('@')[0].length;
    email = email.replaceRange(
      1,
      emailLength - 1,
      'x'.padLeft(emailLength - 2, 'x'),
    );
    return email;
  }
}
