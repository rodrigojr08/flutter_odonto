import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class DenteGengiva extends StatelessWidget {
  const DenteGengiva({super.key});

  static const routeName = '/denteGengiva';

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
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/urgencias/dente_entrou/1.jpg',
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.textoPrimeirosSocorrosTituloDenteGengiva,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            l10n.textoPrimeirosSocorrosDenteGengivaTP1,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
          StitchInfoCard(
            title: l10n.textoLegendaPrimeirosSocorrosDenteEntrouGengiva,
            content: l10n.textoPrimeirosSocorrosDenteGengivaTP6,
            icon: Icons.priority_high,
            backgroundColor: const Color(0xFFFEB246),
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 1,
            title: l10n.textoPrimeirosSocorrosDenteGengivaTP1,
            content: l10n.textoPrimeirosSocorrosDenteGengivaTP2,
            icon: Icons.favorite_border,
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 2,
            title: l10n.textoPrimeirosSocorrosDenteGengivaTP3,
            content: l10n.textoPrimeirosSocorrosDenteGengivaTP7,
            icon: Icons.medical_services,
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 3,
            title: l10n.textoPrimeirosSocorrosDenteGengivaTP8,
            content: l10n.textoPrimeirosSocorrosDenteGengivaTP10,
            icon: Icons.local_hospital,
          ),
          const SizedBox(height: 18),
          GradientCtaButton(
            label: l10n.textoPrimeirosSocorrosDenteGengivaTP10,
            icon: Icons.location_on,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
