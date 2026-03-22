import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class MyCarousel extends StatelessWidget {
  const MyCarousel({super.key});

  static const routeName = '/dentePermanente';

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
            l10n.textoBotaoMenuTraumaPermanente,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.textoTraumaPermanenteTP1,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/traumas/consequencias_do_trauma/dentes_permanentes/hipoplasia/1.jpg',
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          StitchInfoCard(
            title:
                '${l10n.textoTraumaPermanenteTP2} / ${l10n.textoTraumaPermanenteTP4}',
            content:
                '${l10n.textoTraumaPermanenteTP3}\n\n${l10n.textoTraumaPermanenteTP5}',
            icon: Icons.grid_view,
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/traumas/consequencias_do_trauma/dentes_permanentes/hipomineralizacao/1.jpg',
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          StitchInfoCard(
            title: l10n.textoTraumaPermanenteTP6,
            content: l10n.textoTraumaPermanenteTP7,
            icon: Icons.architecture,
            backgroundColor: const Color(0xFFEFF5F3),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/traumas/consequencias_do_trauma/dentes_permanentes/dilaceracao/1.jpg',
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          StitchInfoCard(
            title: l10n.textoTraumaPermanenteTP8,
            content: l10n.textoTraumaPermanenteTP9,
            icon: Icons.visibility_off,
          ),
          const SizedBox(height: 10),
          StitchInfoCard(
            title: l10n.textoTraumaPermanenteTP18,
            content: l10n.textoTraumaPermanenteTP19,
            icon: Icons.priority_high,
            backgroundColor: const Color(0xFFF4E8D2),
          ),
        ],
      ),
    );
  }
}
