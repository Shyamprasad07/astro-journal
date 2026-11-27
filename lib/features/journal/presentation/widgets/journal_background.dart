import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';

/// Soft gradient glow at the top of the Journal screen.
class JournalBackground extends StatelessWidget {
  const JournalBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: -211,
      top: -386,
      width: 896,
      height: 896,
      child: Image.asset(
        AppAssets.journalGlow,
        fit: BoxFit.fill,
        excludeFromSemantics: true,
      ),
    );
  }
}
