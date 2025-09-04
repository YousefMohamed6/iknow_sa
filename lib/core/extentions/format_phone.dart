extension MaskPhone on String {
  String maskPhone({
    required String phone,
    required String phoneCode,
  }) {
    if (phone.isEmpty || phoneCode.isEmpty) return '';
    phoneCode = phoneCode.replaceAll('+', '');
    final numberLength = phone.length;
    phone = phone.replaceRange(
      0,
      numberLength - 2,
      'x'.padLeft(numberLength - 2, 'x'),
    );
    return '$phoneCode$phone+';
  }
}
