import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/home.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_entrou_gengiva.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_entrou_lesao.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_movimentou_menu.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_quebrou_page.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_saiu_menu.dart';


class CarrosselPrimeirosSocorros extends StatefulWidget {
  const CarrosselPrimeirosSocorros({super.key});

  static const routeName = '/primeirosSocorros';

  @override
  CarrosselPrimeirosSocorrosState createState() =>
      CarrosselPrimeirosSocorrosState();
}

class CarrosselPrimeirosSocorrosState
    extends State<CarrosselPrimeirosSocorros> {
  final PageController _pageController = PageController();
  final PageController _pageControllerCarr = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Define o fundo da página como branco
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushNamed(context, Home.routeName);
            },
          ),
        ],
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
                  _buildHomePage(context),
                  _buildPage(
                    context,
                    AppLocalizations.of(context)!.textoPrimeirosSocorrosAtencao,
                    [
                      'assets/images/urgencias/dente_quebrou/1.jpg',
                      'assets/images/urgencias/dente_quebrou/2.jpg',
                      'assets/images/urgencias/dente_quebrou/3.jpg'
                    ],
                    AppLocalizations.of(context)!
                        .textoLegendaPrimeirosSocorrosDenteQuebrou,
                    DenteQuebrado.routeName,
                  ),
                  _buildPage(
                    context,
                    AppLocalizations.of(context)!.textoPrimeirosSocorrosAtencao,
                    [
                      'assets/images/urgencias/dente_movimentou/1.jpg',
                      'assets/images/urgencias/dente_movimentou/2.jpg',
                      'assets/images/urgencias/dente_movimentou/3.jpg',
                      'assets/images/urgencias/dente_movimentou/4.jpg'
                    ],
                    AppLocalizations.of(context)!
                        .textoLegendaPrimeirosSocorrosDenteMovimentou,
                    DenteMovimentouMenu.routeName,
                  ),
                  _buildPage(
                    context,
                    AppLocalizations.of(context)!.textoPrimeirosSocorrosAtencao,
                    [
                      'assets/images/urgencias/dente_entrou/1.jpg',
                      'assets/images/urgencias/dente_entrou/2.jpg',
                      'assets/images/urgencias/dente_entrou/3.jpg'
                    ],
                    AppLocalizations.of(context)!
                        .textoLegendaPrimeirosSocorrosDenteEntrouGengiva,
                    DenteGengiva.routeName,
                  ),
                  _buildPage(
                    context,
                    AppLocalizations.of(context)!.textoPrimeirosSocorrosAtencao,
                    [
                      'assets/images/urgencias/dente_saiu/1.jpg',
                      'assets/images/urgencias/dente_saiu/2.jpg'
                    ],
                    AppLocalizations.of(context)!
                        .textoLegendaPrimeirosSocorrosDenteSaiuInteiro,
                    DenteSaiuMenu.routeName,
                  ),
                  _buildPage(
                    context,
                    AppLocalizations.of(context)!.textoPrimeirosSocorrosAtencao,
                    [
                      'assets/images/urgencias/lesionou_machucou/1.jpg',
                      'assets/images/urgencias/lesionou_machucou/2.jpg',
                      'assets/images/urgencias/lesionou_machucou/3.jpg',
                    ],
                    AppLocalizations.of(context)!
                        .textoLegendaPrimeirosSocorrosDenteMachucouLabios,
                    DenteLesao.routeName,
                  ),
                ],
              ),
              if (_currentPage > 0)
                Positioned(
                  top: 80,
                  right: 16,
                  child: FloatingActionButton(
                    onPressed: () {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    mini: true,
                    backgroundColor: Colors.blue,
                    child: const Icon(
                      Icons.arrow_upward,
                      color: Colors.white,
                    ),
                  ),
                ),
              // Botão de seta para baixo
              if (_currentPage <
                  5) // 5 porque são 6 páginas no total (índice de 0 a 5)
                Positioned(
                  bottom: 16,
                  right: 16,
                  child: FloatingActionButton(
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    mini: true,
                    backgroundColor: Colors.blue,
                    child: const Icon(
                      Icons.arrow_downward,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
Widget _buildHomePage(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      automaticallyImplyLeading: false, // Remove o botão de voltar
      backgroundColor: Colors.white,
      elevation: 0,
    ),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min, // Evita expandir verticalmente
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 50),
            child: Text(
              AppLocalizations.of(context)!.textoPrimeirosSocorrosOpcoes,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          _buildNavigationButton(
              context,
              AppLocalizations.of(context)!
                  .textoLegendaPrimeirosSocorrosDenteQuebrou,
              1),
          _buildNavigationButton(
              context,
              AppLocalizations.of(context)!
                  .textoLegendaPrimeirosSocorrosDenteMovimentou,
              2),
          _buildNavigationButton(
              context,
              AppLocalizations.of(context)!
                  .textoLegendaPrimeirosSocorrosDenteEntrouGengiva,
              3),
          _buildNavigationButton(
              context,
              AppLocalizations.of(context)!
                  .textoLegendaPrimeirosSocorrosDenteSaiuInteiro,
              4),
          _buildNavigationButton(
              context,
              AppLocalizations.of(context)!
                  .textoLegendaPrimeirosSocorrosDenteMachucouLabios,
              5),
        ],
      ),
    ),
  );
}

