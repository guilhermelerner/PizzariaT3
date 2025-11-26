import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/pizzaria.dart';

class PizzariaService {
  final CollectionReference pizzariasRef =
      FirebaseFirestore.instance.collection('pizzarias');

  // Adicionar Pizzaria
  Future<void> addPizzaria(Pizzaria pizzaria) {
    return pizzariasRef.add(pizzaria.toMap());
  }

  // Ler Pizzarias 
  Stream<QuerySnapshot> getPizzarias() {
    return pizzariasRef.orderBy('name').snapshots();
  }

  // Atualizar Pizzaria
  Future<void> updatePizzaria(Pizzaria pizzaria) {
    return pizzariasRef.doc(pizzaria.id).update(pizzaria.toMap());
  }

  // Deletar Pizzaria
  Future<void> deletePizzaria(String id) {
    return pizzariasRef.doc(id).delete();
  }
}