import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/widgetsComuns/imagem_texto_linhas.dart';

class DenteQuebrado extends StatefulWidget {
  const DenteQuebrado({super.key});

  static const routeName = '/denteQuebrado';

  @override
  DenteQuebradoState createState() => DenteQuebradoState();
}

class DenteQuebradoState extends State<DenteQuebrado> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.textoTituloPrimeirosSocorros),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
        ),
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: 600), // Define a largura máxima
          child: Stack(
            children: [
              PageView(
                controller: _pageController,
                scrollDirection: Axis.vertical,
                children: [
                  _buildPage(context),
                  _buildPage2(context),
                  _buildPage3(context)
                ],
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
              ),
              // Botão de seta para baixo
              if (_currentPage <
                  2) // Exibe o botão apenas se não estiver na última página
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: FloatingActionButton(
                    onPressed: () {
                      if (_currentPage < 2) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    mini: true,
                    backgroundColor: Colors.blue,
                    child:
                        const Icon(Icons.arrow_downward, color: Colors.white),
                  ),
                ),
              // Botão de seta para cima
              if (_currentPage >
                  0) // Exibe o botão apenas se não estiver na primeira página
                Positioned(
                  top: 50,
                  right: 20,
                  child: FloatingActionButton(
                    onPressed: () {
                      if (_currentPage > 0) {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    mini: true,
                    backgroundColor: Colors.blue,
                    child: const Icon(Icons.arrow_upward, color: Colors.white),
                  ),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!
                        .textoPrimeirosSocorrosTituloDenteQuebrou,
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
                    height: 18,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteQuebrouTP1}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteQuebrouTP2}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteQuebrouTP3}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteQuebrouTP4}',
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

  Widget _buildPage2(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30), // Espaço para o AppBar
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
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 10.0, 0, 0),
                    child: Center(
                      child: Text(
                        AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteQuebrouTP5,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.normal,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Center(
                      child: ImagemTextoLinha(
                        imagePath: 'assets/images/icones/icon_lupa.png',
                        text: AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteQuebrouTP6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Center(
                      child: ImagemTextoLinha(
                        imagePath: 'assets/images/icones/icon_care_dente.png',
                        text: AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteQuebrouTP7,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Center(
                      child: ImagemTextoLinha(
                        imagePath: 'assets/images/icones/icon_dentista.png',
                        text: AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteQuebrouTP8,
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
  
   Widget _buildPage3(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 5), // Espaço para o AppBar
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
                        .textoPrimeirosSocorrosTituloDenteQuebrou,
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
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: Text(
                        AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteQuebrouTP9,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.normal,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteQuebrouTP10}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteQuebrouTP11}',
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
}
