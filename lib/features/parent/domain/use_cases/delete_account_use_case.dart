import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:iknow/features/parent/domain/repos/i_parent_repo.dart';

class DeleteAccountUseCase {
  final IParentRepo _parentRepo;
  DeleteAccountUseCase(this._parentRepo);

  Future<void> execute({required String parentId}) async {
    await FirebaseAuth.instance.currentUser?.delete();
    await FirebaseAuth.instance.signOut();
    await GoogleSignIn.instance.signOut();
    await FirebaseAuth.instance.currentUser?.reload();
    await _parentRepo.deleteAccount(parentId: parentId);
  }
}
