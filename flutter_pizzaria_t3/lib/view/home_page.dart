import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/auth_service.dart';
import '../services/pizzaria_service.dart';
import '../model/pizzaria.dart';
import 'pizzaria_page.dart';
import '../components/pizzaria_card.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthService _authService = AuthService();
  final PizzariaService _pizzariaService = PizzariaService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pizzarias (Firebase)"),
        backgroundColor: const Color(0xFFCD212A),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(
            color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () {
              _authService.signOut();
            },
          )
        ],
      ),
      backgroundColor: Colors.grey[100],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => PizzariaPage()));
        },
        child: const Icon(Icons.add, color: Colors.white),
        backgroundColor: const Color(0xFF008C45),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _pizzariaService.getPizzarias(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text("Erro ao carregar dados :("));
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());

          List<DocumentSnapshot> docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.local_pizza, size: 60, color: Colors.grey),
                  SizedBox(height: 10),
                  Text("Nenhuma pizzaria cadastrada...", style: TextStyle(fontSize: 18, color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10.0),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              Pizzaria p = Pizzaria.fromDocument(docs[index]);
            
              return PizzariaCard(
                pizzaria: p,
                onTap: () => _showOptions(context, p),
              );
            },
          );
        },
      ),
    );
  }

  void _showOptions(BuildContext context, Pizzaria pizzaria) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 40, height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
              ),
              ListTile(
                leading: const Icon(Icons.edit, color: Color(0xFF008C45)),
                title: const Text("Editar Pizzaria", style: TextStyle(color: Color(0xFF008C45), fontSize: 18.0)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => PizzariaPage(pizzaria: pizzaria)));
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Color(0xFFCD212A)),
                title: const Text("Excluir Pizzaria", style: TextStyle(color: Color(0xFFCD212A), fontSize: 18.0)),
                onTap: () {
                  Navigator.pop(context);
                  _confirmDelete(pizzaria);
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  void _confirmDelete(Pizzaria pizzaria) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Excluir Pizzaria?"),
          content: Text("Tem certeza que deseja excluir a pizzaria \"${pizzaria.name}\"?"),
          actions: [
            TextButton(child: const Text("Cancelar", style: TextStyle(color: Colors.grey)), onPressed: () => Navigator.pop(context)),
            TextButton(
              child: const Text("Sim, Excluir", style: TextStyle(color: Color(0xFFCD212A), fontWeight: FontWeight.bold)),
              onPressed: () async {
                Navigator.pop(context);
                try {
                  await _pizzariaService.deletePizzaria(pizzaria.id!);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Pizzaria removida!"), backgroundColor: Colors.grey));
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Erro ao excluir: $e"), backgroundColor: Colors.red));
                }
              },
            ),
          ],
        );
      },
    );
  }
}