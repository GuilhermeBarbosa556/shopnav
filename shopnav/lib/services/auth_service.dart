import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dart:io' show Platform;

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // 1. INICIALIZAR FIREBASE COM DEPURAÇÃO DETALHADA
  static Future<void> initialize() async {
    try {
      print("🔄 INICIANDO FIREBASE...");
      print("📱 Plataforma: ${Platform.operatingSystem}");
      print("📱 Versão: ${Platform.operatingSystemVersion}");
      
      await Firebase.initializeApp();
      print("✅ Firebase inicializado com sucesso!");
      
      // Verificar estado atual
      final currentUser = _auth.currentUser;
      if (currentUser != null) {
        print("👤 Usuário já logado: ${currentUser.email}");
        print("📧 Email verificado: ${currentUser.emailVerified}");
        print("🔑 UID: ${currentUser.uid}");
      } else {
        print("👤 Nenhum usuário logado");
      }
      
    } catch (e) {
      print("❌ ERRO CRÍTICO ao inicializar Firebase:");
      print("   Tipo: ${e.runtimeType}");
      print("   Mensagem: ${e.toString()}");
      print("   Stack trace: ${e.toString()}");
      rethrow;
    }
  }

  // 2. CADASTRAR USUÁRIO COM LOGS DETALHADOS
  static Future<User?> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      print("📝 FIREBASE AUTH: Tentando cadastrar usuário...");
      print("   Email: $email");
      print("   Senha length: ${password.length}");
      print("   Nome: $name");
      print("   Tempo: ${DateTime.now()}");
      
      // Validar email
      if (!email.contains('@')) {
        print("❌ Email inválido (sem @)");
        throw FirebaseAuthException(
          code: 'invalid-email',
          message: 'Email inválido',
        );
      }
      
      // Validar senha
      if (password.length < 6) {
        print("❌ Senha muito curta: ${password.length} caracteres");
        throw FirebaseAuthException(
          code: 'weak-password',
          message: 'Senha muito curta',
        );
      }
      
      print("🔐 Criando usuário no Firebase...");
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      
      print("✅ FIREBASE AUTH: Usuário criado!");
      print("   User ID: ${userCredential.user?.uid}");
      print("   Email: ${userCredential.user?.email}");
      print("   Verificado: ${userCredential.user?.emailVerified}");
      
      // Atualizar nome
      if (userCredential.user != null) {
        print("📝 Atualizando display name...");
        await userCredential.user!.updateDisplayName(name);
        await userCredential.user!.reload();
        print("✅ Nome atualizado: $name");
        
        // Enviar email de verificação
        print("📧 Enviando email de verificação...");
        await userCredential.user!.sendEmailVerification();
        print("✅ Email de verificação enviado para: $email");
      }
      
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      print("❌ FIREBASE AUTH EXCEPTION no cadastro:");
      print("   Código: ${e.code}");
      print("   Mensagem: ${e.message}");
      print("   Detalhes: $e");
      rethrow;
    } catch (e) {
      print("❌ ERRO GERAL no cadastro:");
      print("   Tipo: ${e.runtimeType}");
      print("   Mensagem: $e");
      print("   Stack trace: ${e.toString()}");
      rethrow;
    }
  }

  // 3. FAZER LOGIN COM LOGS DETALHADOS - CORRIGIDO
  static Future<User?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      print("🔑 FIREBASE AUTH: Tentando login...");
      print("   Email: $email");
      print("   Senha length: ${password.length}");
      print("   Tempo: ${DateTime.now()}");
      
      // Método direto para evitar o erro de type cast
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      
      if (userCredential.user == null) {
        print("❌ FIREBASE AUTH: Usuário nulo retornado");
        throw FirebaseAuthException(
          code: 'user-not-found',
          message: 'Usuário não encontrado',
        );
      }
      
      print("✅ FIREBASE AUTH: Login bem-sucedido!");
      print("   User ID: ${userCredential.user?.uid}");
      print("   Email: ${userCredential.user?.email}");
      print("   Verificado: ${userCredential.user?.emailVerified}");
      print("   Nome: ${userCredential.user?.displayName}");
      
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      print("❌ FIREBASE AUTH EXCEPTION no login:");
      print("   Código: ${e.code}");
      print("   Mensagem: ${e.message}");
      print("   Detalhes: $e");
      rethrow;
    } catch (e) {
      print("❌ ERRO GERAL no login:");
      print("   Tipo: ${e.runtimeType}");
      print("   Mensagem: $e");
      // Não imprimir stack trace completo para evitar logs muito longos
      rethrow;
    }
  }

  // 4. RECUPERAR SENHA
  static Future<void> resetPassword(String email) async {
    try {
      print("📧 FIREBASE AUTH: Enviando email de recuperação...");
      print("   Para: $email");
      
      await _auth.sendPasswordResetEmail(email: email.trim());
      
      print("✅ Email de recuperação enviado!");
    } on FirebaseAuthException catch (e) {
      print("❌ FIREBASE AUTH EXCEPTION na recuperação:");
      print("   Código: ${e.code}");
      print("   Mensagem: ${e.message}");
      rethrow;
    } catch (e) {
      print("❌ ERRO GERAL na recuperação: $e");
      rethrow;
    }
  }

  // 5. SAIR
  static Future<void> signOut() async {
    try {
      print("🚪 FIREBASE AUTH: Fazendo logout...");
      final currentEmail = _auth.currentUser?.email;
      await _auth.signOut();
      print("✅ Logout realizado: $currentEmail");
    } catch (e) {
      print("❌ ERRO ao fazer logout: $e");
      rethrow;
    }
  }

  // 6. VERIFICAR EMAIL
  static Future<bool> checkEmailVerified() async {
    try {
      await _auth.currentUser?.reload();
      return _auth.currentUser?.emailVerified ?? false;
    } catch (e) {
      print("❌ ERRO ao verificar email: $e");
      return false;
    }
  }

  // 7. REENVIAR EMAIL DE VERIFICAÇÃO
  static Future<void> sendEmailVerification() async {
    try {
      if (_auth.currentUser != null && !_auth.currentUser!.emailVerified) {
        print("📧 Reenviando email de verificação...");
        await _auth.currentUser!.sendEmailVerification();
        print("✅ Email de verificação reenviado!");
      }
    } catch (e) {
      print("❌ ERRO ao reenviar email: $e");
      rethrow;
    }
  }

  // 8. GETTERS
  static User? get currentUser => _auth.currentUser;
  static bool get isLoggedIn => _auth.currentUser != null;
  static Stream<User?> get authStateChanges => _auth.authStateChanges();
}