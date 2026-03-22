import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_dentes_leite.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_dentes_permanentes.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class TelaMenuTraumasConsequencias extends StatelessWidget {
  const TelaMenuTraumasConsequencias({super.key});

  static const routeName = '/telaMenuTraumasConsequencias';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return StitchScreenShell(
      title: 'Traumatismo Dental',
      showBack: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.center,
            child: ReassuranceBadge(label: l10n.textoTituloInformacoesTrauma),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.textoBotaoInfoTraumaConsequencias,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          DashboardActionCard(
            icon: Icons.child_care,
            title: l10n.textoBotaoMenuTraumaLeite,
            imageAsset: 'assets/images/icones/icone_dente_de_leite.png',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const DenteLeite()),
            ),
          ),
          const SizedBox(height: 12),
          DashboardActionCard(
            icon: Icons.face,
            title: l10n.textoBotaoMenuTraumaPermanente,
            imageAsset: 'assets/images/icones/icone_dente_permanente.png',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const MyCarousel()),
            ),
          ),
        ],
      ),
    );
  }
}
