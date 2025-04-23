import 'package:flutter/material.dart';
import 'package:flutter_odonto/telas/tela_idioma.dart';
import 'package:flutter_odonto/telas/tela_referencias.dart';
import 'package:flutter_odonto/telas/telas_emergencia/telas_primeiros_socorros.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_menu_traumas.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  static const routeName = '/home';

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth < 400 ? 20.0 : 80.0; // Responsivo

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text('Ajuda'),
                    content:
                        const Text('Informações sobre como usar o aplicativo.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Fechar'),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          // ⬅️ Isso evita overflow em telas pequenas
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    width: screenWidth < 400 ? 250 : 350, // Responsivo
                    height: screenWidth < 400 ? 250 : 350, // Responsivo
                  ),
                  const SizedBox(height: 20),
                  _buildBotao(
                    context,
                    onPressed: () => Navigator.restorablePushNamed(
                        context, CarrosselPrimeirosSocorros.routeName),
                    iconPath: 'assets/images/icones/icon_sirene.png',
                    text: AppLocalizations.of(context)!.textoBotaoEmergencia,
                  ),
                  const SizedBox(height: 10),
                  _buildBotao(
                    context,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const TelaMenuTraumas()),
                    ),
                    iconPath: 'assets/images/icones/icon_dente_safe.png',
                    text: AppLocalizations.of(context)!.textoBotaoInfoTrauma,
                  ),
                  const SizedBox(height: 10),
                  _buildBotao(
                    context,
                    onPressed: () => Navigator.restorablePushNamed(
                        context, TelaIdioma.routeName),
                    iconPath: 'assets/images/icones/idioma.png',
                    text: AppLocalizations.of(context)!.textoBotaoLingua,
                  ),
                  const SizedBox(height: 10),
                  _buildBotao(
                    context,
                    onPressed: () => Navigator.restorablePushNamed(
                        context, Referencias.routeName),
                    iconPath: 'assets/images/icones/referencias.png',
                    text: AppLocalizations.of(context)!.textoBotaoReferencias,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBotao(
    BuildContext context, {
    required VoidCallback onPressed,
    required String iconPath,
    required String text,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 201, 225, 236),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        minimumSize: const Size.fromHeight(60),
        padding: const EdgeInsets.symmetric(horizontal: 10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(iconPath, width: 42, height: 42),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.left,
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
