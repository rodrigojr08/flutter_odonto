import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class Referencias extends StatefulWidget {
  const Referencias({super.key});

  static const routeName = '/referencias';

  @override
  ReferenciasState createState() => ReferenciasState();
}

Future<void> _openFile(String path) async {
  final Uri uri = Uri.parse(path);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    debugPrint('Não foi possível abrir: $path');
  }
}

class ReferenciasState extends State<Referencias> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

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
        title: Text(AppLocalizations.of(context)!.textoBotaoReferencias),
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
                  _buildPage3(context),
                  _buildPage4(context),
                  _buildPage5(context)
               ],
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
              ),
              // Botão de seta para baixo
              if (_currentPage <
                  4) // Exibe o botão apenas se não estiver na última página
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: FloatingActionButton(
                    onPressed: () {
                      if (_currentPage < 4) {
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
                crossAxisAlignment:
                    CrossAxisAlignment.center, // Alinha o conteúdo à esquerda
                children: [
                  Text(
                    AppLocalizations.of(context)!.textoBotaoReferencias,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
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
                  const Text(
                    'Referências texto e informações (diretrizes)',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1IJJYVw-a1g25OQXa179JCHWKsqYbFhW_/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1IJJYVw-a1g25OQXa179JCHWKsqYbFhW_/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1IEMXkcmKkQGZd2vy9i5qqX_fi5zUzGsC/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1IEMXkcmKkQGZd2vy9i5qqX_fi5zUzGsC/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1IDKN-DfbKg3xXVymkiy8v644So6RlFb_/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1IDKN-DfbKg3xXVymkiy8v644So6RlFb_/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Referências das imagens (artigos)',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1I8sOj_y8UcVuTa1kwgAHooZVQU15xTfC/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1I8sOj_y8UcVuTa1kwgAHooZVQU15xTfC/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1Ha7JtwatCeZvGzLu_FuPaxkfxS5uPaw9/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1Ha7JtwatCeZvGzLu_FuPaxkfxS5uPaw9/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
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

  Widget _buildPage2(BuildContext context) {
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
                crossAxisAlignment:
                    CrossAxisAlignment.center, // Alinha o conteúdo à esquerda
                children: [
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1IGBmMxCrrKnJjS0hzpx6iVsP3fueDnED/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1IGBmMxCrrKnJjS0hzpx6iVsP3fueDnED/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1I3nYn7lYw0cG8PDoQXN2sukbfdbyvS7-/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1I3nYn7lYw0cG8PDoQXN2sukbfdbyvS7-/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1HuYzpVdrSfuQLsBlUwvQD_BN-S0mgEjp/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1HuYzpVdrSfuQLsBlUwvQD_BN-S0mgEjp/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1HnNEbbkWHJZp_rNV6Dq-e1bwtqHD9tuC/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1HnNEbbkWHJZp_rNV6Dq-e1bwtqHD9tuC/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1Hl7_68G8Deonsvxg0UjGeYPBEEOLcCWL/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1Hl7_68G8Deonsvxg0UjGeYPBEEOLcCWL/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1Hg4c4CbzL5umij1gHc2OaAoctC0i-XOk/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1Hg4c4CbzL5umij1gHc2OaAoctC0i-XOk/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1Hu8FhRtXjY8fKSdymAQUj33JBcLbRdQk/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1Hu8FhRtXjY8fKSdymAQUj33JBcLbRdQk/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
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
                crossAxisAlignment:
                    CrossAxisAlignment.center, // Alinha o conteúdo à esquerda
                children: [
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1HfN9tzh2pixIFdTdRlj2RG27AF6B6pdx/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1HfN9tzh2pixIFdTdRlj2RG27AF6B6pdx/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1HTWJbkRhSjqoVAPOrkcI7yvznQsB246r/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1HTWJbkRhSjqoVAPOrkcI7yvznQsB246r/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1HHIk-c3jYBXGSjQ0Z1vNbGLQQPtDq7HF/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1HHIk-c3jYBXGSjQ0Z1vNbGLQQPtDq7HF/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1H8dX7gbKBJwawucgiB568k_Vn44PlV1u/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1H8dX7gbKBJwawucgiB568k_Vn44PlV1u/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1H1SqwDp6pLDDp8h9nc5kw0jqk6cEtuFd/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1H1SqwDp6pLDDp8h9nc5kw0jqk6cEtuFd/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1GzNPOig4rbs_oTTqWwYDK_uDbTngXKLF/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1GzNPOig4rbs_oTTqWwYDK_uDbTngXKLF/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'http://www.uel.br/graduacao/odontologia/portal/pages/arquivos/TCC2021/Gabriella%20Hretciuk%20dos%20Santos.pdf',
                    ),
                    child: const Text(
                      '• http://www.uel.br/graduacao/odontologia/portal/pages/arquivos/TCC2021/Gabriella%20Hretciuk%20dos%20Santos.pdf',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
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

    Widget _buildPage4(BuildContext context) {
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
                crossAxisAlignment:
                    CrossAxisAlignment.center, // Alinha o conteúdo à esquerda
                children: [
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'http://www.uel.br/graduacao/odontologia/portal/pages/arquivos/TCC2021/Gabriella%20Hretciuk%20dos%20Santos.pdf',
                    ),
                    child: const Text(
                      '• http://www.uel.br/graduacao/odontologia/portal/pages/arquivos/TCC2021/Gabriella%20Hretciuk%20dos%20Santos.pdf',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'file:///home/chronos/u-71e47c3e279aeb8ad071501e0ddc8a107dab5767/MyFiles/Downloads/mcrar,+Archi+v7+n5+1+-+2018.pdf',
                    ),
                    child: const Text(
                      '• file:///home/chronos/u-71e47c3e279aeb8ad071501e0ddc8a107dab5767/MyFiles/Downloads/mcrar,+Archi+v7+n5+1+-+2018.pdf',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'file:///home/chronos/u-71e47c3e279aeb8ad071501e0ddc8a107dab5767/MyFiles/Downloads/671-Texto%20Principal-3579-3-10-20121210.pdf',
                    ),
                    child: const Text(
                      '• file:///home/chronos/u-71e47c3e279aeb8ad071501e0ddc8a107dab5767/MyFiles/Downloads/671-Texto%20Principal-3579-3-10-20121210.pdf',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'http://revodonto.bvsalud.org/scielo.php?script=sci_arttext&pid=S1984-56852011000100019',
                    ),
                    child: const Text(
                      '• http://revodonto.bvsalud.org/scielo.php?script=sci_arttext&pid=S1984-56852011000100019',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'http://revodonto.bvsalud.org/scielo.php?script=sci_arttext&pid=S0004-52762014000300003',
                    ),
                    child: const Text(
                      '• http://revodonto.bvsalud.org/scielo.php?script=sci_arttext&pid=S0004-52762014000300003',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://bvsms.saude.gov.br/bvs/publicacoes/diretriz_pratica_odontologica_aps_traumatismo.pdf',
                    ),
                    child: const Text(
                      '• https://bvsms.saude.gov.br/bvs/publicacoes/diretriz_pratica_odontologica_aps_traumatismo.pdf',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'http://revodonto.bvsalud.org/pdf/rsbo/v8n1/a19v8n1.pdf',
                    ),
                    child: const Text(
                      '• http://revodonto.bvsalud.org/pdf/rsbo/v8n1/a19v8n1.pdf',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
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

      Widget _buildPage5(BuildContext context) {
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
                crossAxisAlignment:
                    CrossAxisAlignment.center, // Alinha o conteúdo à esquerda
                children: [
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://repositorio.unesp.br/server/api/core/bitstreams/5d4dc8a4-da08-409f-930a-83dbd733c76b/content',
                    ),
                    child: const Text(
                      '• https://repositorio.unesp.br/server/api/core/bitstreams/5d4dc8a4-da08-409f-930a-83dbd733c76b/content',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'http://revodonto.bvsalud.org/scielo.php?script=sci_arttext&pid=S1808-52102015000300008',
                    ),
                    child: const Text(
                      '• http://revodonto.bvsalud.org/scielo.php?script=sci_arttext&pid=S1808-52102015000300008',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                                    const SizedBox(height: 5),
                  GestureDetector(
                    onTap: () => _openFile(
                      'https://drive.google.com/file/d/1Gbffi439b_SirUolZGIdauurhLixi4r7/view?usp=sharing',
                    ),
                    child: const Text(
                      '• https://drive.google.com/file/d/1Gbffi439b_SirUolZGIdauurhLixi4r7/view?usp=sharing',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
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
