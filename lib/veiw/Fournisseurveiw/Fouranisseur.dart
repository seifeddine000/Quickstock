import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/controleur/Fournisseur.dart';



class FournisseurView extends StatelessWidget {
  final FournisseurController controller = Get.put(FournisseurController());
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    controller.fetchFournisseurs();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title:  Text('📦 Gestion des Fournisseurs'.tr,style: TextStyle(color: Colors.black),),
        actions: [
          IconButton(
            icon:  Icon(Icons.picture_as_pdf,color: Colors.black),
            tooltip: '📄 Export PDF'.tr,
            onPressed: controller.exportToPDF,
          ),
          IconButton(
            icon: const Icon(Icons.table_view,color: Colors.black),
            tooltip: '📊 Export CSV'.tr,
            onPressed: controller.exportToCSV,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAddDialog(context),
        child: const Text('➕'),
        tooltip: 'Ajouter Fournisseur'.tr,
      ),
      body: Column(
        children: [
          // 🔍 Search
          Padding(
            padding:  EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              onChanged: controller.searchSuppliers,
              decoration:  InputDecoration(
                labelText: '🔍 Rechercher par nom ou téléphone'.tr,
                border: OutlineInputBorder(),
              ),
            ),
          ),

          // 📊 Chart
        /*  Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            return SizedBox(
              height: 250,
              child: SfCartesianChart(
                title: ChartTitle(text: '💰 Achats totaux par fournisseur'),
                primaryXAxis: CategoryAxis(),
                series: <ChartSeries>[
                  ColumnSeries(
                    dataSource: controller.fournisseurs,
                    xValueMapper: (f, _) => f.nom,
                    yValueMapper: (f, _) => f.totalPurchases,
                    name: 'Achats',
                    dataLabelSettings: const DataLabelSettings(isVisible: true),
                  )
                ],
              ),
            );
          }),*/

          const SizedBox(height: 10),

          // 📋 Table
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  child: DataTable(
                    columns:  [
                      DataColumn(label: Text('🆔')),
                      DataColumn(label: Text('👤 Nom'.tr)),
                      DataColumn(label: Text('📞 Téléphone'.tr)),
                      DataColumn(label: Text('🏠 Adresse'.tr)),
                      DataColumn(label: Text('💰 Total Achats'.tr)),
                      DataColumn(label: Text('✏️')),
                      DataColumn(label: Text('🗑️')),
                    ],
                    rows: controller.fournisseurs.map((f) {
                      return DataRow(cells: [
                        DataCell(Text(f.id.toString())),
                        DataCell(Text(f.nom)),
                        DataCell(Text(f.telephone)),
                        DataCell(Text(f.adresse)),
                        DataCell(Text('${f.totalPurchases}')),
                        DataCell(IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          tooltip: 'Modifier'.tr,
                          onPressed: () => showEditDialog(context, f.id, f.nom, f.telephone, f.adresse),
                        )),
                        DataCell(IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          tooltip: 'Supprimer'.tr,
                          onPressed: () => controller.deleteFournisseur(f.id),
                        )),
                      ]);
                    }).toList(),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  void showAddDialog(BuildContext context) {
    final nomController = TextEditingController();
    final telController = TextEditingController();
    final adrController = TextEditingController();

    Get.defaultDialog(
      title: '➕ Nouveau Fournisseur'.tr,
      content: Column(
        children: [
          TextField(controller: nomController, decoration:  InputDecoration(labelText: '👤 Nom'.tr)),
          TextField(controller: telController, decoration:  InputDecoration(labelText: '📞 Téléphone'.tr)),
          TextField(controller: adrController, decoration:  InputDecoration(labelText: '🏠 Adresse'.tr)),
        ],
      ),
      confirm: ElevatedButton(
        onPressed: () {
          controller.addFournisseur(
            nomController.text,
            telController.text,
            adrController.text,
          );
          Get.back();
        },
        child:  Text('💾 Sauvegarder'.tr),
      ),
      cancel: TextButton(
        onPressed: Get.back,
        child:  Text('❌ Annuler'.tr),
      ),
    );
  }

  void showEditDialog(BuildContext context, int id, String oldName, String oldPhone, String oldAddress) {
    final nomController = TextEditingController(text: oldName);
    final telController = TextEditingController(text: oldPhone);
    final adrController = TextEditingController(text: oldAddress);

    Get.defaultDialog(
      title: '✏️ Modifier Fournisseur'.tr,
      content: Column(
        children: [
          TextField(controller: nomController, decoration:InputDecoration(labelText: '👤 Nom'.tr)),
          TextField(controller: telController, decoration:InputDecoration(labelText: '📞 Téléphone'.tr)),
          TextField(controller: adrController, decoration:InputDecoration(labelText: '🏠 Adresse'.tr)),
        ],
      ),
      confirm: ElevatedButton(
        onPressed: () {
          controller.updateFournisseur(
            id,
            nomController.text,
            telController.text,
            adrController.text,
          );
          Get.back();
        },
        child:  Text('💾 Sauvegarder'.tr),
      ),
      cancel: TextButton(
        onPressed: Get.back,
        child:  Text('❌ Annuler'.tr),
      ),
    );
  }
}
