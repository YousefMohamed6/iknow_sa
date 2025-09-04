import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as p;

class FirebaseStorageService {
  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;

  Future<String> uploadImageToFirebase({
    required File file,
    required String fileName,
  }) async {
    final ext = p.extension(file.path).toLowerCase();
    final safeExt = ext.isNotEmpty && ext.length <= 5 ? ext : '.jpg';
    final ref = _firebaseStorage.ref().child('profile/$fileName$safeExt');
    final bytes = await file.readAsBytes();
    await ref.putData(bytes);
    return await ref.getDownloadURL();
  }
}
