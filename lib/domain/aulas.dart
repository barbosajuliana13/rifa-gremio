class Aula {
  int id;
  String titulo;
  String imagem;
  String descricao;
  int totalFases;
  String fasesConcluidas; // JSON string, ex: "[true, false, false]"

  Aula({
    this.id,
    required this.titulo,
    required this.imagem,
    required this.descricao,
    required this.totalFases,
    required this.fasesConcluidas,
  });

  // Converte um Map (vindo do banco) para um objeto Aula
  Aula.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    titulo = json['titulo'];
    imagem = json['imagem'];
    descricao = json['descricao'];
    totalFases = json['totalFases'];
    fasesConcluidas = json['fasesConcluidas'];
  }

  // Converte o objeto Aula para um Map (para inserir/atualizar no banco)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'imagem': imagem,
      'descricao': descricao,
      'totalFases': totalFases,
      'fasesConcluidas': fasesConcluidas,
    };
  }

  // Método auxiliar para converter a string JSON em lista de booleanos
  List<bool> get listaFasesConcluidas {
    try {
      final list = jsonDecode(fasesConcluidas) as List;
      return list.map((e) => e as bool).toList();
    } catch (e) {
      return List.filled(totalFases, false);
    }
  }

  // Método auxiliar para atualizar a string JSON a partir de uma lista
  void setFasesConcluidas(List<bool> novasFases) {
    fasesConcluidas = jsonEncode(novasFases);
  }
}