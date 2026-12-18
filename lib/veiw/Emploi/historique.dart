import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/Model/historique.dart';
import 'package:quickcounts/controleur/historique.dart';


class HistoriqueView extends StatelessWidget {
  final controller = Get.put(HistoriqueController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🕒 Historique des Employés'.tr,style: TextStyle(color: Colors.black),),

        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) => controller.searchQuery.value = value,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: '🔍 Recherche par nom, prénom ou carte'.tr,
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              if (controller.filteredList.isEmpty) {
                return Center(child: Text("Aucun résultat trouvé.".tr));
              }

              return Container(
                width: MediaQuery.of(context).size.width,
                child: PaginatedDataTable(
                  header: Text('📋 Liste des historiques'.tr),
                  columns: [
                    DataColumn(label: Text('🧑 Nom'.tr)),
                    DataColumn(label: Text('📇 Carte'.tr)),
                    DataColumn(label: Text('📅 Jours'.tr)),
                    DataColumn(label: Text('📊 Détail Mensuel'.tr)),
                  ],
                  rowsPerPage: 5,
                  source: HistoriqueDataSource(controller.filteredList),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class HistoriqueDataSource extends DataTableSource {
  final List<HistoriqueModel> data;

  HistoriqueDataSource(this.data);

  @override
  DataRow? getRow(int index) {
    if (index >= data.length) return null;
    final historique = data[index];

    return DataRow(cells: [
      DataCell(Text('${historique.nom} ${historique.prenom}')),
      DataCell(Text(historique.card)),
      DataCell(Text('${historique.daysWorked} ${"jours".tr}')),
      DataCell(
        PopupMenuButton(
          tooltip: 'Voir le détail'.tr,
          icon: Icon(Icons.bar_chart, color: Colors.teal),
          itemBuilder: (context) {
            return historique.monthlyBreakdown.entries.map((entry) {
              return PopupMenuItem(
                child: Text('${entry.key} ➜ ${entry.value} ${"jour(s)".tr}'),
              );
            }).toList();
          },
        ),
      ),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => data.length;

  @override
  int get selectedRowCount => 0;
}
