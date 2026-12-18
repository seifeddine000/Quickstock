// screens/create_facture_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/Model/clientModel.dart';
import 'package:quickcounts/controleur/Facturecontroleur.dart';
import 'package:quickcounts/controleur/clientcontroleur.dart';


class CreateFactureScreen extends StatefulWidget {
  @override
  _CreateFactureScreenState createState() => _CreateFactureScreenState();
}

class _CreateFactureScreenState extends State<CreateFactureScreen> {
  final FactureController factureController = Get.find<FactureController>();
  final ClientController clientController = Get.put(ClientController());

  Client? selectedClient;
  double montantPaye = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Color(0xFF10B981)),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Créer une Facture',
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Obx(() => TextButton.icon(
            onPressed: factureController.cartItems.isEmpty ? null : _createFacture,
            icon: Icon(Icons.save),
            label: Text('Créer'),
            style: TextButton.styleFrom(
              foregroundColor: Color(0xFF10B981),
            ),
          )),
        ],
      ),
      body: Column(
        children: [
          // Client Selection
          Container(
            margin: EdgeInsets.all(24),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Client',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                SizedBox(height: 16),
                Obx(() => DropdownButtonFormField<Client>(
                  value: selectedClient,
                  decoration: InputDecoration(
                    hintText: 'Sélectionner un client',
                    prefixIcon: Icon(Icons.person, color: Color(0xFF10B981)),
                    filled: true,
                    fillColor: Color(0xFFF9FAFB),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                  ),
                  items: clientController.clientList.map((client) {
                    return DropdownMenuItem(
                      value: client,
                      child: Text(client.fullName),
                    );
                  }).toList(),
                  onChanged: (client) {
                    setState(() {
                      selectedClient = client;
                    });
                  },
                )),
              ],
            ),
          ),
          // Cart Summary
          Container(
            margin: EdgeInsets.symmetric(horizontal: 24),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF10B981), Color(0xFF059669)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '${factureController.cartTotal.toStringAsFixed(2)} DA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Articles',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '${factureController.cartItemCount}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            )),
          ),
          SizedBox(height: 16),
          // Cart Items
          Expanded(
            child: Obx(() {
              if (factureController.cartItems.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_cart_outlined,
                          size: 80, color: Colors.grey[300]),
                      SizedBox(height: 16),
                      Text(
                        'Le panier est vide',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Ajoutez des produits depuis votre inventaire',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 24),
                itemCount: factureController.cartItems.length,
                itemBuilder: (context, index) {
                  final item = factureController.cartItems[index];
                  final price = item.isBoxMode && item.hasBox
                      ? item.unitPriceFromBox
                      : item.prixt;

                  return Container(
                    margin: EdgeInsets.only(bottom: 12),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 5,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.nomproduit,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '${price.toStringAsFixed(2)} DA x ${item.qt}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '${(price * item.qt).toStringAsFixed(2)} DA',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF10B981),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            factureController.removeFromCart(index);
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Future<void> _createFacture() async {
    if (selectedClient == null) {
      Get.snackbar('Erreur', 'Veuillez sélectionner un client');
      return;
    }

    final success = await factureController.createFacture(
      clientId: selectedClient!.id,
      montantPaye: montantPaye,
    );

    if (success) {
      Get.back();
    }
  }
}