import 'package:flutter/material.dart';

import '../app_shared.dart';
/// Apresenta os integrantes da equipe, suas fotos e suas responsabilidades.
class EquipePage extends StatelessWidget {
  const EquipePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Cada registro reúne o nome, a descrição e o caminho da foto de um integrante.
    const membros = [
      (
        nome: 'Rihan de Jesus',
        descricao: 'Líder do grupo de TCC, desenvolvedor da Unity e artista.',
        imagem: 'img/rihan.jpeg',
      ),
      (
        nome: 'Vinicius Abdala',
        descricao: 'Vice-líder, desenvolvedor Unity e back-end.',
        imagem: 'img/Abdala.jpeg',
      ),
      (
        nome: 'Gabriel Coutinho',
        descricao: 'Modelador 3D.',
        imagem: 'img/coutinho.jpeg',
      ),
      (
        nome: 'Maria Caetano Rizzo',
        descricao: 'Desenvolvedora mobile e desenvolvedora de personagem.',
        imagem: 'img/maria.jpeg',
      ),
      (
        nome: 'Arthur Paixão',
        descricao: 'Roteirista e desenvolvedor da parte da documentação.',
        imagem: 'img/arthur.jpeg',
      ),
    ];

    // Centraliza a página e mantém a mesma largura usada nas outras telas.
    return Container(
      color: roxoClaro,
      child: Center(
        child: SizedBox(
          width: 450,
          // Scaffold organiza o título da página e a lista de integrantes.
          child: Scaffold(
            backgroundColor: roxoClaro,
            appBar: AppBar(
              backgroundColor: roxoEscuro,
              centerTitle: true,
              title: const Text(
                'Equipe de desenvolvimento',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              foregroundColor: Colors.white,
            ),
            // A lista inteira pode rolar, incluindo o botão de voltar no final.
            body: ListView(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'img/grupoFormal.jpeg',
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: roxoElixir.withValues(alpha: 0.09),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: roxoClaro,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.handshake_rounded,
                          color: roxoElixir,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'As pessoas por trás do projeto',
                          style: TextStyle(
                            fontFamily: 'Redact',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: roxoEscuro,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Desenha um cartão para cada integrante da equipe.
                for (final membro in membros)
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
                    // Coloca a foto de um lado e as informações do outro.
                    child: Row(
                      children: [
                        // Arredonda a foto e informa o nome para acessibilidade.
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            membro.imagem,
                            width: 92,
                            height: 104,
                            fit: BoxFit.cover,
                            semanticLabel: membro.nome,
                            errorBuilder: (context, error, stackTrace) =>
                                construirCardImagem(
                                  '',
                                  width: 92,
                                  height: 104,
                                  fit: BoxFit.cover,
                                ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        // Usa o espaço restante para mostrar nome e responsabilidade.
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                membro.nome,
                                style: const TextStyle(
                                  fontFamily: 'Redact',
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: roxoEscuro,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                membro.descricao,
                                style: TextStyle(
                                  fontSize: 13,
                                  height: 1.4,
                                  color: roxoEscuro.withValues(alpha: 0.76),
                                ),
                                // Mantém os parágrafos alinhados nas telas estreitas.
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 4),
                // Fecha a tela e retorna à página que estava aberta antes.
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Voltar para a página inicial'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: roxoBotao,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
