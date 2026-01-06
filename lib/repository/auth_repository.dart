import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<void> login(String email, String password) async {
    try {
      final trimmedEmail = email.trim().toLowerCase();

      if (trimmedEmail.isEmpty || password.isEmpty) {
        throw FirebaseAuthException(
          code: 'invalid-credential',
          message: 'Email and password cannot be empty',
        );
      }

      print('🔐 Attempting login with email: $trimmedEmail');
      print('🔑 Password length: ${password.length}');

      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );

      print('✅ Login successful for: ${userCredential.user?.email}');
    } on FirebaseAuthException catch (e) {
      print('❌ Firebase Auth Error - Code: ${e.code}, Message: ${e.message}');

      String message;
      switch (e.code) {
        case 'user-not-found':
          message = 'No user found with this email. Please sign up first.';
          break;
        case 'wrong-password':
          message = 'Incorrect password. Please try again.';
          break;
        case 'invalid-email':
          message = 'Invalid email format.';
          break;
        case 'user-disabled':
          message = 'This account has been disabled.';
          break;
        case 'too-many-requests':
          message = 'Too many login attempts. Try again later.';
          break;
        case 'invalid-credential':
          message = 'Invalid email or password. Please check and try again.';
          break;
        default:
          message = e.message ?? 'Authentication failed';
      }
      throw FirebaseAuthException(code: e.code, message: message);
    } catch (e) {
      print('❌ Unexpected Error: $e');
      throw FirebaseAuthException(
        code: 'unknown-error',
        message: 'An unexpected error occurred: $e',
      );
    }
  }

  // Add user registration method
  Future<void> register(
    String email,
    String password,
    String confirmPassword,
  ) async {
    try {
      final trimmedEmail = email.trim().toLowerCase();

      if (trimmedEmail.isEmpty || password.isEmpty) {
        throw FirebaseAuthException(
          code: 'invalid-input',
          message: 'Email and password cannot be empty',
        );
      }

      if (password != confirmPassword) {
        throw FirebaseAuthException(
          code: 'password-mismatch',
          message: 'Passwords do not match',
        );
      }

      if (password.length < 6) {
        throw FirebaseAuthException(
          code: 'weak-password',
          message: 'Password must be at least 6 characters',
        );
      }

      print('📝 Attempting to register email: $trimmedEmail');

      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );

      print('✅ Registration successful for: ${userCredential.user?.email}');
    } on FirebaseAuthException catch (e) {
      print('❌ Firebase Auth Error - Code: ${e.code}, Message: ${e.message}');

      String message;
      switch (e.code) {
        case 'weak-password':
          message = 'Password is too weak. Use at least 6 characters.';
          break;
        case 'email-already-in-use':
          message = 'This email is already registered. Please log in.';
          break;
        case 'invalid-email':
          message = 'Invalid email format.';
          break;
        default:
          message = e.message ?? 'Registration failed';
      }
      throw FirebaseAuthException(code: e.code, message: message);
    }
  }

  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
      print('✅ User logged out successfully');
    } catch (e) {
      print('❌ Logout Error: $e');
      throw FirebaseAuthException(
        code: 'logout-error',
        message: 'Failed to logout: $e',
      );
    }
  }

  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }

  Stream<User?> authStateChanges() {
    return _firebaseAuth.authStateChanges();
  }

  // Debug method to check if user exists (optional)
  // Note: fetchSignInMethodsForEmail is deprecated in newer Firebase versions
  // This is a simple alternative that attempts password reset
  Future<bool> userExists(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(
        email: email.trim().toLowerCase(),
      );
      print('✅ Password reset email sent to: $email');
      return true;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('❌ User not found: $email');
        return false;
      }
      print('ℹ️ Error checking user: ${e.message}');
      return false;
    } catch (e) {
      print('Error checking user: $e');
      return false;
    }
  }
}
