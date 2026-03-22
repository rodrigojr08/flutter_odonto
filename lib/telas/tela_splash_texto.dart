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
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final circleSize =
                  (constraints.maxWidth * 0.72).clamp(220.0, 320.0).toDouble();
              final logoSize =
                  (circleSize * 0.68).clamp(150.0, 220.0).toDouble();

              return Container(
                width: circleSize,
                height: circleSize,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF86F8C8), Color(0xFF97DEFC)],
                  ),
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/images/logo.png',
                  width: logoSize,
                  height: logoSize,
                ),
              );
            },
          ),
          const SizedBox(height: 28),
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
