class OTPData {
  final String phoneNumber;
  final String phoneCode;
  final bool isSignUp;

  OTPData({
    required this.phoneNumber,
    required this.phoneCode,
    required this.isSignUp,
  });
  factory OTPData.fromJson(Map<String, dynamic> json) => OTPData(
        phoneNumber: json['phoneNumber'],
        phoneCode: json['phoneCode'],
        isSignUp: bool.parse(json['isSignUp'].toString()),
      );

  Map<String, dynamic> toJson() => {
        'phoneNumber': phoneNumber,
        'phoneCode': phoneCode,
        'isSignUp': isSignUp.toString()
      };
}
