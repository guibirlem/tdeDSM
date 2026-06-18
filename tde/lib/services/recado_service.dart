import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recado.dart';

class RecadoService {
  final _db = FirebaseFirestore.instance;

  Future<List<Recado>> listar() async {
    final snapshot = await _db.collection('recados').get();
    return snapshot.docs
        .map((doc) => Recado.fromMap(doc.id, doc.data()))
        .toList();
  }

  Future<void> criar(Recado recado) async {
    await _db.collection('recados').add(recado.toMap());
  }
}
