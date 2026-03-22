import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/stitch_widgets.dart';
import 'package:url_launcher/url_launcher.dart';

class Referencias extends StatelessWidget {
  const Referencias({super.key});

  static const routeName = '/referencias';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final links = <String>[
      'https://drive.google.com/file/d/1IJJYVw-a1g25OQXa179JCHWKsqYbFhW_/view?usp=sharing',
      'https://drive.google.com/file/d/1IEMXkcmKkQGZd2vy9i5qqX_fi5zUzGsC/view?usp=sharing',
      'https://drive.google.com/file/d/1IDKN-DfbKg3xXVymkiy8v644So6RlFb_/view?usp=sharing',
      'https://drive.google.com/file/d/1I8sOj_y8UcVuTa1kwgAHooZVQU15xTfC/view?usp=sharing',
      'https://drive.google.com/file/d/1Ha7JtwatCeZvGzLu_FuPaxkfxS5uPaw9/view?usp=sharing',
      'https://drive.google.com/file/d/1IGBmMxCrrKnJjS0hzpx6iVsP3fueDnED/view?usp=sharing',
      'https://drive.google.com/file/d/1I3nYn7lYw0cG8PDoQXN2sukbfdbyvS7-/view?usp=sharing',
      'https://drive.google.com/file/d/1HuYzpVdrSfuQLsBlUwvQD_BN-S0mgEjp/view?usp=sharing',
      'https://drive.google.com/file/d/1HnNEbbkWHJZp_rNV6Dq-e1bwtqHD9tuC/view?usp=sharing',
      'https://drive.google.com/file/d/1Hl7_68G8Deonsvxg0UjGeYPBEEOLcCWL/view?usp=sharing',
      'https://drive.google.com/file/d/1Hg4c4CbzL5umij1gHc2OaAoctC0i-XOk/view?usp=sharing',
    ];

    return StitchScreenShell(
      title: 'Traumatismo Dental',
      showBack: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.center,
            child: ReassuranceBadge(label: l10n.textoBotaoReferencias),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.textoBotaoReferencias,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.textoBotaoReferencias,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/icones/referencias.png',
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < links.length; i++) ...[
            _ReferenceTile(
              title: '${l10n.textoBotaoReferencias} ${i + 1}',
              url: links[i],
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _ReferenceTile extends StatelessWidget {
  const _ReferenceTile({required this.title, required this.url});

  final String title;
  final String url;

  @override
  Widget build(BuildContext context) {
    return DashboardActionCard(
      icon: Icons.open_in_new,
      title: title,
      subtitle: url,
      onTap: () => _openFile(url),
    );
  }
}

Future<void> _openFile(String path) async {
  final uri = Uri.parse(path);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
