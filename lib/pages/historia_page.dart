import 'package:flutter/material.dart';

import '../app_shared.dart';
import 'pagina_detalhes.dart';
/// Carrega a história do JSON e mostra o texto no layout de detalhes.
class HistoriaPage extends StatelessWidget {
  const HistoriaPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Espera o conteúdo do JSON sem bloquear a tela inteira.
    return FutureBuilder<ConteudoApp>(
      future: carregarConteudo(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          // Quando os dados chegam, usa apenas a seção de história.
          final historia = snapshot.data!.historia;
          return PaginaDetalhes(
            titulo: historia.titulo,
            imagem: historia.imagem,
            texto: historia.texto,
            paragrafos: historia.paragrafos,
            itens: historia.itens,
            figuras: historia.figuras,
            mostrarImagemPrincipal: false,
          );
        }

        // Enquanto carrega ou se houver erro, mostra uma tela simples com o estado.
        return Scaffold(
          backgroundColor: roxoClaro,
          appBar: AppBar(
            backgroundColor: roxoEscuro,
            centerTitle: true,
            title: const Text(
              'História',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          body: Center(
            // Mostra a mensagem de erro ou, enquanto isso, um indicador de espera.
            child: snapshot.hasError
                ? const Text('Não foi possível carregar a história.')
                : const CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}
