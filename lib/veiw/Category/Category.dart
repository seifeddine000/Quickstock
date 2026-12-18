import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/controleur/Category.dart';

class CategoryView extends StatelessWidget {
  final CategoryController controller = Get.put(CategoryController());

  final nameController = TextEditingController();
  final descController = TextEditingController();

  void showAddDialog() {
    nameController.clear();
    descController.clear();

    Get.defaultDialog(
      title: "➕ Add Category",
      content: Column(
        children: [
          TextField(controller: nameController, decoration: InputDecoration(labelText: "Name")),
          TextField(controller: descController, decoration: InputDecoration(labelText: "Description")),
        ],
      ),
      textConfirm: "Save",
      onConfirm: () {
        controller.addCategory(nameController.text, descController.text);
        Get.back();
      },
      textCancel: "Cancel",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("📂 Categories"),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: "Refresh",
            onPressed: controller.fetchCategories,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                labelText: "🔍 Search Categories",
                border: OutlineInputBorder(),
                suffixIcon: const Icon(Icons.search),
              ),
              onChanged: (val) => controller.searchQuery.value = val,
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text("🆔 ID")),
                      DataColumn(label: Text("📛 Name")),
                      DataColumn(label: Text("📝 Description")),
                      DataColumn(label: Text("⚙️ Actions")),
                    ],
                    rows: controller.filteredCategories.map((category) {
                      return DataRow(cells: [
                        DataCell(Text(category.id.toString())),
                        DataCell(Text(category.name)),
                        DataCell(Text(category.description)),
                        DataCell(Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              tooltip: "Edit",
                              onPressed: () {
                                nameController.text = category.name;
                                descController.text = category.description;
                                Get.defaultDialog(
                                  title: "✏️ Edit Category",
                                  content: Column(
                                    children: [
                                      TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
                                      TextField(controller: descController, decoration: const InputDecoration(labelText: "Description")),
                                    ],
                                  ),
                                  textConfirm: "Update",
                                  onConfirm: () {
                                    controller.updateCategory(
                                      category..name = nameController.text..description = descController.text,
                                    );
                                    Get.back();
                                  },
                                  textCancel: "Cancel",
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              tooltip: "Delete",
                              onPressed: () => controller.deleteCategory(category.id),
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
}
