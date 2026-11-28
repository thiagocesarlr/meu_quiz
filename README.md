# Quiz da Cultura Maranhense

Jogo de perguntas e respostas para o terminal, feito em **Dart**.

## Identificação

- **Projeto:** Desafio 2 — Fazendo meu Quiz com Dart
- **Integrante:** Thiago César (desenvolvimento individual)
- **Trilha:** Desenvolvimento Mobile — Programa Trilha Inova Maranhão

## Apresentação do quiz

O quiz testa os conhecimentos do jogador sobre a **cultura, a geografia e a história do Maranhão**. O jogo pergunta o nome do jogador, apresenta 6 perguntas de múltipla escolha (A, B, C e D), diz se cada resposta está certa ou errada e, no final, mostra a pontuação e uma mensagem de acordo com o desempenho.

### Exemplo de pergunta

```
--- Pergunta 2 de 6 ---
Qual é a única capital brasileira fundada por franceses?
A) Belém
B) Salvador
C) São Luís
D) Recife
Sua resposta (A, B, C ou D): c
Correto, Thiago! Você acertou!
```

## Como executar

Pré-requisito: ter o [Dart SDK](https://dart.dev/get-dart) instalado.

```bash
git clone https://github.com/thiagocesarlr/meu_quiz.git
cd meu_quiz
dart run
```

Se os acentos aparecerem errados no PowerShell, rode `chcp 65001` antes do `dart run`.

## Estrutura do projeto

```
meu_quiz/
├── bin/
│   └── meu_quiz.dart     # programa principal (fluxo do jogo)
├── lib/
│   ├── pergunta.dart     # classe Pergunta
│   ├── perguntas.dart    # lista com as perguntas
│   └── funcoes.dart      # leitura, validação e mensagem final
├── pubspec.yaml
└── README.md
```

Os arquivos de exemplo gerados pelo `dart create` (`lib/meu_quiz.dart` e `test/meu_quiz_test.dart`) foram removidos, pois não eram usados.

## Conceitos de Dart utilizados

- **Lista:** as perguntas ficam em `List<Pergunta>`.
- **Estrutura de repetição `for`:** percorre a lista e apresenta uma pergunta por vez.
- **`while`:** repete a leitura até o jogador digitar uma resposta válida.
- **Condicionais (`if / else if / else`):** verificam se a resposta está certa e escolhem a mensagem final.
- **Funções:** `lerNome`, `mostrarPergunta`, `lerResposta` e `mensagemFinal`.
- **Classe:** `Pergunta`, que agrupa enunciado, alternativas e letra correta.
- **Entrada de dados:** `stdin.readLineSync()` com `encoding: utf8`.

## Regras de validação

- Aceita letras maiúsculas e minúsculas (`A` ou `a`), usando `trim()` e `toUpperCase()`.
- Se o jogador digitar algo inválido (`x`, `5`, `AB`) ou apertar Enter sem responder, o jogo pede a resposta de novo.
- O nome também não pode ficar vazio.
- Quando o jogador erra, o jogo mostra a alternativa correta.

## Mensagem final por desempenho

| Acertos | Mensagem |
|---|---|
| 100% | Perfeito! |
| 70% a 99% | Muito bem! |
| 40% a 69% | Bom esforço! |
| abaixo de 40% | Sugestão de estudar mais e jogar de novo |

## Testes realizados

Executei o quiz várias vezes e verifiquei:

| Teste | Resultado |
|---|---|
| Todas as perguntas e alternativas aparecem corretamente | Passou |
| Enter vazio no nome | Pediu de novo |
| Enter vazio na resposta | Pediu de novo |
| Respostas inválidas (`x`, `5`, `AB`) | Pediu de novo |
| Letra maiúscula (`A`) e minúscula (`a`) | Ambas aceitas |
| Resposta errada | Mostrou a alternativa correta |
| Acertar todas | "Perfeito!" e "6 de 6" |
| Errar todas | Mensagem de desempenho baixo e "0 de 6" |
| Pontuação final confere com os acertos | Passou |
| Nome com acento (ex.: "César") | Passou após a correção com `utf8` |

## Dificuldades encontradas

- O comando `dart` não era reconhecido no PowerShell. Resolvi instalando o Dart SDK com o `winget` e reiniciando o terminal para atualizar o `PATH`.
- Os acentos digitados pelo jogador apareciam errados (ex.: "CÃ©sar"). Resolvi lendo a entrada com `stdin.readLineSync(encoding: utf8)`.
- Entender a diferença entre `git commit` (salva no computador) e `git push` (envia ao GitHub).

## Aprendizados

- Como criar e organizar um projeto Dart com `dart create`, separando `bin/` e `lib/`.
- Como usar listas, `for`, `while`, condicionais e funções em Dart.
- Como tratar entradas inválidas do usuário.
- Como usar Git e GitHub, fazendo commits a cada etapa do projeto.

## Uso de Inteligência Artificial

Usei uma IA (Claude, da Anthropic) como mentor durante o desenvolvimento.

**Como a IA ajudou:**
- Explicou o enunciado e montou o checklist de requisitos.
- Sugeriu a estrutura de pastas e o código inicial (classe `Pergunta`, lista de perguntas, funções de leitura e validação, fluxo principal).
- Ajudou a resolver erros de instalação do Dart e de acentuação.
- Orientou o uso do Git e do GitHub.

**O que eu adaptei:**
- Escolhi o tema (cultura maranhense).


**Como verifiquei o resultado:**
- Executei o jogo várias vezes com os testes da tabela acima.
- Corrigi o erro de acentos que apareceu durante os testes.


## Funcionalidades extras

