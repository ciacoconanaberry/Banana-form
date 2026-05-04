import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auth/auth.dart';
import 'package:form_filling/form_filling.dart';
import 'package:contracts/contracts.dart';

void main() {
  runApp(
    const ProviderScope(
      child: SurveyorApp(),
    ),
  );
}

class SurveyorApp extends StatelessWidget {
  const SurveyorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GForm Surveyor',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFFE135),
      ),
      home: Consumer(
        builder: (context, ref, child) {
          final authState = ref.watch(authControllerProvider);
          return authState.when(
            data: (tokenData) => tokenData == null ? const LoginPage() : const FormPage(),
            loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
            error: (err, stack) => const LoginPage(),
          );
        },
      ),
    );
  }
}

extension BananaColor on ColorScheme {
  static const Color banana = Color(0xFFFFE135);
}
