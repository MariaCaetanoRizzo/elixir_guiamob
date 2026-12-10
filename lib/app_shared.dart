import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Guarda as informações de um personagem lidas do arquivo do elenco.
/// A tela usa este modelo para mostrar nome, descrição e imagem sem acessar o JSON diretamente.
class Personagem {
  const Personagem({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.descricaoDetalhada,
    required this.principal,
    required this.imagem,
  });

  final int id; // Número que diferencia este personagem dos demais.
  final String nome; // Nome mostrado no carrossel e na lista do elenco.
  final String descricao; // Texto que explica quem é o personagem.
  final String descricaoDetalhada; // Texto completo exibido em "Saber mais".
  final bool principal; // Informa se ele faz parte do grupo principal.
  final String imagem; // Caminho de uma imagem do app ou endereço da internet.

  /// Lê os campos de um personagem no JSON e cria um objeto Personagem.
  factory Personagem.fromJson(Map<String, dynamic> json) {
    return Personagem(
      id: json['id'] as int,
      nome: json['nome'] as String,
      descricao: json['descricao'] as String,
      descricaoDetalhada:
          json['descricaoDetalhada'] as String? ?? json['descricao'] as String,
      principal: json['principal'] as bool,
      imagem: json['imagem'] as String? ?? '',
    );
  }
}

// Guarda a leitura do elenco para que as telas compartilhem o mesmo resultado.
Future<List<Personagem>>? _personagensEmCarregamento;

/// Lê o arquivo do elenco, transforma os registros em Personagem e usa até 16.
/// A leitura fica guardada para não abrir o mesmo arquivo várias vezes.
Future<List<Personagem>> carregarPersonagens() {
  return _personagensEmCarregamento ??= rootBundle
      .loadString('json/arquivo.json')
      .then((conteudo) {
        // O JSON chega como dados genéricos; aqui cada registro vira um Personagem.
        final dados = jsonDecode(conteudo) as List<dynamic>;
        return dados
            .map((item) => Personagem.fromJson(item as Map<String, dynamic>))
            .take(16)
            .toList();
      });
}

const Map<int, String> _spritesPersonagens = {
  1: 'img/personagens/carlos.jpeg',
  2: 'img/personagens/ryta.jpeg',
  3: 'img/personagens/olga.png',
  4: 'img/personagens/rafael.png',
  5: 'img/personagens/Neuza.png',
  6: 'img/personagens/fortunato.PNG',
  7: 'img/personagens/Joao.PNG',
  8: 'img/personagens/iris.png',
  9: 'img/personagens/letycya.PNG',
  10: 'img/personagens/caio.PNG',
  11: 'img/personagens/clarice.PNG',
  12: 'img/personagens/Enzo (2).PNG',
  13: 'img/personagens/slvya.PNG',
  15: 'img/personagens/michael.PNG',
  16: 'img/personagens/CharlotteN.PNG',
};

const Map<int, String> _rendersPersonagens = {
  1: 'img/rendersEucaliptos/CarlosRender.png',
  2: 'img/rendersEucaliptos/RitaRender.png',
  3: 'img/rendersEucaliptos/OlgaRender.png',
  4: 'img/rendersEucaliptos/RafaelRender.png',
  5: 'img/rendersEucaliptos/NeuzaRender.png',
  6: 'img/rendersEucaliptos/FortunadoRender.png',
  7: 'img/rendersEucaliptos/JoaoRender.png',
  8: 'img/rendersEucaliptos/IrisRender.png',
  9: 'img/rendersEucaliptos/LeticiaRender.png',
  10: 'img/rendersEucaliptos/CaioRender.png',
  11: 'img/rendersEucaliptos/ClariceRender.png',
  12: 'img/rendersEucaliptos/EnzoRender.png',
  13: 'img/rendersEucaliptos/SilviaRender.png',
  15: 'img/rendersEucaliptos/MichaelRender.png',
  16: 'img/rendersEucaliptos/CharlotteRender.png',
};

String imagemSpritePersonagem(Personagem personagem) =>
    _spritesPersonagens[personagem.id] ??
    _rendersPersonagens[personagem.id] ??
    personagem.imagem;

String imagemRenderPersonagem(Personagem personagem) =>
    _rendersPersonagens[personagem.id] ?? personagem.imagem;

/// Reúne os textos e a imagem que uma página precisa para ser montada.
class ConteudoPagina {
  const ConteudoPagina({
    required this.titulo,
    required this.imagem,
    required this.paragrafos,
    required this.itens,
    this.figuras = const [],
    this.videoYoutube,
    this.imagemComplementar,
    this.descricaoComplementar,
  });

  final String titulo; // Texto que aparece no topo e no conteúdo da página.
  final String imagem; // Imagem principal mostrada antes do texto.
  final String? imagemComplementar;
  final String? descricaoComplementar;
  final List<String>
  paragrafos; // Partes do texto, separadas para facilitar a leitura.
  final List<String> itens; // Lista opcional de destaques abaixo do texto.
  final List<FiguraConteudo>
  figuras; // Imagens identificadas por legenda e fonte.
  final String? videoYoutube;

  // Junta os parágrafos com uma linha em branco entre eles.
  String get texto => paragrafos.join('\n\n');

