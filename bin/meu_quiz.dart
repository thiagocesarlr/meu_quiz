import 'package:meu_quiz/funcoes.dart';
import 'package:meu_quiz/pergunta.dart';
import 'package:meu_quiz/perguntas.dart';

void main() {
  print('=====================================');
  print('     QUIZ DA CULTURA MARANHENSE      ');
  print('=====================================');
  print('Bem-vindo(a) ao jogo de perguntas e respostas!\n');

  String nome = lerNome();
  print('\nOlá, $nome! Vamos começar?');

  int acertos = 0;
  int total = listaPerguntas.length;

  // Percorre a lista, uma pergunta por vez
  for (int i = 0; i < total; i++) {
    Pergunta pergunta = listaPerguntas[i];

    mostrarPergunta(pergunta, i + 1, total);
    String resposta = lerResposta();

    if (resposta == pergunta.letraCorreta) {
      print('Correto, $nome! Você acertou!');
      acertos++;
    } else {
      print(
        'Errou! A alternativa correta era '
        '${pergunta.letraCorreta}) ${pergunta.textoCorreto}',
      );
    }
  }

  print('\n=====================================');
  print('Fim de jogo, $nome!');
  print('Pontuação final: $acertos de $total perguntas corretas.');
  print(mensagemFinal(acertos, total));
  print('=====================================');
}
