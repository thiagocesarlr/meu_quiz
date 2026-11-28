import 'dart:io';
import 'dart:convert';

import 'pergunta.dart';

/// Pede o nome e repete até o jogador digitar algo.
String lerNome() {
  while (true) {
    stdout.write('Qual é o seu nome? ');
    String? nome = stdin.readLineSync(encoding: utf8);

    if (nome == null || nome.trim().isEmpty) {
      print('Você precisa digitar um nome. Tente de novo.');
    } else {
      return nome.trim();
    }
  }
}

/// Mostra o enunciado e as 4 alternativas de uma pergunta.
void mostrarPergunta(Pergunta pergunta, int numero, int total) {
  List<String> letras = ['A', 'B', 'C', 'D'];

  print('\n--- Pergunta $numero de $total ---');
  print(pergunta.enunciado);

  for (int i = 0; i < pergunta.alternativas.length; i++) {
    print('${letras[i]}) ${pergunta.alternativas[i]}');
  }
}

/// Lê a resposta do jogador e só aceita A, B, C ou D (maiúscula ou minúscula).
/// Se digitar algo inválido ou apertar Enter vazio, pergunta de novo.
String lerResposta() {
  while (true) {
    stdout.write('Sua resposta (A, B, C ou D): ');
    String? entrada = stdin.readLineSync();

    // Enter sem digitar nada (ou entrada nula)
    if (entrada == null || entrada.trim().isEmpty) {
      print('Você não digitou nada. Tente de novo.');
      continue; // volta para o início do while
    }

    // Converte para maiúscula para aceitar "a" e "A"
    String letra = entrada.trim().toUpperCase();

    if (letra == 'A' || letra == 'B' || letra == 'C' || letra == 'D') {
      return letra;
    } else {
      print('Opção inválida! Digite apenas A, B, C ou D.');
    }
  }
}

/// Devolve uma mensagem final de acordo com o desempenho.
String mensagemFinal(int acertos, int total) {
  double percentual = acertos / total * 100;

  if (percentual == 100) {
    return 'Perfeito! Você é um(a) verdadeiro(a) conhecedor(a) do Maranhão!';
  } else if (percentual >= 70) {
    return 'Muito bem! Você conhece bastante sobre o Maranhão.';
  } else if (percentual >= 40) {
    return 'Bom esforço! Dá para melhorar, tente de novo.';
  } else {
    return 'Que tal estudar mais sobre o Maranhão e jogar outra vez?';
  }
}
