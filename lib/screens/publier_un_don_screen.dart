import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_fields.dart';
import '../widgets/ali_icon.dart';
import '../widgets/ali_surfaces.dart';

/// Écran Publier un don : formulaire de publication d'une annonce.
class PublierUnDonScreen extends StatefulWidget {
  const PublierUnDonScreen({super.key});

  static const String routeName = '/publier-un-don';

  @override
  State<PublierUnDonScreen> createState() => _PublierUnDonScreenState();
}

class _PublierUnDonScreenState extends State<PublierUnDonScreen> {
  static const _categories = [
    'Fruits',
    'Légumes',
    'Boulangerie',
    'Produits laitiers',
    'Féculents',
  ];

  bool _photoAjoutee = false;
  int _categorie = 1;
  int _quantite = 10;

  void _publier() => Navigator.pushNamedAndRemoveUntil(
        context,
        '/mes-dons',
        (r) => r.settings.name == '/accueil-donateur',
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 16,
                  children: _champs(),
                ),
              ),
            ),
          ),
          DecoratedBox(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.divider)),
            ),
            child: SafeArea(
              top: false,
              minimum: const EdgeInsets.only(bottom: 29),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 13, 20, 0),
                child: PillButton(
                  'Publier le don',
                  height: 54,
                  background: AppColors.lime,
                  foreground: AppColors.primary,
                  onTap: _publier,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _champs() => [
        Row(
          children: [
            Expanded(child: Text('Publier un don', style: AppText.fraunces(28))),
            CircleIconButton(
              AliIcons.close,
              label: 'Fermer',
              onTap: () => goBack(context, '/accueil-donateur'),
            ),
          ],
        ),
        _photos(),
        const AliField(
          label: 'Nom du produit',
          hint: 'Ex. Tomates fraîches',
          height: 50,
          horizontalPadding: 14,
          textInputAction: TextInputAction.next,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            const FieldLabel('Catégorie'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < _categories.length; i++)
                  ChoicePill(
                    _categories[i],
                    weight: 600,
                    horizontalPadding: 16,
                    selected: i == _categorie,
                    selectedBorderColor: AppColors.primary,
                    onTap: () => setState(() => _categorie = i),
                  ),
              ],
            ),
          ],
        ),
        _champQuantite(),
        const AliField(
          label: 'Date limite de consommation',
          hint: 'JJ/MM/AAAA',
          height: 50,
          horizontalPadding: 14,
          keyboardType: TextInputType.datetime,
          textInputAction: TextInputAction.next,
        ),
        const AliField(
          label: 'Lieu de récupération',
          hint: 'Rue des Jardins, Cocody',
          height: 50,
          horizontalPadding: 14,
          textInputAction: TextInputAction.next,
        ),
        const Row(
          spacing: 10,
          children: [
            Expanded(
              child: AliField(
                label: 'De',
                hint: '08:00',
                height: 50,
                horizontalPadding: 14,
                keyboardType: TextInputType.datetime,
                textInputAction: TextInputAction.next,
              ),
            ),
            Expanded(
              child: AliField(
                label: 'À',
                hint: '18:00',
                height: 50,
                horizontalPadding: 14,
                keyboardType: TextInputType.datetime,
                textInputAction: TextInputAction.next,
              ),
            ),
          ],
        ),
        const AliField(
          label: 'Description et conservation',
          hint: 'État, emballage, température…',
          height: 96,
          horizontalPadding: 14,
          fontSize: 13,
          multiline: true,
        ),
      ];

  Widget _photos() => Semantics(
        button: true,
        child: GestureDetector(
          onTap: () => setState(() => _photoAjoutee = !_photoAjoutee),
          child: CustomPaint(
            foregroundPainter: const _PointillesPainter(),
            child: Container(
              height: 104,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.greenPale,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _photoAjoutee ? 'Photo ajoutée' : 'Ajouter des photos',
                style: AppText.inter(14,
                    weight: 600, color: AppColors.primary),
              ),
            ),
          ),
        ),
      );

  Widget _champQuantite() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          const FieldLabel('Quantité (kg)'),
          Row(
            spacing: 8,
            children: [
              _boutonQuantite(
                  '−', 'Diminuer', _quantite > 1 ? _quantite - 1 : 1),
              Expanded(
                child: Container(
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Text('$_quantite',
                      style: AppText.inter(18, weight: 600)),
                ),
              ),
              _boutonQuantite('+', 'Augmenter', _quantite + 1),
            ],
          ),
        ],
      );

  Widget _boutonQuantite(String signe, String label, int valeur) => Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        onTap: () => setState(() => _quantite = valeur),
        child: Material(
          color: AppColors.surface,
          shape: const CircleBorder(
            side: BorderSide(color: AppColors.divider),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => setState(() => _quantite = valeur),
            child: SizedBox.square(
              dimension: 50,
              child: Center(
                child: Text(signe, style: AppText.inter(20, weight: 600)),
              ),
            ),
          ),
        ),
      );
}

/// Contour en pointillés de la zone « Ajouter des photos ».
class _PointillesPainter extends CustomPainter {
  const _PointillesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const trait = 4.0, vide = 2.4;
    final paint = Paint()
      ..color = AppColors.onPrimaryMuted
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final contour = Path()
      ..addRRect(RRect.fromRectAndRadius(
        (Offset.zero & size).deflate(1),
        const Radius.circular(19),
      ));
    for (final m in contour.computeMetrics()) {
      for (var d = 0.0; d < m.length; d += trait + vide) {
        canvas.drawPath(m.extractPath(d, d + trait), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_PointillesPainter old) => false;
}
