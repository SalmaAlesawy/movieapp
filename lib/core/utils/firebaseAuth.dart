import 'package:firebase_auth/firebase_auth.dart';

class FireBaseAuthUtils {
  static Future<bool> signUp(String emailAddress, String password) async {
    try {
       await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailAddress,
            password: password,
          );
      return Future.value(true);
    } on FirebaseAuthException catch (e) {
      if (e.code == "weak-password") {
        print("the password is too weak");
      } else if (e.code == "email-already-in-use") {
        print("The account already exists for that email.");
      }
      return Future.value(false);

    }
    catch(e){
      return Future.value(false);
    }
  }

  static Future<bool> signIn(String emailAddress,String password)async{
    try {
       await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: emailAddress, password: password);
      return Future.value(true);
    }on FirebaseAuthException catch(e){
      print("Error code: ${e.code}");
      if(e.code=="invalid-credential"){
        print("No user found for that email");
      }else if(e.code=="wrong-password"){
        print("Wrong password provided for that user");
      }
      return Future.value(false);
    }
    catch(e){
      return Future.value(false);
    }
  }
}
