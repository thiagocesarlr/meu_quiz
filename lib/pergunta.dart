/// Modelo de uma pergunta do quiz.
/// Cada pergunta tem um enunciado, 4 alternativas e a letra correta.
class Pergunta {
  final String enunciado;
  final List<String> alternativas; // sempre 4 textos: A, B, C, D
  final String letraCorreta; // 'A', 'B', 'C' ou 'D'

  Pergunta(this.enunciado, this.alternativas, this.letraCorreta);

  /// Devolve o texto da alternativa correta.
  /// 'ABCD'.indexOf('C') retorna 2, que é a posição na lista.
  String get textoCorreto => alternativas['ABCD'.indexOf(letraCorreta)];
}
