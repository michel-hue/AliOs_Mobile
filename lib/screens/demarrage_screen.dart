import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';

/// Écran Démarrage : logo, slogan et bouton « Commencer » sur fond vert.
class DemarrageScreen extends StatelessWidget {
  const DemarrageScreen({super.key});

  static const String routeName = '/';

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 20,
                        children: [
                          Image.asset('assets/logo_mark.png', height: 120),
                          Text(
                            'AliOs',
                            style: AppText.fraunces(40,
                                weight: 600, color: AppColors.surface),
                          ),
                          Text.rich(
                            TextSpan(
                              text: 'Rien ne se perd,\n',
                              children: [
                                TextSpan(
                                  text: 'tout peut aider.',
                                  style: AppText.fraunces(28,
                                      italic: true,
                                      height: 1.2,
                                      color: AppColors.lime),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                            style: AppText.fraunces(28,
                                height: 1.2, color: AppColors.surface),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                PillButton(
                  'Commencer',
                  background: AppColors.lime,
                  foreground: AppColors.primary,
                  onTap: () => Navigator.pushNamed(context, '/connexion'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
