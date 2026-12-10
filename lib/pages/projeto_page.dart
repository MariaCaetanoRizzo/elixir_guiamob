import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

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
            conteudoInicial: VideoProjeto(
              urlInicial: projeto.videoYoutube ?? '',
            ),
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

class VideoProjeto extends StatefulWidget {
  const VideoProjeto({super.key, required this.urlInicial});

  final String urlInicial;

  @override
  State<VideoProjeto> createState() => _VideoProjetoState();
}

class _VideoProjetoState extends State<VideoProjeto> {
  late final TextEditingController _urlController;
  YoutubePlayerController? _playerController;
  String? _erro;

  @override
  void initState() {
    super.initState();
    _urlController = TextEditingController(text: widget.urlInicial);
    final videoId = _extrairIdVideo(widget.urlInicial);
    if (videoId == null || !_ehIdValido(videoId)) {
      _erro = 'Informe um link válido de vídeo do YouTube.';
    } else {
      _playerController = _criarPlayer(videoId);
    }
  }

  bool _ehIdValido(String videoId) =>
      RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(videoId);

  YoutubePlayerController _criarPlayer(String videoId) {
    return YoutubePlayerController.fromVideoId(
      videoId: videoId,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
      ),
    );
  }

  String? _extrairIdVideo(String valor) {
    final entrada = valor.trim();
    if (_ehIdValido(entrada)) {
      return entrada;
    }

    final uri = Uri.tryParse(entrada);
    if (uri == null) return null;

    final host = uri.host.toLowerCase();
    if (host == 'youtu.be') {
      return uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
    }

    if (host == 'youtube.com' ||
        host == 'www.youtube.com' ||
        host == 'm.youtube.com') {
      if (uri.path == '/watch') return uri.queryParameters['v'];
      if (uri.pathSegments.length >= 2 &&
          const {'embed', 'shorts', 'live'}.contains(uri.pathSegments.first)) {
        return uri.pathSegments[1];
      }
    }

    return null;
  }

  void _carregarVideo() {
    final videoId = _extrairIdVideo(_urlController.text);
    if (videoId == null || !_ehIdValido(videoId)) {
      setState(() => _erro = 'Informe um link válido de vídeo do YouTube.');
      return;
    }

    final player = _playerController;
    if (player == null) {
      _playerController = _criarPlayer(videoId);
    } else {
      player.loadVideoById(videoId: videoId);
    }
    setState(() => _erro = null);
  }

  @override
  void dispose() {
    _urlController.dispose();
    _playerController?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF0E7F5),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: roxoElixir.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Vídeo do projeto',
            style: TextStyle(
              fontFamily: 'Redact',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: roxoEscuro,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Assista à apresentação ou informe outro link do YouTube.',
            style: TextStyle(color: roxoEscuro.withValues(alpha: 0.7)),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlController,
            keyboardType: TextInputType.url,
            decoration: InputDecoration(
              labelText: 'Link do YouTube',
              hintText: 'https://youtu.be/...',
              errorText: _erro,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              suffixIcon: IconButton(
                tooltip: 'Carregar vídeo',
                onPressed: _carregarVideo,
                icon: const Icon(Icons.play_arrow_rounded),
              ),
            ),
            onSubmitted: (_) => _carregarVideo(),
          ),
          const SizedBox(height: 14),
          if (_playerController case final player?)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: YoutubePlayer(controller: player, aspectRatio: 16 / 9),
            ),
        ],
      ),
    );
  }
}
