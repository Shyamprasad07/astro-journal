import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Thin wrapper around [SvgPicture.asset] with the options used in the app.
/// [opacity] is applied with a modulating colour filter instead of an
/// [Opacity] layer.
class AppSvg extends StatelessWidget {
  const AppSvg(
    this.asset, {
    super.key,
    this.width,
    this.height,
    this.color,
    this.opacity = 1,
    this.fit = BoxFit.contain,
    this.semanticsLabel,
  }) : assert(
         color == null || opacity == 1,
         'Use a colour with alpha instead of combining color and opacity.',
       );

  final String asset;
  final double? width;
  final double? height;
  final Color? color;
  final double opacity;
  final BoxFit fit;
  final String? semanticsLabel;

  ColorFilter? get _colorFilter {
    if (color != null) return ColorFilter.mode(color!, BlendMode.srcIn);
    if (opacity < 1) {
      return ColorFilter.mode(
        Color.fromRGBO(255, 255, 255, opacity),
        BlendMode.modulate,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: width,
      height: height,
      fit: fit,
      colorFilter: _colorFilter,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: semanticsLabel == null,
    );
  }
}
