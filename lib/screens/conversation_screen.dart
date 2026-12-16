import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_fields.dart';
import '../widgets/ali_icon.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Conversation : échange à propos d'un don, avec réponses rapides.
class ConversationScreen extends StatefulWidget {
  const ConversationScreen({super.key});

  static const String routeName = '/conversation';

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> {
  static const _reponsesRapides = [
    'Le don est prêt.',
    'Merci pour votre retour !',
  ];

  final _saisie = TextEditingController();
  final _messages = <({String texte, bool envoye})>[
    (texte: 'Bonjour, nous avons réservé vos tomates.', envoye: false),
    (
      texte: 'Bonjour ! Elles vous attendent au point de retrait.',
      envoye: true,
    ),
    (texte: 'Parfait, nous passerons demain à 10 h.', envoye: false),
  ];

  @override
  void dispose() {
    _saisie.dispose();
    super.dispose();
  }

  void _envoyer(String texte) {
    if (texte.trim().isEmpty) return;
    setState(() => _messages.add((texte: texte.trim(), envoye: true)));
  }

  void _envoyerSaisie() {
    _envoyer(_saisie.text);
    _saisie.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _entete(),
          Expanded(
            // Liste inversée : les derniers messages restent visibles.
            child: Align(
              alignment: Alignment.topCenter,
              child: ListView.separated(
                reverse: true,
                shrinkWrap: true,
                padding: const EdgeInsets.all(20),
                itemCount: _messages.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (_, i) =>
                    _bulle(_messages[_messages.length - 1 - i]),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final r in _reponsesRapides) _rapide(r)],
            ),
          ),
          _barreSaisie(),
        ],
      ),
    );
  }

  Widget _entete() => DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 21),
            child: Row(
              spacing: 12,
              children: [
                Semantics(
                  button: true,
                  label: 'Retour',
                  child: InkResponse(
                    radius: 24,
                    onTap: () => goBack(context, '/messages'),
                    child: const SizedBox.square(
                      dimension: 44,
                      child: Center(
                        child: AliIcon(AliIcons.back,
                            size: 22, color: AppColors.primary),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Main Tendue',
                          style: AppText.inter(16, weight: 600, height: 1.35)),
                      Text('À propos de : Tomates fraîches, 40 kg',
                          style: AppText.muted(12, height: 1.35)),
                    ],
                  ),
                ),
                TextLink(
                  'Voir le don',
                  height: 44,
                  onTap: () => Navigator.pushNamed(
                    context,
                    isOngSession ? '/detail-don-ong' : '/suivi-et-remise',
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  Widget _bulle(({String texte, bool envoye}) message) {
    const rond = Radius.circular(18), pointe = Radius.circular(4);
    final envoye = message.envoye;
    return Align(
      alignment: envoye ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: envoye ? 288 : 290),
        padding: envoye
            ? const EdgeInsets.symmetric(horizontal: 14, vertical: 10)
            : const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
        decoration: BoxDecoration(
          color: envoye ? AppColors.primary : AppColors.surface,
          border: envoye ? null : Border.all(color: AppColors.divider),
          borderRadius: BorderRadius.only(
            topLeft: rond,
            topRight: rond,
            bottomLeft: envoye ? rond : pointe,
            bottomRight: envoye ? pointe : rond,
          ),
        ),
        child: Text(
          message.texte,
          style: AppText.inter(14,
              height: 1.45,
              color: envoye ? AppColors.surface : AppColors.textPrimary),
        ),
      ),
    );
  }

  Widget _rapide(String texte) => PillButton(
        texte,
        height: 44,
        fontSize: 13,
        weight: 400,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        background: AppColors.surface,
        foreground: AppColors.textPrimary,
        border: const BorderSide(color: AppColors.divider),
        onTap: () => _envoyer(texte),
      );

  Widget _barreSaisie() => DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.divider)),
        ),
        child: SafeArea(
          top: false,
          minimum: const EdgeInsets.only(bottom: 28),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 13, 20, 0),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  child: AliField.pill(
                    semanticLabel: 'Message',
                    hint: 'Écrire un message…',
                    horizontalPadding: 16,
                    controller: _saisie,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _envoyerSaisie(),
                  ),
                ),
                PillButton(
                  'Envoyer',
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  onTap: _envoyerSaisie,
                ),
              ],
            ),
          ),
        ),
      );
}
