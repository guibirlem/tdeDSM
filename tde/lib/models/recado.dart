class Recado {
  final String? id;
  final String texto;
  final String autor;

  Recado({this.id, required this.texto, required this.autor});

  factory Recado.fromMap(String id, Map<String, dynamic> data) {
    return Recado(
      id: id,
      texto: data['texto'] ?? '',
      autor: data['autor'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {'texto': texto, 'autor': autor};
}