// Método que cria o botão de navegação
Widget _buildNavigationButton(
    BuildContext context, String title, int pageIndex) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Align(
      alignment: Alignment.center, // Centraliza o botão
      child: ElevatedButton(
        onPressed: () {
          _pageController.animateToPage(
            pageIndex,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 201, 225, 236),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          fixedSize: const Size(300, 50), // Tamanho fixo para todos os botões
          padding: const EdgeInsets.symmetric(horizontal: 15),
        ),
        child: Align(
          alignment: Alignment.centerLeft, // Alinha o texto à esquerda
          child: Text(
            title,
            style: const TextStyle(color: Colors.black),
            overflow: TextOverflow.ellipsis, // Adiciona "..." se o texto for muito longo
          ),
        ),
      ),
    ),
  );
}
  Widget _buildPage(BuildContext context, String texto, List<String> patchImage,
      String legendaImagem, String page) {
    return Column(
      children: [
        const SizedBox(height: 60), // Espaço para a barra superior fixa
        Text(
          AppLocalizations.of(context)!.textoTituloPrimeirosSocorros,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 30), // Espaço para a barra superior fixa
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
              texto,
              style: const TextStyle(
                fontSize: 17,
                decoration: TextDecoration.none,
              ),
            ),
          ),
        ),
        // GestureDetector(
        //   onTap: () {
        //     // Ação do botão para ir para outra página
        //     Navigator.restorablePushNamed(context, page);
        //   },
        //   child: Padding(
        //     padding: const EdgeInsets.only(top: 150),
        //     child: Column(
        //       children: [
        //         Text(
        //           legendaImagem,
        //           style: const TextStyle(
        //               fontSize: 16, fontWeight: FontWeight.bold),
        //         ),
        //         const SizedBox(height: 8),
        //         ClipRRect(
        //           borderRadius: BorderRadius.circular(10),
        //           child: Image.asset(
        //             patchImage,
        //             height: 200,
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Text(
            legendaImagem,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: SizedBox(
            height: 200,
            child: Stack(
              children: [
                PageView(
                  controller: _pageControllerCarr,
                  children: [
                    for (var imagePath in patchImage) Image.asset(imagePath),
                  ],
                ),
                Positioned(
                  left: 35,
                  top: 80,
                  child: FloatingActionButton(
                    mini: true,
                    onPressed: () {
                      // Navegar para a imagem anterior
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
                      // Navegar para a próxima imagem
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
        ),
        Padding(
          padding: const EdgeInsets.only(top: 15, left: 120, right: 120),
          child: ElevatedButton(
            onPressed: () {
              Navigator.restorablePushNamed(context, page);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightBlue, // Cor azul claro
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8), // Cantos arredondados
              ),
              minimumSize:
                  const Size.fromHeight(50), // Aumenta a altura do botão
              padding: const EdgeInsets.symmetric(
                  horizontal: 10), // Adiciona padding horizontal
            ),
            child: Text(
              AppLocalizations.of(context)!.textoPrimerosSocorrosInfo,
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
          ),
        ),
      ],
    );
  }
}
