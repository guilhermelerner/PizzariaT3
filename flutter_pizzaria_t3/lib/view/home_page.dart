import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/auth_service.dart';
import '../services/pizzaria_service.dart';
import '../model/pizzaria.dart';
import 'pizzaria_page.dart';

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
      backgroundColor:
          Colors.grey[100],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => PizzariaPage()));
        },
        child: const Icon(Icons.add, color: Colors.white),
        backgroundColor: const Color(0xFF008C45),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: _pizzariaService.getPizzarias(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Erro ao carregar dados :("));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          List<DocumentSnapshot> docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.local_pizza, size: 60, color: Colors.grey),
                  SizedBox(height: 10),
                  Text("Nenhuma pizzaria cadastrada...",
                      style: TextStyle(fontSize: 18, color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10.0),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              Pizzaria p = Pizzaria.fromDocument(docs[index]);
              return _pizzariaCard(context, p);
            },
          );
        },
      ),
    );
  }

  Widget _pizzariaCard(BuildContext context, Pizzaria pizzaria) {
    String _getPriceSymbol(String range) {
      switch (range) {
        case 'Econômico':
          return '\$';
        case 'Padrão':
          return '\$\$';
        case 'Premium':
          return '\$\$\$';
        default:
          return '\$\$';
      }
    }

    return GestureDetector(
      onTap: () {
        _showOptions(context, pizzaria);
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 5.0),
        elevation: 2, 
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)), 
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: <Widget>[
              Container(
                width: 80.0,
                height: 80.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[100],
                  border: Border.all(
                      color: Colors.grey[300]!, width: 1),
                  image: DecorationImage(
                    image: pizzaria.img != null &&
                            pizzaria.img!.isNotEmpty &&
                            File(pizzaria.img!).existsSync()
                        ? FileImage(File(pizzaria.img!))
                        : const AssetImage("assets/images/logop.jpg")
                            as ImageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(width: 16), 

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      pizzaria.name,
                      style: const TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        // Nota com estrela
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          pizzaria.rating.toStringAsFixed(1),
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),

                        const SizedBox(width: 8),
                        const Icon(Icons.circle, size: 4, color: Colors.grey),
                        const SizedBox(width: 8),

                        // Preço em Cifrão ($$)
                        Text(
                          _getPriceSymbol(pizzaria.priceRange),
                          style: TextStyle(
                              fontSize: 14.0,
                              color: Colors.green[700], 
                              fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.circle, size: 4, color: Colors.grey),
                        const SizedBox(width: 8),

                        Text(
                          pizzaria.ovenType, 
                          style: TextStyle(
                              fontSize: 13.0, color: Colors.grey[600]),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: pizzaria.hasDelivery
                            ? const Color(0xFFE8F5E9)
                            : const Color(
                                0xFFFFF3E0), 
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            pizzaria.hasDelivery
                                ? Icons.delivery_dining
                                : Icons.storefront,
                            size: 14,
                            color: pizzaria.hasDelivery
                                ? const Color(0xFF2E7D32)
                                : const Color(0xFFEF6C00),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            pizzaria.hasDelivery
                                ? "Entrega Grátis"
                                : "Retirada no Local",
                            style: TextStyle(
                              fontSize: 11.0,
                              fontWeight: FontWeight.bold,
                              color: pizzaria.hasDelivery
                                  ? const Color(0xFF2E7D32)
                                  : const Color(0xFFEF6C00),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            // Tive que buscar icone da seta
              Icon(Icons.chevron_right, color: Colors.grey[400]),
            ],
          ),
        ),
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
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2)),
              ),

              ListTile(
                leading: const Icon(Icons.edit, color: Color(0xFF008C45)),
                title: const Text("Editar Pizzaria",
                    style: TextStyle(color: Color(0xFF008C45), fontSize: 18.0)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              PizzariaPage(pizzaria: pizzaria)));
                },
              ),

              ListTile(
                leading: const Icon(Icons.delete, color: Color(0xFFCD212A)),
                title: const Text("Excluir Pizzaria",
                    style: TextStyle(color: Color(0xFFCD212A), fontSize: 18.0)),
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
          content: Text(
              "Tem certeza que deseja excluir a pizzaria \"${pizzaria.name}\"?"),
          actions: [
            TextButton(
              child:
                  const Text("Cancelar", style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.pop(context),
            ),
            TextButton(
              child: const Text("Sim, Excluir",
                  style: TextStyle(
                      color: Color(0xFFCD212A), fontWeight: FontWeight.bold)),
              onPressed: () {
                _pizzariaService.deletePizzaria(pizzaria.id!);
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Pizzaria removida!"),
                    backgroundColor: Colors.grey));
              },
            ),
          ],
        );
      },
    );
  }
}