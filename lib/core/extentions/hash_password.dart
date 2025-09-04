import 'package:bcrypt/bcrypt.dart';

extension HashPassword on String {
  String hashAsPassword() => BCrypt.hashpw(this, BCrypt.gensalt());
}