  /// Lê a seção de uma página no JSON e cria os dados que a tela vai exibir.
  factory ConteudoPagina.fromJson(Map<String, dynamic> json) {
    return ConteudoPagina(
      titulo: json['titulo'] as String,
      imagem: json['imagem'] as String,
      paragrafos: List<String>.from(json['paragrafos'] as List<dynamic>),
      itens: List<String>.from(json['itens'] as List<dynamic>? ?? const []),
      figuras: (json['figuras'] as List<dynamic>? ?? const [])
          .map((item) => FiguraConteudo.fromJson(item as Map<String, dynamic>))
          .toList(),
      videoYoutube: json['videoYoutube'] as String?,
      imagemComplementar: json['imagemComplementar'] as String?,
      descricaoComplementar: json['descricaoComplementar'] as String?,
    );
  }
}

/// Representa uma imagem de apoio com identificação e fonte para a página.
class FiguraConteudo {
  const FiguraConteudo({
    required this.titulo,
    required this.imagem,
    required this.fonte,
    this.aposParagrafo = -1,
  });

  final String titulo;
  final String imagem;
  final String fonte;
  final int aposParagrafo;

  factory FiguraConteudo.fromJson(Map<String, dynamic> json) {
    return FiguraConteudo(
      titulo: json['titulo'] as String,
      imagem: json['imagem'] as String,
      fonte: json['fonte'] as String,
      aposParagrafo: json['aposParagrafo'] as int? ?? -1,
    );
  }
}

/// Agrupa os dados das duas páginas que usam conteúdo do arquivo projeto.json.
class ConteudoApp {
  const ConteudoApp({required this.historia, required this.projeto});

  final ConteudoPagina historia;
  final ConteudoPagina projeto;

  /// Cria cada página a partir da seção com o mesmo nome no JSON.
  factory ConteudoApp.fromJson(Map<String, dynamic> json) {
    return ConteudoApp(
      historia: ConteudoPagina.fromJson(
        json['historia'] as Map<String, dynamic>,
      ),
      projeto: ConteudoPagina.fromJson(json['projeto'] as Map<String, dynamic>),
    );
  }
}

// Mantém uma única leitura de projeto.json para História e Projeto.
Future<ConteudoApp>? _conteudoEmCarregamento;

/// Abre projeto.json e converte os dados para o modelo usado pelas telas.
/// O Future guardado permite que as três páginas reutilizem a mesma leitura.
Future<ConteudoApp> carregarConteudo() {
  return _conteudoEmCarregamento ??= rootBundle
      .loadString('json/projeto.json')
      .then((conteudo) {
        final dados = jsonDecode(conteudo) as Map<String, dynamic>;
        return ConteudoApp.fromJson(dados);
      });
}

// Cores reaproveitadas nas telas para manter o visual do app consistente.
const roxoElixir = Color(0xFF6A1B9A);
const roxoBotao = Color(0xFF9B59B6);
const roxoEscuro = Color(0xFF35104F);
const roxoClaro = Color(0xFFF3E8FA);

/// Mostra uma imagem da internet ou dos arquivos do aplicativo.
/// Se o caminho estiver vazio ou a imagem não abrir, mostra o logotipo no lugar.
/// Este widget é usado em mais de uma tela para manter o mesmo tamanho e acabamento.
Widget construirCardImagem(
  String? path, {
  double width = double.infinity,
  double height = 200,
  BoxFit fit = BoxFit.contain,
}) {
  // Se o caminho começa com http, a imagem vem da internet.
  final imagemValida =
      path != null &&
      path.trim().isNotEmpty &&
      (path.startsWith('http://') || path.startsWith('https://'));
  // Um caminho preenchido que não é uma URL será tratado como imagem local do app.
  final assetValido = path != null && path.trim().isNotEmpty;

  // O Container cria sombra em volta da imagem para destacá-la do fundo.
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20.0),
      boxShadow: [
        BoxShadow(
          color: roxoEscuro.withValues(alpha: 0.15),
          spreadRadius: 1,
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    // ClipRRect corta a imagem para que ela respeite os cantos arredondados.
    child: ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: imagemValida
          // Image.network abre imagens que estão em um endereço da internet.
          ? Image.network(
              path,
              width: width,
              height: height,
              fit: fit,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                // Enquanto a imagem baixa, o logotipo evita deixar o espaço vazio.
                return Image.asset(
                  'img/logoelixir.png',
                  width: width,
                  height: height,
                  fit: BoxFit.contain,
                );
              },
              // Se o endereço remoto falhar, usa o logotipo como imagem alternativa.
              errorBuilder: (context, error, stackTrace) => Image.asset(
                'img/logoelixir.png',
                width: width,
                height: height,
                fit: BoxFit.contain,
              ),
            )
          : assetValido
          // Image.asset abre uma imagem que foi incluída nos arquivos do aplicativo.
          ? Image.asset(
              path,
              width: width,
              height: height,
              fit: fit,
              // Se o caminho local não existir, mostra o logotipo no lugar.
              errorBuilder: (context, error, stackTrace) => Image.asset(
                'img/logoelixir.png',
                width: width,
                height: height,
                fit: BoxFit.contain,
              ),
            )
          : Image.asset(
              // Quando não há caminho informado, o logotipo é a imagem padrão.
              'img/logoelixir.png',
              width: width,
              height: height,
              fit: BoxFit.contain,
            ),
    ),
  );
}
