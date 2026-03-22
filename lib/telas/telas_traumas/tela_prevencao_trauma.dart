import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class PrevencaoTrauma extends StatelessWidget {
  const PrevencaoTrauma({super.key});

  static const routeName = '/prevencaoTrauma';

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
          const SizedBox(height: 22),
          Text(
            l10n.textoTituloInformacoesTraumaPrevencao,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          Text(
            l10n.textoPrevinirTraumatismoTP1,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/traumas/como_prevenir/1.jpg',
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),
          StitchInfoCard(
            title: 'Protecao esportiva',
            content: l10n.textoPrevinirTraumatismoTP2,
            icon: Icons.sports_soccer,
            backgroundColor: const Color(0xFFEFF5F3),
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: 'Educacao para pais',
            content: l10n.textoPrevinirTraumatismoTP3,
            icon: Icons.family_restroom,
          ),
        ],
      ),
    );
  }
}
