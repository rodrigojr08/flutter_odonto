import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_cuidados_necessarios.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_menu_traumas_consequencias.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_prevencao_trauma.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class TelaMenuTraumas extends StatelessWidget {
  const TelaMenuTraumas({super.key});

  static const routeName = '/telaMenuTraumas';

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
          const SizedBox(height: 24),
          Text(
            l10n.textoTituloInformacoesTrauma,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 20),
          DashboardActionCard(
            icon: Icons.shield,
            title: l10n.textoBotaoInfoTraumaComoPrevenir,
            imageAsset: 'assets/images/traumas/1.jpeg',
            highlight: true,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const PrevencaoTrauma()),
            ),
          ),
          const SizedBox(height: 12),
          DashboardActionCard(
            icon: Icons.health_and_safety,
            title: l10n.textoBotaoInfoTraumaCuidados,
            imageAsset: 'assets/images/traumas/2.jpeg',
            highlight: true,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CuidadosNecessarios()),
            ),
          ),
          const SizedBox(height: 12),
          DashboardActionCard(
            icon: Icons.warning_amber_rounded,
            title: l10n.textoBotaoInfoTraumaConsequencias,
            imageAsset: 'assets/images/traumas/3.jpeg',
            highlight: true,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const TelaMenuTraumasConsequencias(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
