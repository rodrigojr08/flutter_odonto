import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class DenteLeite extends StatelessWidget {
  const DenteLeite({super.key});

  static const routeName = '/denteLeite';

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
            l10n.textoBotaoMenuTraumaLeite,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.textoTraumaLeiteTP1,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/ateracao_cor/1.jpg',
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          StitchInfoCard(
            title: l10n.textoTraumaLeiteTP2,
            content: l10n.textoTraumaLeiteTP3,
            icon: Icons.palette,
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/reabsorcao_da_raiz/1.jpg',
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          StitchInfoCard(
            title: l10n.textoTraumaLeiteTP4,
            content: l10n.textoTraumaLeiteTP5,
            icon: Icons.hourglass_bottom,
            backgroundColor: const Color(0xFFEFF5F3),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/retencao_prolongada/1.jpg',
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          StitchInfoCard(
            title: l10n.textoTraumaLeiteTP6,
            content: l10n.textoTraumaLeiteTP7,
            icon: Icons.timelapse,
          ),
          const SizedBox(height: 10),
          StitchInfoCard(
            title: l10n.textoTraumaLeiteTP8,
            content: l10n.textoTraumaLeiteTP9,
            icon: Icons.warning_amber_rounded,
            backgroundColor: const Color(0xFFF4E8D2),
          ),
        ],
      ),
    );
  }
}
