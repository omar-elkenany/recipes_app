import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/local_storage_service.dart';
import 'app_providers.dart';

/// حالة تسجيل الدخول: مسجل ولا لأ، ومين المستخدم.
class AuthState {
  const AuthState({required this.isLoggedIn, this.email});

  final bool isLoggedIn;
  final String? email;
}

/// Notifier = المكان اللي فيه الحالة واللوجيك بتاعها.
/// الويدجت بتقرا state وبتنادي الميثودز، مش العكس.
class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    final LocalStorageService storage = ref.watch(localStorageProvider);
    // بنقرا الحالة المحفوظة أول ما التطبيق يفتح،
    // عشان المستخدم ميسجلش دخول كل مرة.
    return AuthState(isLoggedIn: storage.isLoggedIn, email: storage.userEmail);
  }

  Future<void> signIn({required String email, required String password}) async {
    // بنستنى نص ثانية عشان نحاكي طلب سيرفر حقيقي.
    await Future<void>.delayed(const Duration(milliseconds: 600));
    await ref.read(localStorageProvider).saveSession(email: email);
    state = AuthState(isLoggedIn: true, email: email);
  }

  Future<void> signOut() async {
    await ref.read(localStorageProvider).clearSession();
    state = const AuthState(isLoggedIn: false);
  }
}

final NotifierProvider<AuthController, AuthState> authControllerProvider =
    NotifierProvider<AuthController, AuthState>(AuthController.new);
