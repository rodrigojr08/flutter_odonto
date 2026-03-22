import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/theme/app_theme.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class DenteSaiuLeite extends StatelessWidget {
  const DenteSaiuLeite({super.key});

  static const routeName = '/denteSaiuLeite';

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
                label: l10n.textoPrimeirosSocorrosDenteSaiuTP7),
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/urgencias/dente_saiu/1.jpg',
              height: 170,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP7,
            content: '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP8}',
            icon: Icons.child_care,
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP17,
            content: '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP18}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP19}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP20}',
            icon: Icons.assignment_turned_in,
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP17,
            content: '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP21}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP22}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP23}\n\n'
                '${l10n.textoPrimeirosSocorrosDenteSaiuTP18}',
            icon: Icons.warning_amber_rounded,
            backgroundColor: AppTheme.tertiaryContainer,
          ),
        ],
      ),
    );
  }
}
