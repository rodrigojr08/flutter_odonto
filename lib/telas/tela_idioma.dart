import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/tela_splash_texto.dart';
import 'package:flutter_odonto/theme/app_theme.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';

class TelaIdioma extends StatefulWidget {
  final Future<void> Function(Locale) setLocale;

  const TelaIdioma({super.key, required this.setLocale});

  static const routeName = '/idioma';

  @override
  TelaIdiomaState createState() => TelaIdiomaState();
}

class TelaIdiomaState extends State<TelaIdioma> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final activeLocale = Localizations.localeOf(context).languageCode;

    return StitchScreenShell(
      title: 'Traumatismo Dental',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.center,
            child: ReassuranceBadge(label: l10n.textoBotaoLingua),
          ),
          const SizedBox(height: 28),
          Text(
            l10n.textoBotaoLingua,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.textoTelaSplash.split('\n').first,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 28),
          _buildLanguageCard(
            label: 'Português',
            subtitle: 'Brazil & Portugal',
            locale: 'pt',
            flagAsset: 'assets/images/brazil_flag.png',
            selected: activeLocale == 'pt',
          ),
          const SizedBox(height: 14),
          _buildLanguageCard(
            label: 'English',
            subtitle: 'US / UK',
            locale: 'en',
            flagAsset: 'assets/images/eua_flag.png',
            selected: activeLocale == 'en',
          ),
          const SizedBox(height: 14),
          _buildLanguageCard(
            label: 'Español',
            subtitle: 'España / Latam',
            locale: 'es',
            flagAsset: 'assets/images/spain_flag.png',
            selected: activeLocale == 'es',
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageCard({
    required String label,
    required String subtitle,
    required String locale,
    required String flagAsset,
    required bool selected,
  }) {
    final borderColor = selected ? AppTheme.primary : Colors.transparent;
    final iconColor = selected ? AppTheme.primary : AppTheme.onSurfaceVariant;

    return InkWell(
      borderRadius: BorderRadius.circular(26),
      splashColor: AppTheme.primary.withAlpha(20),
      highlightColor: AppTheme.primary.withAlpha(10),
      onTap: () async {
        await widget.setLocale(Locale(locale));
        if (!mounted) return;
        Navigator.restorablePushNamed(context, TelaSplashTexto.routeName);
      },
      child: Ink(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: borderColor, width: 2),
        ),
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: AppTheme.surfaceContainer,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Image.asset(
                flagAsset,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppTheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected ? Icons.check_circle : Icons.chevron_right,
              color: iconColor,
            ),
          ],
        ),
      ),
    );
  }
}
