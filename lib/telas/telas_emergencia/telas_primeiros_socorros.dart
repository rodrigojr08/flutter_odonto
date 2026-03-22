import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_entrou_gengiva.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_entrou_lesao.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_movimentou_menu.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_quebrou_page.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_saiu_menu.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class CarrosselPrimeirosSocorros extends StatelessWidget {
  const CarrosselPrimeirosSocorros({super.key});

  static const routeName = '/primeirosSocorros';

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
            child: ReassuranceBadge(label: l10n.textoTituloPrimeirosSocorros),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.textoTituloPrimeirosSocorros,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          Text(
            l10n.textoPrimeirosSocorrosAtencao,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 22),
          _entry(
            context,
            l10n.textoLegendaPrimeirosSocorrosDenteQuebrou,
            Icons.broken_image_outlined,
            DenteQuebrado.routeName,
            highlight: true,
            imageAsset: 'assets/images/urgencias/dente_quebrou/1.jpg',
          ),
          const SizedBox(height: 12),
          _entry(
            context,
            l10n.textoLegendaPrimeirosSocorrosDenteMovimentou,
            Icons.compare_arrows,
            DenteMovimentouMenu.routeName,
            highlight: true,
            imageAsset: 'assets/images/urgencias/dente_movimentou/1.jpg',
          ),
          const SizedBox(height: 12),
          _entry(
            context,
            l10n.textoLegendaPrimeirosSocorrosDenteEntrouGengiva,
            Icons.south,
            DenteGengiva.routeName,
            highlight: true,
            imageAsset: 'assets/images/urgencias/dente_entrou/1.jpg',
          ),
          const SizedBox(height: 12),
          _entry(
            context,
            l10n.textoLegendaPrimeirosSocorrosDenteSaiuInteiro,
            Icons.priority_high,
            DenteSaiuMenu.routeName,
            highlight: true,
            imageAsset: 'assets/images/urgencias/dente_saiu/1.jpg',
          ),
          const SizedBox(height: 12),
          _entry(
            context,
            l10n.textoLegendaPrimeirosSocorrosDenteMachucouLabios,
            Icons.masks,
            DenteLesao.routeName,
            highlight: true,
            imageAsset: 'assets/images/urgencias/lesionou_machucou/1.jpg',
          ),
        ],
      ),
    );
  }

  Widget _entry(
    BuildContext context,
    String text,
    IconData icon,
    String routeName, {
    bool highlight = false,
    String? imageAsset,
  }) {
    return DashboardActionCard(
      icon: icon,
      title: text,
      imageAsset: imageAsset,
      highlight: highlight,
      onTap: () => Navigator.restorablePushNamed(context, routeName),
    );
  }
}
