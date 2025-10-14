// Copyright 2023 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:splash_master/splash_master.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:window_size/window_size.dart';

import 'assets.dart';
import 'title_screen/title_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SplashMaster.initialize();
  if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
    setWindowMinSize(const Size(800, 500));
  }
  
  Animate.restartOnHotReload = true;
  runApp(
    // El splash screen necesita un MaterialApp como base para la navegación.
    MaterialApp(
      home: SplashMaster.lottie(
        // a) La ruta a tu archivo de animación.
        source: AssetSource('assets/animations/Game_Controller.json'), // <--- CAMBIA ESTO

        // b) ¡LA PARTE CLAVE! Tu app original completa va aquí.
        //    Cuando la animación termine, se construirá tu FutureProvider
        //    y tu app comenzará a cargar sus datos como antes.
        nextScreen: FutureProvider<FragmentPrograms?>(
          create: (context) => loadFragmentPrograms(),
          initialData: null,
          child: const NextGenApp(),
        ),

        // c) (RECOMENDADO) Controlar el tamaño de la animación para que no se estire.
        lottieConfig: LottieConfig(
          width: 300,
          height: 300,
          fit: BoxFit.contain,
        ),
      ),
    ),
  );
}

class NextGenApp extends StatelessWidget {
  const NextGenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(brightness: Brightness.dark),
      home: const TitleScreen(),
    );
  }
}
