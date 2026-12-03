import 'package:flutter/material.dart';

import '../app_shared.dart';
/// Carrega o elenco e apresenta cada personagem em um cartão rolável.
class PersonagensPage extends StatefulWidget {
  const PersonagensPage({super.key});

  @override
  State<PersonagensPage> createState() => _PersonagensPageState();
}

class _PersonagensPageState extends State<PersonagensPage> {
  // Inicia a leitura uma vez e reutiliza o resultado durante a vida desta tela.
  final Future<List<Personagem>> _personagensFuture = carregarPersonagens();

  @override
  Widget build(BuildContext context) {
    // Fundo claro e área central limitam a largura da página em telas grandes.
    return Container(
      color: roxoClaro,
      child: Center(
        child: SizedBox(
          width: 450,
          // Scaffold fornece a barra superior e o espaço para a lista.
          child: Scaffold(
            backgroundColor: roxoClaro,
            appBar: AppBar(
              backgroundColor: roxoEscuro,
              centerTitle: true,
              foregroundColor: Colors.white,
              title: const Text('Personagens'),
            ),
            // A lista só é criada depois que os dados do elenco forem carregados.
            body: FutureBuilder<List<Personagem>>(
              future: _personagensFuture,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  // Avisa se o arquivo do elenco não puder ser aberto.
                  return const Center(
                    child: Text('Não foi possível carregar os personagens.'),
                  );
                }
                if (!snapshot.hasData) {
                  // Mostra que o aplicativo ainda está lendo o arquivo.
                  return const Center(child: CircularProgressIndicator());
                }

                // ListView permite rolar pela lista quando há muitos personagens.
                final personagens = snapshot.data!;
                return ListView(
                  padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 18),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: roxoClaro,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.groups_rounded,
                              color: roxoElixir,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Elenco',
                                  style: TextStyle(
                                    fontFamily: 'Redact',
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: roxoEscuro,
                                  ),
                                ),
                                Text(
                                  '${personagens.length} personagens da história',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: roxoEscuro.withValues(alpha: 0.62),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Cria um cartão para cada personagem recebido do JSON.
                    for (final personagem in personagens)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: roxoElixir.withValues(alpha: 0.09),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: roxoEscuro.withValues(alpha: 0.06),
                              blurRadius: 14,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                // Mantém o retrato dentro de uma área com tamanho fixo.
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: SizedBox(
                                    width: 92,
                                    height: 104,
                                    child: construirCardImagem(
                                      imagemSpritePersonagem(personagem),
                                      width: 92,
                                      height: 104,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                // Expanded usa o espaço restante para os textos do cartão.
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        personagem.nome,
                                        style: const TextStyle(
                                          fontFamily: 'Redact',
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: roxoEscuro,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        personagem.descricao,
                                        style: TextStyle(
                                          fontSize: 13,
                                          height: 1.4,
                                          color: roxoEscuro.withValues(
                                            alpha: 0.76,
                                          ),
                                        ),
                                        textAlign: TextAlign.justify,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ExpansionTile(
                              tilePadding: EdgeInsets.zero,
                              childrenPadding: const EdgeInsets.only(
                                top: 4,
                                bottom: 8,
                              ),
                              leading: const Icon(
                                Icons.person_search_rounded,
                                color: roxoElixir,
                              ),
                              title: const Text(
                                'Saber mais sobre o personagem',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: roxoEscuro,
                                ),
                              ),
                              subtitle: const Text(
                                'Descrição completa e imagem do personagem',
                              ),
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      personagem.descricaoDetalhada,
                                      style: TextStyle(
                                        fontSize: 14,
                                        height: 1.5,
                                        color: roxoEscuro.withValues(
                                          alpha: 0.82,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: construirCardImagem(
                                        imagemRenderPersonagem(personagem),
                                        height: 210,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
