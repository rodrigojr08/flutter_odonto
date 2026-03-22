import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class DenteSaiuPermanente extends StatelessWidget {
  const DenteSaiuPermanente({super.key});

  static const routeName = '/denteSaiuPermanente';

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
                label: l10n.textoPrimeirosSocorrosDenteSaiuTP9),
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/urgencias/dente_saiu/2.jpg',
              height: 170,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP9,
            content: l10n.textoPrimeirosSocorrosDenteSaiuTP18,
            icon: Icons.warning_amber_rounded,
            backgroundColor: const Color(0xFFFEB246),
          ),
          const SizedBox(height: 14),
          StitchStepCard(
            step: 1,
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP10,
            content: l10n.textoPrimeirosSocorrosDenteSaiuTP11,
            icon: Icons.pan_tool_alt,
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 2,
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP12,
            content: l10n.textoPrimeirosSocorrosDenteSaiuTP13,
            icon: Icons.water_drop,
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 3,
            title: l10n.textoPrimeirosSocorrosDenteSaiuTP14,
            content: l10n.textoPrimeirosSocorrosDenteSaiuTP16,
            icon: Icons.local_drink,
          ),
          const SizedBox(height: 18),
          GradientCtaButton(
            label: l10n.textoPrimeirosSocorrosDenteSaiuTP18,
            icon: Icons.location_on,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
