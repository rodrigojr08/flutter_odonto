import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/theme/app_theme.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class DenteMovimentouPermanente extends StatelessWidget {
  const DenteMovimentouPermanente({super.key});

  static const routeName = '/denteMovimentouPermanente';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return StitchScreenShell(
      title: l10n.textoTituloPrimeirosSocorros,
      showBack: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.center,
            child: ReassuranceBadge(
                label: l10n.textoPrimeirosSocorrosDenteMovimentouTP8),
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/urgencias/dente_movimentou/3.jpg',
              height: 170,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 1,
            title: l10n.textoPrimeirosSocorrosDenteMovimentouTP9,
            content: '${l10n.textoPrimeirosSocorrosDenteMovimentouTP10}\n'
                '${l10n.textoPrimeirosSocorrosDenteMovimentouTP11}',
            icon: Icons.pan_tool_alt,
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosDenteGengivaTP9,
            content: '• ${l10n.textoPrimeirosSocorrosDenteMovimentouTP16}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteMovimentouTP17}',
            icon: Icons.health_and_safety,
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP17,
            content: '• ${l10n.textoPrimeirosSocorrosDenteMovimentouTP18}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteMovimentouTP19}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteMovimentouTP20}\n\n'
                '${l10n.textoPrimeirosSocorrosDenteSaiuTP18}',
            icon: Icons.warning_amber_rounded,
            backgroundColor: AppTheme.tertiaryContainer,
          ),
        ],
      ),
    );
  }
}
