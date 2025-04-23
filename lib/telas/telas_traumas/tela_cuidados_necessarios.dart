import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CuidadosNecessarios extends StatelessWidget {
  const CuidadosNecessarios({super.key});

  static const routeName = '/cuidadosNecessarios';

  final String title = 'Cuidados necessários';

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double horizontalPadding = screenWidth < 600 ? 16 : 24;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.textoTituloPrimeirosSocorros),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double maxWidth = constraints.maxWidth > 600 ? 600 : constraints.maxWidth;

          return Center(
            child: Container(
              width: maxWidth,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: PageView(
                scrollDirection: Axis.vertical,
                children: [
                  _buildPage(context, horizontalPadding),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPage(BuildContext context, double padding) {
    final theme = Theme.of(context).textTheme;

    return Column(
      children: [
        const SizedBox(height: 20),
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              padding: EdgeInsets.all(padding),
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color.fromARGB(255, 143, 203, 231),
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.textoBotaoInfoTraumaCuidados,
                    style: theme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    AppLocalizations.of(context)!.textoTituloInformacoesTrauma,
                    style: theme.titleMedium,
                  ),
                  const Divider(
                    color: Color.fromARGB(255, 143, 203, 231),
                    thickness: 1,
                    height: 20,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ' ${AppLocalizations.of(context)!.textoCuidadosPosAtendimentoTP1}',
                    style: theme.bodyLarge,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ' ${AppLocalizations.of(context)!.textoCuidadosPosAtendimentoTP2}',
                    style: theme.bodyLarge,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ' ${AppLocalizations.of(context)!.textoCuidadosPosAtendimentoTP3}',
                    style: theme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}