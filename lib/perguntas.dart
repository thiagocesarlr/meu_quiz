import 'pergunta.dart';

/// Lista com todas as perguntas do quiz.
/// Para adicionar uma pergunta, basta incluir mais um item aqui.
final List<Pergunta> listaPerguntas = [
  Pergunta(
    'Qual atração natural do Maranhão tem dunas de areia branca e lagoas de água da chuva?',
    [
      'Chapada Diamantina',
      'Lençóis Maranhenses',
      'Jalapão',
      'Fernando de Noronha',
    ],
    'B',
  ),
  Pergunta('Qual é a única capital brasileira fundada por franceses?', [
    'Belém',
    'Salvador',
    'São Luís',
    'Recife',
  ], 'C'),
  Pergunta(
    'Qual manifestação folclórica é uma das maiores tradições juninas do Maranhão?',
    ['Bumba meu Boi', 'Frevo', 'Maracatu', 'Carimbó'],
    'A',
  ),
  Pergunta('Qual rio forma a divisa entre o Maranhão e o Piauí?', [
    'Rio Doce',
    'Rio São Francisco',
    'Rio Amazonas',
    'Rio Parnaíba',
  ], 'D'),
  Pergunta(
    'Qual elemento decora as fachadas dos casarões históricos de São Luís?',
    ['Mármore', 'Azulejos', 'Vidro espelhado', 'Madeira'],
    'B',
  ),
  Pergunta(
    'Em qual cidade maranhense fica o Centro de Lançamento de foguetes?',
    ['Balsas', 'Codó', 'Alcântara', 'Bacabal'],
    'C',
  ),
];
