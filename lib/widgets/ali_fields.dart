import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';

/// Champ de saisie de la maquette, avec libellé optionnel au-dessus.
class AliField extends StatelessWidget {
  const AliField({
    super.key,
    this.label,
    this.semanticLabel,
    this.hint,
    this.controller,
    this.height = 52,
    this.radius = 14,
    this.horizontalPadding = 16,
    this.fontSize = 15,
    this.obscure = false,
    this.multiline = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
  });

  /// Champ de recherche ou de message en forme de pilule.
  const AliField.pill({
    super.key,
    required String this.semanticLabel,
    this.hint,
    this.controller,
    this.horizontalPadding = 18,
    this.textInputAction = TextInputAction.search,
    this.onChanged,
    this.onSubmitted,
  })  : label = null,
        height = 48,
        radius = 24,
        fontSize = 16,
        obscure = false,
        multiline = false,
        keyboardType = null;

  final String? label;
  final String? semanticLabel;
  final String? hint;
  final TextEditingController? controller;
  final double height;
  final double radius;
  final double horizontalPadding;
  final double fontSize;
  final bool obscure;
  final bool multiline;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Hauteur de ligne naturelle d'Inter.
  double get _ligne => (fontSize * 1.21).roundToDouble();

  OutlineInputBorder _border(Color color, double width) => OutlineInputBorder(
        gapPadding: 0,
        borderRadius: BorderRadius.circular(radius),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    final field = SizedBox(
      height: height,
      child: Semantics(
        label: semanticLabel ?? label,
        child: TextField(
          controller: controller,
          obscureText: obscure,
          expands: multiline,
          maxLines: multiline ? null : 1,
          textAlignVertical:
              multiline ? TextAlignVertical.top : TextAlignVertical.center,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          style: AppText.inter(fontSize),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: AppColors.surface,
            hoverColor: Colors.transparent,
            hintText: hint,
            hintStyle: AppText.inter(fontSize, color: AppColors.textHint),
            contentPadding: EdgeInsets.symmetric(
              horizontal: horizontalPadding + 1,
              vertical: multiline ? 13 : (height - _ligne) / 2,
            ),
            enabledBorder: _border(AppColors.divider, 1),
            focusedBorder: _border(AppColors.primary, 2),
          ),
        ),
      ),
    );
    if (label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [FieldLabel(label!), field],
    );
  }
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: AppText.inter(13, weight: 600));
}
