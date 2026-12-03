import 'package:flutter/material.dart';

import '../app_shared.dart';
import 'pagina_detalhes.dart';

/// Carrega os dados do projeto e mostra sua apresentação no layout de detalhes.
class ProjetoPage extends StatelessWidget {
  const ProjetoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Espera o conteúdo do JSON e atualiza a tela quando ele estiver disponível.
    return FutureBuilder<ConteudoApp>(
      future: carregarConteudo(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          // Usa apenas a seção de projeto, sem misturar os textos das outras páginas.
          final projeto = snapshot.data!.projeto;
          return PaginaDetalhes(
            titulo: projeto.titulo,
            imagem: projeto.imagem,
            texto: projeto.texto,
            paragrafos: projeto.paragrafos,
            itens: projeto.itens,
            figuras: projeto.figuras,
          );
        }

        // Enquanto espera, mantém o título da página visível e informa o estado.
        return Scaffold(
          backgroundColor: roxoClaro,
          appBar: AppBar(
            backgroundColor: roxoEscuro,
            centerTitle: true,
            title: const Text(
              'Projeto',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          body: Center(
            // Exibe uma mensagem se falhar ou um indicador enquanto ainda carrega.
            child: snapshot.hasError
                ? const Text('Não foi possível carregar o conteúdo do projeto.')
                : const CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}
