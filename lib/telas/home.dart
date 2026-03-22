import 'package:flutter/material.dart';
import 'package:flutter_odonto/telas/tela_idioma.dart';
import 'package:flutter_odonto/telas/tela_referencias.dart';
import 'package:flutter_odonto/telas/telas_emergencia/telas_primeiros_socorros.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_menu_traumas.dart';
import 'package:flutter_odonto/theme/app_theme.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  static const routeName = '/home';

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final screenSize = MediaQuery.sizeOf(context);
    final imageHorizontalPadding = screenSize.width * 0.10;

    return StitchScreenShell(
      title: 'Traumatismo Dental',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: imageHorizontalPadding,
              vertical: 0,
            ),
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  'assets/images/logo.png',
                  fit: BoxFit.cover,
                  height: 264,
                ),
              ),
            ),
          ),
          DashboardActionCard(
            icon: Icons.warning_amber_rounded,
            title: localizations.textoBotaoEmergencia,
            subtitle: localizations.textoPrimeirosSocorrosAtencao,
            highlight: true,
            onTap: () => Navigator.restorablePushNamed(
              context,
              CarrosselPrimeirosSocorros.routeName,
            ),
          ),
          const SizedBox(height: 14),
          DashboardActionCard(
            icon: Icons.info,
            title: localizations.textoBotaoInfoTrauma,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const TelaMenuTraumas()),
            ),
          ),
          const SizedBox(height: 14),
          DashboardActionCard(
            icon: Icons.menu_book,
            title: localizations.textoBotaoReferencias,
            subtitle: null,
            onTap: () => Navigator.restorablePushNamed(
              context,
              Referencias.routeName,
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: () => Navigator.restorablePushNamed(
              context,
              TelaIdioma.routeName,
            ),
            icon: const Icon(Icons.language_rounded),
            label: Text(
              localizations.textoBotaoLingua,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppTheme.primary,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
