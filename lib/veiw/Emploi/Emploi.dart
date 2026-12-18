import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/Model/Auth.dart';
import 'package:quickcounts/controleur/Auth.dart';


class UserView extends StatelessWidget {
  final AuthController controller = Get.put(AuthController());
  final TextEditingController searchController = TextEditingController();

  UserView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text("👤 User Management".tr,style: TextStyle(color: Colors.black),),  backgroundColor: Colors.white,),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showUserForm(context),
        child: const Icon(Icons.add),
        tooltip: '➕ Add User'.tr,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: _buildStatCard("‍🧑‍💼 Employee".tr,
                "${controller.users.value.length}", Icons.person, Colors.orange),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: searchController,
              onChanged: (value) => controller.users.refresh(),
              decoration:  InputDecoration(
                labelText: '🔍 Search by name or card'.tr,
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              final search = searchController.text.toLowerCase();
              final users = controller.users.where((user) {
                return user.nom.toLowerCase().contains(search) ||
                    user.card.toLowerCase().contains(search);
              }).toList();

              return SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Container(
                  height: MediaQuery.of(context).size.height*0.6,
                  width: MediaQuery.of(context).size.width,
                  child: DataTable(
                    columns:  [
                      DataColumn(label: Text("🧑‍💼 Nom".tr)),
                      DataColumn(label: Text("💳 Card".tr)),
                      DataColumn(label: Text("🎓 Role".tr)),
                      DataColumn(label: Text("⚙️ Actions".tr)),
                    ],
                    rows: users.map((user) {
                      return DataRow(cells: [
                        DataCell(Text(user.nom)),
                        DataCell(Text(user.card)),
                        DataCell(Text(user.role)),
                        DataCell(Row(
                          children: [
                            IconButton(
                              tooltip: "✏️ Edit".tr,
                              icon: const Icon(Icons.edit),
                              onPressed: () => _showUserForm(context, user: user),
                            ),
                            IconButton(
                              tooltip: "🗑️ Delete".tr,
                              icon: const Icon(Icons.delete),
                              onPressed: () => controller.deleteUser(user.card),
                            ),
                          ],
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

  void _showUserForm(BuildContext context, {UserModel? user}) {
    final nomCtrl = TextEditingController(text: user?.nom ?? '');
    final prenomCtrl = TextEditingController(text: user?.prenom ?? '');
    final cardCtrl = TextEditingController(text: user?.card ?? '');
    final roleCtrl = TextEditingController(text: user?.role ?? '');
    final passCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(user == null ? "➕ Add User" : "✏️ Edit User"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nomCtrl, decoration:  InputDecoration(labelText: "🧑‍💼 Nom".tr)),
            TextField(controller: prenomCtrl, decoration:  InputDecoration(labelText: "🧑‍🦰 Prénom".tr)),
            TextField(controller: cardCtrl, decoration:  InputDecoration(labelText: "💳 phone".tr)),
            TextField(controller: roleCtrl, decoration:  InputDecoration(labelText: "🎓 Role".tr)),
            if (user == null)
              TextField(controller: passCtrl, decoration:  InputDecoration(labelText: "🔒 Password".tr)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child:  Text("❌ Cancel")),
          ElevatedButton(
            onPressed: () {
              final newUser = UserModel(
                nom: nomCtrl.text,
                prenom: prenomCtrl.text,
                card: cardCtrl.text,
                role: roleCtrl.text,
              );
              if (user == null) {
                controller.addUser(newUser, passCtrl.text);
              } else {
                controller.updateUser(newUser);
              }
              Get.back();
            },
            child: Text(user == null ? "✅ Add".tr : "💾 Update".tr),
          ),
        ],
      ),
    );
  }
  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 16, color: color),
            ),
            const Spacer(),
          ]),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          const SizedBox(height: 4),
          Text(value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey[800])),
        ],
      ),
    );
  }
}
