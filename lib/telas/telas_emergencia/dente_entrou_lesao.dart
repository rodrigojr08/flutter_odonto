import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class DenteLesao extends StatelessWidget {
  const DenteLesao({super.key});

  static const routeName = '/denteLesao';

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
                label: l10n.textoPrimeirosSocorrosTituloLesionou),
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/urgencias/lesionou_machucou/1.jpg',
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosTituloLesionou,
            content: '• ${l10n.textoPrimeirosSocorrosLesionouTP1}\n'
                '• ${l10n.textoPrimeirosSocorrosLesionouTP2}\n'
                '• ${l10n.textoPrimeirosSocorrosLesionouTP3}\n'
                '• ${l10n.textoPrimeirosSocorrosLesionouTP4}',
            icon: Icons.info_outline,
          ),
          const SizedBox(height: 12),
          StitchStepCard(
            step: 1,
            title: l10n.textoPrimeirosSocorrosLesionouTP5,
            content: l10n.textoPrimeirosSocorrosLesionouTP6,
            icon: Icons.clean_hands,
          ),
          const SizedBox(height: 10),
          StitchStepCard(
            step: 2,
            title: l10n.textoPrimeirosSocorrosLesionouTP7,
            content: l10n.textoPrimeirosSocorrosLesionouTP8,
            icon: Icons.healing,
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: l10n.textoPrimeirosSocorrosLesionouTP9,
            content: '• ${l10n.textoPrimeirosSocorrosLesionouTP10}\n'
                '• ${l10n.textoPrimeirosSocorrosLesionouTP11}\n'
                '• ${l10n.textoPrimeirosSocorrosLesionouTP12}',
            icon: Icons.assignment_turned_in_outlined,
          ),
        ],
      ),
    );
  }
}
