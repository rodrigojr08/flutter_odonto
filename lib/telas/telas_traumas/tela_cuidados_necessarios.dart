import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class CuidadosNecessarios extends StatelessWidget {
  const CuidadosNecessarios({super.key});

  static const routeName = '/cuidadosNecessarios';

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
            l10n.textoBotaoInfoTraumaCuidados,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            'Recuperacao tranquila e segura',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/traumas/4.jpeg',
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: 'Acompanhamento',
            content: l10n.textoCuidadosPosAtendimentoTP1,
            icon: Icons.calendar_month,
            backgroundColor: const Color(0xFFE4F2F7),
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: 'Controle clinico',
            content: l10n.textoCuidadosPosAtendimentoTP2,
            icon: Icons.monitor_heart,
          ),
          const SizedBox(height: 12),
          StitchInfoCard(
            title: 'Exames de retorno',
            content: l10n.textoCuidadosPosAtendimentoTP3,
            icon: Icons.biotech,
            backgroundColor: const Color(0xFFEFF5F3),
          ),
          const SizedBox(height: 16),
          GradientCtaButton(
            label: 'Agendar Retorno',
            icon: Icons.event_available,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
