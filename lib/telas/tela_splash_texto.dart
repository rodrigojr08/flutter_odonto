import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/home.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class TelaSplashTexto extends StatelessWidget {
  const TelaSplashTexto({super.key});

  static const routeName = '/splashTexto';

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return StitchScreenShell(
      title: 'Traumatismo Dental',
      child: Column(
        children: [
          ReassuranceBadge(label: localizations.textoTituloPrimeirosSocorros),
          LayoutBuilder(
            builder: (context, constraints) {
              final logoSize =
                  (constraints.maxWidth * 0.9).clamp(240.0, 420.0).toDouble();

              return ColorFiltered(
                colorFilter: const ColorFilter.matrix([
                  1.08,
                  0,
                  0,
                  0,
                  8,
                  0,
                  1.08,
                  0,
                  0,
                  8,
                  0,
                  0,
                  1.08,
                  0,
                  8,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: logoSize,
                  height: logoSize,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              );
            },
          ),
          Text(
            'Traumatismo Dental',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 18),
          Text(
            localizations.textoTelaSplash,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 28),
          GradientCtaButton(
            label: localizations.textoPrimerosSocorrosInfo,
            icon: Icons.arrow_forward,
            onPressed: () {
              Navigator.restorablePushNamed(context, Home.routeName);
            },
          ),
        ],
      ),
    );
  }
}
