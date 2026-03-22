import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_saiu_leite.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_saiu_permanente.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_saiu_sem_info.dart';
import 'package:flutter_odonto/theme/app_theme.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class DenteSaiuMenu extends StatelessWidget {
  const DenteSaiuMenu({super.key});

  static const routeName = '/denteSaiuMenu';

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
                label: l10n.textoPrimeirosSocorrosTituloDenteSaiu),
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/urgencias/dente_saiu/1.jpg',
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosTituloDenteSaiu,
            content: '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP1}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP2}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP3}\n'
                '• ${l10n.textoPrimeirosSocorrosDenteSaiuTP4}',
            icon: Icons.info_outline,
          ),
          const SizedBox(height: 14),
          StitchInfoCard(
            title: l10n.textoMenuPrimeirosSocorrosDenteMovimentou,
            content: l10n.textoPrimeirosSocorrosDenteSaiuTP5,
            icon: Icons.touch_app,
          ),
          const SizedBox(height: 14),
          Divider(color: AppTheme.surfaceContainer, height: 1),
          const SizedBox(height: 14),
          Text(
            l10n.textoMenuPrimeirosSocorrosDenteMovimentou,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 14),
          DashboardActionCard(
            icon: Icons.child_friendly,
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP7,
            imageAsset: 'assets/images/icones/icone_dente_de_leite.png',
            highlight: true,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (BuildContext context) => const DenteSaiuLeite(),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          DashboardActionCard(
            icon: Icons.person,
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP9,
            imageAsset: 'assets/images/icones/icone_dente_permanente.png',
            highlight: true,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (BuildContext context) =>
                      const DenteSaiuPermanente(),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          DashboardActionCard(
            icon: Icons.help_outline,
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP15,
            imageAsset: 'assets/images/urgencias/dente_saiu/2.jpg',
            highlight: true,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (BuildContext context) => const DenteSaiuSemInfo(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
