import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_fields.dart';
import '../widgets/ali_surfaces.dart';
import '../widgets/food_art.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Recherche de dons, côté ONG : recherche, filtres et catégories.
class RechercheDeDonsScreen extends StatefulWidget {
  const RechercheDeDonsScreen({super.key});

  static const String routeName = '/recherche-de-dons';

  @override
  State<RechercheDeDonsScreen> createState() => _RechercheDeDonsScreenState();
}

typedef _Don = ({
  String nom,
  int quantite,
  String unite,
  String categorie,
  String commune,
  String limite,
  int publieIlYaJours,
  FoodArt art,
});

class _RechercheDeDonsScreenState extends State<RechercheDeDonsScreen> {
  static const _categories = ['Tous', 'Fruits', 'Boulangerie', 'Laitiers'];
  static const _communes = ['Commune', 'Cocody', 'Yopougon', 'Marcory'];
  static const _quantites = ['Quantité', 'Moins de 50 kg', '50 kg et plus'];
  static const _dates = ['Date', 'Aujourd\'hui', 'Cette semaine'];

  static const List<_Don> _dons = [
    (
      nom: 'Bananes plantain',
      quantite: 85,
      unite: 'kg',
      categorie: 'Fruits',
      commune: 'Yopougon',
      limite: '14/12',
      publieIlYaJours: 2,
      art: FoodArt.bananesClair,
    ),
    (
      nom: 'Lait UHT 1 L',
      quantite: 200,
      unite: 'L',
      categorie: 'Laitiers',
      commune: 'Cocody',
      limite: '28/02',
      publieIlYaJours: 0,
      art: FoodArt.lait,
    ),
    (
      nom: 'Pain de mie',
      quantite: 120,
      unite: 'pièces',
      categorie: 'Boulangerie',
      commune: 'Marcory',
      limite: '12/12',
      publieIlYaJours: 0,
      art: FoodArt.painClair,
    ),
  ];

  // Index 0 = aucun filtre.
  int _categorie = 0;
  int _commune = 0;
  int _quantite = 0;
  int _date = 0;
  String _recherche = '';

  bool _visible(_Don d) =>
      d.nom.toLowerCase().contains(_recherche.trim().toLowerCase()) &&
      (_categorie == 0 || d.categorie == _categories[_categorie]) &&
      (_commune == 0 || d.commune == _communes[_commune]) &&
      (_quantite == 0 || (_quantite == 1) == (d.quantite < 50)) &&
      (_date == 0 || d.publieIlYaJours < (_date == 1 ? 1 : 7));

  @override
  Widget build(BuildContext context) {
    final dons = _dons.where(_visible).toList();
    return TabScaffold(
      tab: AliTab.dons,
      ong: true,
      spacing: 12,
      children: [
        Text('Dons disponibles', style: AppText.fraunces(28)),
        AliField.pill(
          semanticLabel: 'Rechercher un produit',
          hint: 'Rechercher un produit…',
          onChanged: (v) => setState(() => _recherche = v),
        ),
        Row(
          spacing: 8,
          children: [
            _Filtre(_communes, _commune, (i) => setState(() => _commune = i)),
            _Filtre(
                _quantites, _quantite, (i) => setState(() => _quantite = i)),
            _Filtre(_dates, _date, (i) => setState(() => _date = i)),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < _categories.length; i++)
              ChoicePill(
                _categories[i],
                selected: i == _categorie,
                onTap: () => setState(() => _categorie = i),
              ),
          ],
        ),
        for (final don in dons) _carte(don),
        if (dons.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Text(
              'Aucun don ne correspond à votre recherche.',
              textAlign: TextAlign.center,
              style: AppText.muted(14),
            ),
          ),
      ],
    );
  }

  Widget _carte(_Don don) {
    final titre = AppText.inter(14, weight: 600, height: 1.4);
    return AliCard(
      padding: EdgeInsets.zero,
      onTap: () => Navigator.pushNamed(context, '/detail-don-ong'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FoodImage(
            don.art,
            height: 96,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(19)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(don.nom, style: titre)),
                    Text('${don.quantite} ${don.unite}', style: titre),
                  ],
                ),
                Text('${don.commune} · avant le ${don.limite}',
                    style: AppText.muted(12, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Liste déroulante compacte ; la première option sert d'intitulé.
class _Filtre extends StatelessWidget {
  const _Filtre(this.options, this.selection, this.onSelect);

  final List<String> options;
  final int selection;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) => Expanded(
        child: PopupMenuButton<int>(
          tooltip: options.first,
          initialValue: selection,
          onSelected: onSelect,
          position: PopupMenuPosition.under,
          borderRadius: BorderRadius.circular(12),
          itemBuilder: (_) => [
            for (var i = 0; i < options.length; i++)
              PopupMenuItem(
                value: i,
                child: Text(options[i], style: AppText.inter(13)),
              ),
          ],
          child: Container(
            height: 44,
            padding: const EdgeInsets.only(left: 12, right: 5),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    options[selection],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.inter(12),
                  ),
                ),
                const CustomPaint(
                  size: Size(11.5, 7.5),
                  painter: _ChevronPainter(),
                ),
              ],
            ),
          ),
        ),
      );
}

class _ChevronPainter extends CustomPainter {
  const _ChevronPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      Path()
        ..moveTo(.9, .9)
        ..lineTo(size.width / 2, size.height - 1.8)
        ..lineTo(size.width - .9, .9),
      Paint()
        ..color = AppColors.textPrimary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );
  }

  @override
  bool shouldRepaint(_ChevronPainter old) => false;
}
