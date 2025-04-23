import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class DenteLeite extends StatefulWidget {
  const DenteLeite({super.key});

  static const routeName = '/denteLeite';

  @override
  State<DenteLeite> createState() => _DenteLeiteState();
}

class _DenteLeiteState extends State<DenteLeite> {
   late PageController _pageController;
  final PageController _pageControllerCarr = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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
                  _buildPage(context, [
                    'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/ateracao_cor/1.jpg',
                    'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/ateracao_cor/2.jpg',
                    'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/ateracao_cor/3.jpg'
                  ]),
                  _buildPage2(context, [
                    'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/reabsorcao_da_raiz/1.jpg',
                    'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/reabsorcao_da_raiz/2.jpg',
                    'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/reabsorcao_da_raiz/3.jpg']),
                  _buildPage3(context, [
                    'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/retencao_prolongada/1.jpg',
                    'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/retencao_prolongada/2.jpg',
                    'assets/images/traumas/consequencias_do_trauma/dentes_de_leite/retencao_prolongada/3.jpg']),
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

  Widget _buildPage(BuildContext context, List<String> patchImage) {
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
                        .textoBotaoMenuTraumaLeite,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    AppLocalizations.of(context)!.textoTituloInformacoesTrauma,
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
                  Text(
                    AppLocalizations.of(context)!.textoTraumaLeiteTP2,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                      color: Colors.blue,
                      decorationColor: Colors.blue,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ' ${AppLocalizations.of(context)!.textoTraumaLeiteTP3}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),

                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: Stack(
                      children: [
                        PageView(
                          controller: _pageControllerCarr,
                          children: [
                            for (var imagePath in patchImage)
                              Image.asset(imagePath),
                          ],
                        ),
                        Positioned(
                          left: 35,
                          top: 80,
                          child: FloatingActionButton(
                            mini: true,
                            onPressed: () {
                              _pageControllerCarr.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            backgroundColor: Colors.blue,
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 35,
                          top: 80,
                          child: FloatingActionButton(
                            mini: true,
                            onPressed: () {
                              _pageControllerCarr.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            backgroundColor: Colors.blue,
                            child: const Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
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

  Widget _buildPage2(BuildContext context, List<String> patchImage) {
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
                        .textoBotaoMenuTraumaLeite,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    AppLocalizations.of(context)!.textoTituloInformacoesTrauma,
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
                  Text(
                    AppLocalizations.of(context)!.textoTraumaLeiteTP4,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                      color: Colors.blue,
                      decorationColor: Colors.blue,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ' ${AppLocalizations.of(context)!.textoTraumaLeiteTP5}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: Stack(
                      children: [
                        PageView(
                          controller: _pageControllerCarr,
                          children: [
                            for (var imagePath in patchImage)
                              Image.asset(imagePath),
                          ],
                        ),
                        Positioned(
                          left: 35,
                          top: 80,
                          child: FloatingActionButton(
                            mini: true,
                            onPressed: () {
                              _pageControllerCarr.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            backgroundColor: Colors.blue,
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 35,
                          top: 80,
                          child: FloatingActionButton(
                            mini: true,
                            onPressed: () {
                              _pageControllerCarr.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            backgroundColor: Colors.blue,
                            child: const Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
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
  Widget _buildPage3(BuildContext context, List<String> patchImage) {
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
                        .textoBotaoMenuTraumaLeite,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    AppLocalizations.of(context)!.textoTituloInformacoesTrauma,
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
                  Text(
                    AppLocalizations.of(context)!.textoTraumaLeiteTP6,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                      color: Colors.blue,
                      decorationColor: Colors.blue,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ' ${AppLocalizations.of(context)!.textoTraumaLeiteTP7}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: Stack(
                      children: [
                        PageView(
                          controller: _pageControllerCarr,
                          children: [
                            for (var imagePath in patchImage)
                              Image.asset(imagePath),
                          ],
                        ),
                        Positioned(
                          left: 35,
                          top: 80,
                          child: FloatingActionButton(
                            mini: true,
                            onPressed: () {
                              _pageControllerCarr.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            backgroundColor: Colors.blue,
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 35,
                          top: 80,
                          child: FloatingActionButton(
                            mini: true,
                            onPressed: () {
                              _pageControllerCarr.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            backgroundColor: Colors.blue,
                            child: const Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    AppLocalizations.of(context)!.textoTraumaLeiteTP8,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                      color: Colors.blue,
                      decorationColor: Colors.blue,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ' ${AppLocalizations.of(context)!.textoTraumaLeiteTP9}',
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
