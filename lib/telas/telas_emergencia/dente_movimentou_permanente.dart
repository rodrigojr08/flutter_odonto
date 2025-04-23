import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/imagem_texto_linhas.dart';

class DenteMovimentouPermanente extends StatefulWidget {
  const DenteMovimentouPermanente({super.key});

  static const routeName = '/denteMovimentouPermanente';

  @override
  DenteMovimentouPermanenteState createState() =>
      DenteMovimentouPermanenteState();
}

class DenteMovimentouPermanenteState extends State<DenteMovimentouPermanente> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.toInt() ?? 0;
      });
    });
  }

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
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: 600), // Define a largura máxima
          child: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      scrollDirection: Axis.vertical,
                      children: [_buildPage2(context), _buildPage3(context), _buildPage4(context)],
                    ),
                  ),
                ],
              ),
              // Botão de seta para baixo
              if (_currentPage <
                  2) // Exibe o botão apenas se não estiver na última página
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: FloatingActionButton(
                    mini: true,
                    backgroundColor: Colors.blue,
                    child:
                        const Icon(Icons.arrow_downward, color: Colors.white),
                    onPressed: () {
                      if (_currentPage < 2) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                  ),
                ),
              // Botão de seta para cima
              if (_currentPage >
                  0) // Exibe o botão apenas se não estiver na primeira página
                Positioned(
                  top: 50,
                  right: 20,
                  child: FloatingActionButton(
                    mini: true,
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.arrow_upward, color: Colors.white),
                    onPressed: () {
                      if (_currentPage > 0) {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage2(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!
                        .textoPrimeirosSocorrosDenteMovimentouTP8,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    AppLocalizations.of(context)!.textoTituloPrimeirosSocorros,
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const Divider(
                    color: Color.fromARGB(255, 143, 203, 231),
                    thickness: 1,
                    height: 20,
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: ImagemTextoLinha(
                        imagePath:
                            'assets/images/icones/icon_dente_movendo.png',
                        text: AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteMovimentouTP9,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: ImagemTextoLinha(
                        imagePath: 'assets/images/icones/icon_morder_dente.png',
                        text:
                            '${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP10}\n${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP11}',
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 10.0, 0, 0),
                    child: Center(
                      child: Text(
                        AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteGengivaTP9,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.normal,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP16}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP17}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPage3(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!
                        .textoPrimeirosSocorrosDenteMovimentouTP8,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    AppLocalizations.of(context)!.textoTituloPrimeirosSocorros,
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const Divider(
                    color: Color.fromARGB(255, 143, 203, 231),
                    thickness: 1,
                    height: 20,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP18}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP19}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP20}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

    Widget _buildPage4(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!
                        .textoPrimeirosSocorrosDenteMovimentouTP8,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    AppLocalizations.of(context)!.textoTituloPrimeirosSocorros,
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const Divider(
                    color: Color.fromARGB(255, 143, 203, 231),
                    thickness: 1,
                    height: 20,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                                .textoPrimeirosSocorrosDenteSaiuTP18,
                            style: const TextStyle(fontSize: 17),
                          ),
                        ),
                      ),
                    ],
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
