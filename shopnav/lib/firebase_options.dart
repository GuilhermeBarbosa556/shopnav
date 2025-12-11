// lib/firebase_options.dart - EXEMPLO COM CHAVES REAIS
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        throw UnsupportedError('Windows não configurado');
      case TargetPlatform.linux:
        throw UnsupportedError('Linux não configurado');
      default:
        throw UnsupportedError('Plataforma não suportada');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAC49FvCGYNs5bGm7HxJCV76RdMl84ir4I', // ← COLE SUA API KEY
    appId: '1:649952119184:android:a464c3574d43abb7d60b15', // ← COLE SEU APP ID
    messagingSenderId: '649952119184', // ← COLE SEU SENDER ID
    projectId: 'shopnav-d3adf', // ← COLE SEU PROJECT ID
    storageBucket: 'shopnav-d3adf.appspot.com', // ← COLE SEU STORAGE BUCKET
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAC49FvCGYNs5bGm7HxJCV76RdMl84ir4I', // mesma API Key
    appId: '1:649952119184:ios:a464c3574d43abb7d60b15', // App ID diferente para iOS
    messagingSenderId: '649952119184',
    projectId: 'shopnav-d3adf',
    storageBucket: 'shopnav-d3adf.appspot.com',
    iosBundleId: 'com.example.shopnav',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAC49FvCGYNs5bGm7HxJCV76RdMl84ir4I',
    appId: '1:649952119184:ios:a464c3574d43abb7d60b15',
    messagingSenderId: '649952119184',
    projectId: 'shopnav-d3adf',
    storageBucket: 'shopnav-d3adf.appspot.com',
    iosBundleId: 'com.example.shopnav',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAC49FvCGYNs5bGm7HxJCV76RdMl84ir4I',
    appId: '1:649952119184:web:a464c3574d43abb7d60b15',
    messagingSenderId: '649952119184',
    projectId: 'shopnav-d3adf',
    authDomain: 'shopnav-d3adf.firebaseapp.com',
    storageBucket: 'shopnav-d3adf.appspot.com',
  );
}