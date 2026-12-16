import 'package:flutter/material.dart';

import 'constants/app_theme.dart';
import 'screens/accueil_donateur_screen.dart';
import 'screens/accueil_ong_screen.dart';
import 'screens/compte_en_attente_screen.dart';
import 'screens/conversation_screen.dart';
import 'screens/demarrage_screen.dart';
import 'screens/detail_don_ong_screen.dart';
import 'screens/login_screen.dart';
import 'screens/mes_dons_screen.dart';
import 'screens/messages_screen.dart';
import 'screens/mot_de_passe_oublie_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/profil_screen.dart';
import 'screens/publier_un_don_screen.dart';
import 'screens/recherche_de_dons_screen.dart';
import 'screens/register_screen.dart';
import 'screens/reservations_et_recuperation_screen.dart';
import 'screens/signalement_screen.dart';
import 'screens/suivi_et_remise_screen.dart';

void main() {
  runApp(const AliOsApp());
}

class AliOsApp extends StatelessWidget {
  const AliOsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AliOs',
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      home: const DemarrageScreen(),
      routes: {
        // '/' est géré par la propriété 'home' (DémarrageScreen) — ne pas le redéclarer ici.
        LoginScreen.routeName: (_) => const LoginScreen(),
        RegisterScreen.routeName: (_) => const RegisterScreen(),
        MotDePasseOublieScreen.routeName: (_) => const MotDePasseOublieScreen(),
        CompteEnAttenteScreen.routeName: (_) => const CompteEnAttenteScreen(),
        AccueilDonateurScreen.routeName: (_) => const AccueilDonateurScreen(),
        AccueilONGScreen.routeName: (_) => const AccueilONGScreen(),
        RechercheDeDonsScreen.routeName: (_) => const RechercheDeDonsScreen(),
        DetailDonONGScreen.routeName: (_) => const DetailDonONGScreen(),
        PublierUnDonScreen.routeName: (_) => const PublierUnDonScreen(),
        MesDonsScreen.routeName: (_) => const MesDonsScreen(),
        NotificationsScreen.routeName: (_) => const NotificationsScreen(),
        MessagesScreen.routeName: (_) => const MessagesScreen(),
        ConversationScreen.routeName: (_) => const ConversationScreen(),
        SignalementScreen.routeName: (_) => const SignalementScreen(),
        ReservationsEtRecuperationScreen.routeName:
            (_) => const ReservationsEtRecuperationScreen(),
        SuiviEtRemiseScreen.routeName: (_) => const SuiviEtRemiseScreen(),
        ProfilScreen.routeName: (_) => const ProfilScreen(),
      },
    );
  }
}
