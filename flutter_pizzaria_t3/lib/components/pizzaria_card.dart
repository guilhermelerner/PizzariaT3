import 'dart:io';
import 'package:flutter/material.dart';
import '../model/pizzaria.dart';

class PizzariaCard extends StatelessWidget {
  final Pizzaria pizzaria;
  final VoidCallback onTap; 

  const PizzariaCard({
    super.key,
    required this.pizzaria,
    required this.onTap,
  });

  String _getPriceSymbol(String range) {
    switch (range) {
      case 'Econômico': return '\$';
      case 'Padrão': return '\$\$';
      case 'Premium': return '\$\$\$';
      default: return '\$\$';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 5.0),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                  border: Border.all(color: Colors.grey[300]!, width: 1),
                  image: DecorationImage(
                    image: pizzaria.img != null && pizzaria.img!.isNotEmpty && File(pizzaria.img!).existsSync()
                        ? FileImage(File(pizzaria.img!))
                        : const AssetImage("assets/images/logop.jpg") as ImageProvider,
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
                        color: Colors.black87
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          pizzaria.rating.toStringAsFixed(1),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.circle, size: 4, color: Colors.grey),
                        const SizedBox(width: 8),
                        Text(
                          _getPriceSymbol(pizzaria.priceRange),
                          style: TextStyle(
                            fontSize: 14.0, 
                            color: Colors.green[700], 
                            fontWeight: FontWeight.w600
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.circle, size: 4, color: Colors.grey),
                        const SizedBox(width: 8),
                        Text(
                          pizzaria.ovenType,
                          style: TextStyle(fontSize: 13.0, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: pizzaria.hasDelivery ? const Color(0xFFE8F5E9) : const Color(0xFFFFF3E0),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            pizzaria.hasDelivery ? Icons.delivery_dining : Icons.storefront,
                            size: 14,
                            color: pizzaria.hasDelivery ? const Color(0xFF2E7D32) : const Color(0xFFEF6C00),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            pizzaria.hasDelivery ? "Entrega Grátis" : "Retirada no Local",
                            style: TextStyle(
                              fontSize: 11.0,
                              fontWeight: FontWeight.bold,
                              color: pizzaria.hasDelivery ? const Color(0xFF2E7D32) : const Color(0xFFEF6C00),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}