import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/imagem_texto_linhas.dart';

class DenteSaiuSemInfo extends StatelessWidget {
  const DenteSaiuSemInfo({super.key});

  static const routeName = '/denteSaiuSemInfo';

  @override
  Widget build(BuildContext context) {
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
        foregroundColor: Colors.black, // Cor do ícone de voltar e do título
        elevation: 0, // Remove a sombra
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600), // Define a largura máxima
          child: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: PageView(
                      scrollDirection: Axis.vertical,
                      children: [
                        _buildPage(context),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20), // Espaço para o AppBar
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color.fromARGB(255, 143, 203, 231),
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Alinha o conteúdo à esquerda
                children: [
                  Text(
                    AppLocalizations.of(context)!
                        .textoPrimeirosSocorrosDenteMovimentouTP12,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left, // Alinha o texto à esquerda
                  ),
                  const SizedBox(height: 5),
                  Text(
                    AppLocalizations.of(context)!.textoTituloPrimeirosSocorros,
                    style: const TextStyle(
                      fontSize: 14, // Fonte menor para o texto "primeiros socorros"
                    ),
                    textAlign: TextAlign.left, // Alinha o texto à esquerda
                  ),
                  const Divider(
                    color: Color.fromARGB(255, 143, 203, 231),
                    thickness: 1,
                    height: 20,
                    indent: 0, // Define o início do Divider
                    endIndent: 0, // Define o fim do Divider
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Center(
                      child: ImagemTextoLinha(
                        imagePath: 'assets/images/icones/icon_care_dente.png',
                        text: AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteQuebrouTP7,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: Image.asset(
                      'assets/images/icones/icon_sirene_atencao.png',
                      width: 60,
                      height: 60,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color.fromARGB(255, 195, 208, 230),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteGengivaTP10,
                        style: const TextStyle(
                          fontSize: 17,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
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
