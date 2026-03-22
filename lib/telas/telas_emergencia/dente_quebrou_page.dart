import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class DenteQuebrado extends StatelessWidget {
  const DenteQuebrado({super.key});

  static const routeName = '/denteQuebrado';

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
              'assets/images/urgencias/dente_quebrou/1.jpg',
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosTituloDenteQuebrou,
            content: l10n.textoPrimeirosSocorrosDenteQuebrouTP5,
            icon: Icons.warning_amber_rounded,
            backgroundColor: const Color(0xFFFEB246),
          ),
          const SizedBox(height: 14),
          StitchStepCard(
            step: 1,
            title: l10n.textoPrimeirosSocorrosDenteQuebrouTP1,
            content: l10n.textoPrimeirosSocorrosDenteQuebrouTP2,
            icon: Icons.self_improvement,
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 2,
            title: l10n.textoPrimeirosSocorrosDenteQuebrouTP3,
            content: l10n.textoPrimeirosSocorrosDenteQuebrouTP4,
            icon: Icons.cleaning_services,
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 3,
            title: l10n.textoPrimeirosSocorrosDenteQuebrouTP6,
            content: l10n.textoPrimeirosSocorrosDenteQuebrouTP7,
            icon: Icons.search,
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 4,
            title: l10n.textoPrimeirosSocorrosDenteQuebrouTP8,
            content: l10n.textoPrimeirosSocorrosDenteQuebrouTP10,
            icon: Icons.local_hospital,
          ),
          const SizedBox(height: 20),
          GradientCtaButton(
            label: l10n.textoPrimeirosSocorrosDenteQuebrouTP8,
            icon: Icons.location_on,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
