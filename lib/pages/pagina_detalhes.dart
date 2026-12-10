import 'package:flutter/material.dart';

import '../app_shared.dart';

/// Monta a estrutura visual compartilhada pelas páginas de conteúdo.
/// Recebe título, imagem, texto e destaques; a lista de destaques pode estar vazia.
class PaginaDetalhes extends StatelessWidget {
  final String titulo;
  final String imagem;
  final String texto;
  final List<String>? paragrafos;
  final List<String> itens;
  final List<FiguraConteudo> figuras;
  final bool mostrarImagemPrincipal;
  final Widget? conteudoInicial;
  final String? imagemComplementar;
  final String? tituloImagemComplementar;
  final String? descricaoComplementar;

  const PaginaDetalhes({
    super.key,
    required this.titulo,
    required this.imagem,
    required this.texto,
    required this.itens,
    this.paragrafos,
    this.figuras = const [],
    this.mostrarImagemPrincipal = true,
    this.conteudoInicial,
    this.imagemComplementar,
    this.tituloImagemComplementar,
    this.descricaoComplementar,
  });

  bool _ehTituloDeSecao(String texto) {
    return RegExp(r'^\d+(\.\d+)*\.?\s+[A-ZÁÉÍÓÚÂÊÔÃÕÇ]').hasMatch(texto);
  }

  Widget _construirFigura(FiguraConteudo figura) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 22),
        Text(
          figura.titulo,
          style: const TextStyle(
            fontSize: 13,
            height: 1.4,
            fontWeight: FontWeight.w700,
            color: roxoEscuro,
          ),
          textAlign: TextAlign.justify,
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset(
            figura.imagem,
            width: double.infinity,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox.shrink(),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          figura.fonte,
          style: TextStyle(
            fontSize: 12,
            color: roxoEscuro.withValues(alpha: 0.62),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Centraliza o conteúdo e limita a largura para facilitar a leitura.
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF20102B), Color(0xFFE9DCF2)],
        ),
      ),
      child: Center(
        child: SizedBox(
          width: 450,
          // Scaffold separa a barra com o título do conteúdo rolável.
          child: Scaffold(
            backgroundColor: const Color(0xFFF7F5F9),
            // A barra superior repete o nome da página que está sendo exibida.
            appBar: AppBar(
              backgroundColor: roxoEscuro,
              centerTitle: true,
              title: Text(
                titulo,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              foregroundColor: Colors.white,
            ),
            // Permite rolar até o fim quando o texto da página é comprido.
            body: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 30),
              child: Column(
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (mostrarImagemPrincipal)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: SizedBox(
                              height: 250,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.asset(
                                    imagem,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Container(color: roxoEscuro),
                                  ),
                                  const DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Color(0x10000000),
                                          Color(0xD91B0D27),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 22,
                                    right: 22,
                                    bottom: 20,
                                    child: Text(
                                      titulo,
                                      style: const TextStyle(
                                        fontFamily: 'Redact',
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [roxoEscuro, roxoElixir],
                              ),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.auto_stories_rounded,
                                  color: Colors.white,
                                  size: 30,
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    titulo,
                                    style: const TextStyle(
                                      fontFamily: 'Redact',
                                      fontSize: 25,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 18),
                        if (conteudoInicial != null) ...[
                          conteudoInicial!,
                          const SizedBox(height: 18),
                        ],
                        Container(
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: roxoElixir.withValues(alpha: 0.08),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: roxoEscuro.withValues(alpha: 0.06),
                                blurRadius: 18,
                                offset: const Offset(0, 7),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (paragrafos == null)
                                Text(
                                  texto,
                                  style: TextStyle(
                                    fontSize: 15,
                                    height: 1.65,
                                    color: roxoEscuro.withValues(alpha: 0.86),
                                  ),
                                  textAlign: TextAlign.justify,
                                )
                              else
                                for (
                                  var indice = 0;
                                  indice < paragrafos!.length;
                                  indice++
                                ) ...[
                                  Text(
                                    paragrafos![indice],
                                    style: TextStyle(
                                      fontFamily:
                                          _ehTituloDeSecao(paragrafos![indice])
                                          ? 'Redact'
                                          : null,
                                      fontSize:
                                          _ehTituloDeSecao(paragrafos![indice])
                                          ? 17
                                          : 15,
                                      fontWeight:
                                          _ehTituloDeSecao(paragrafos![indice])
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                      height: 1.65,
                                      color: roxoEscuro.withValues(alpha: 0.86),
                                    ),
                                    textAlign: TextAlign.justify,
                                  ),
                                  for (final figura in figuras.where(
                                    (figura) => figura.aposParagrafo == indice,
                                  ))
                                    _construirFigura(figura),
                                  if (indice < paragrafos!.length - 1)
                                    const SizedBox(height: 18),
                                ],
                              if (paragrafos == null)
                                for (final figura in figuras)
                                  _construirFigura(figura)
                              else
                                for (final figura in figuras.where(
                                  (figura) => figura.aposParagrafo < 0,
                                ))
                                  _construirFigura(figura),
                              if (imagemComplementar != null) ...[
                                const SizedBox(height: 22),
                                Text(
                                  tituloImagemComplementar ?? 'Logo da Elixir',
                                  style: TextStyle(
                                    fontFamily: 'Redact',
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: roxoEscuro,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    color: roxoEscuro,
                                    width: double.infinity,
                                    height: 170,
                                    padding: const EdgeInsets.all(12),
                                    child: Image.asset(
                                      imagemComplementar!,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                                if (descricaoComplementar != null) ...[
                                  const SizedBox(height: 12),
                                  Text(
                                    descricaoComplementar!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      height: 1.5,
                                      color: roxoEscuro,
                                    ),
                                  ),
                                ],
                              ],
                              const SizedBox(height: 22),
                              // Cria uma linha com estrela para cada destaque, se houver algum.
                              ...itens.map(
                                (item) => Padding(
                                  padding: const EdgeInsets.only(bottom: 14),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          item,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            height: 1.4,
                                            color: roxoEscuro,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Volta para a página anterior quando o usuário toca no botão.
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(Icons.arrow_back),
                                  label: const Text(
                                    'Voltar para a página inicial',
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: roxoElixir,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ],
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
      ),
    );
  }
}
