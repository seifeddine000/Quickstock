import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/all/satate/test.dart';
import 'package:quickcounts/const/Colorconst.dart';
import 'package:quickcounts/controleur/Auth.dart';
import 'package:quickcounts/controleur/Stock.dart';

class StockView extends StatefulWidget {
  @override
  State<StockView> createState() => _StockViewState();
}

class _StockViewState extends State<StockView> with TickerProviderStateMixin {
  late final StockController controller;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  int _rowsPerPage = 7;
  int _currentPage = 0;
  AuthController auth = Get.put(AuthController());

  // Design tokens
  static const _bg = Color(0xFFF4F6FA);
  static const _surface = Colors.white;
  static const _primary = Color(0xFF1A56DB);
  static const _primaryLight = Color(0xFFEBF2FF);
  static const _success = Color(0xFF0E9F6E);
  static const _successLight = Color(0xFFDEF7EC);
  static const _danger = Color(0xFFE02424);
  static const _dangerLight = Color(0xFFFDE8E8);
  static const _warning = Color(0xFFFF5A1F);
  static const _warningLight = Color(0xFFFFF3E0);
  static const _purple = Color(0xFF7E3AF2);
  static const _purpleLight = Color(0xFFEDEBFE);
  static const _textPrimary = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);
  static const _border = Color(0xFFE5E7EB);

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _fadeController.forward();

    if (!Get.isRegistered<StockController>()) {
      Get.lazyPut(() => StockController());
    }
    controller = Get.find<StockController>();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    if (Get.isRegistered<StockController>()) {
      Get.delete<StockController>();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Obx(
              () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildStatsRow(),
              _buildSearchBar(),
              const SizedBox(height: 8),
              Expanded(child: _buildTableCard()),
              _buildPagination(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  // ─── HEADER ────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
      color: _surface,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _primaryLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.inventory_2_outlined,
                color: _primary, size: 22),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Stock Management'.tr,
                  style: const TextStyle(
                      color: _textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3)),
              Text('Manage your inventory'.tr,
                  style: const TextStyle(
                      color: _textSecondary, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  // ─── STAT CARDS ────────────────────────────────────────────────────────────

  Widget _buildStatsRow() {
    if (auth.Role.value.role != "sdb") return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          _buildStatCard(
            label: "Total Wholesale".tr,
            value:
            "${controller.totalStockValue.value.toStringAsFixed(2)} DA",
            icon: Icons.shopping_bag_outlined,
            color: _primary,
            bgColor: _primaryLight,
          ),
          _buildStatCard(
            label: "Total Profit".tr,
            value:
            "${controller.totalProfit.value.toStringAsFixed(2)} DA",
            icon: Icons.trending_up_rounded,
            color: _success,
            bgColor: _successLight,
          ),
          _buildStatCard(
            label: "Products".tr,
            value:
            "${controller.uniqueCodebarsWithEtatFalse.value}",
            icon: Icons.category_outlined,
            color: _purple,
            bgColor: _purpleLight,
          ),
          _buildStatCard(
            label: "Out of Stock".tr,
            value: "${controller.outOfStockCount.value}",
            icon: Icons.warning_amber_rounded,
            color: _danger,
            bgColor: _dangerLight,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
    required Color bgColor,
  }) {
    return Container(
      width: 185,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border, width: 1),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 11,
                        color: _textSecondary,
                        fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── SEARCH BAR ────────────────────────────────────────────────────────────

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _border),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 6,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 3,
              child: TextField(
                controller: controller.searchController,
                onChanged: (value) {
                  controller.filterByName(value);
                  setState(() => _currentPage = 0);
                },
                style: const TextStyle(fontSize: 13, color: _textPrimary),
                decoration: InputDecoration(
                  hintText: "Search by name, codebar, or price...".tr,
                  hintStyle: const TextStyle(
                      fontSize: 13, color: _textSecondary),
                  prefixIcon: const Icon(Icons.search_rounded,
                      color: _textSecondary, size: 18),
                  filled: true,
                  fillColor: _bg,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.close_rounded,
                        size: 16, color: _textSecondary),
                    onPressed: () {
                      controller.searchController.clear();
                      controller.filterByName('');
                      setState(() => _currentPage = 0);
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: _buildDropdown(
                value: controller.availabilityFilter.value,
                label: "Availability".tr,
                items: [
                  DropdownMenuItem(value: 'All', child: Text("All".tr)),
                  DropdownMenuItem(
                      value: 'Available', child: Text("Available".tr)),
                  DropdownMenuItem(
                      value: 'OutOfStock', child: Text("Out of Stock".tr)),
                ],
                onChanged: (value) {
                  if (value != null) {
                    controller.setAvailabilityFilter(value);
                    setState(() => _currentPage = 0);
                  }
                },
              ),
            ),
            const SizedBox(width: 10),
            Obx(
                  () => Expanded(
                flex: 2,
                child: _buildDropdown<String>(
                  value: controller.selectedCategory.value.isEmpty
                      ? null
                      : controller.selectedCategory.value,
                  label: "Category".tr,
                  items: controller.categories
                      .map((c) => DropdownMenuItem(
                      value: c.name, child: Text(c.name)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      controller.setSelectedCategory(value);
                      setState(() => _currentPage = 0);
                    }
                  },
                ),
              ),
            ),
            const SizedBox(width: 10),
            _buildIconActionButton(
              icon: Icons.file_download_outlined,
              tooltip: "Export CSV".tr,
              color: _primary,
              onTap: controller.exportToCSV,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown<T>({
    required T? value,
    required String label,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      style: const TextStyle(fontSize: 13, color: _textPrimary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle:
        const TextStyle(fontSize: 12, color: _textSecondary),
        filled: true,
        fillColor: _bg,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding:
        const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      ),
      items: items,
      onChanged: onChanged,
    );
  }

  Widget _buildIconActionButton({
    required IconData icon,
    required String tooltip,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _primaryLight,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
      ),
    );
  }

  // ─── TABLE ─────────────────────────────────────────────────────────────────

  Widget _buildTableCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _border),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 2)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: _buildPaginatedDataTable(),
        ),
      ),
    );
  }

  Widget _buildPaginatedDataTable() {
    final items = controller.filteredStockItems;
    final start = _currentPage * _rowsPerPage;
    final end = (_currentPage + 1) * _rowsPerPage;
    final pageItems =
    items.sublist(start, end > items.length ? items.length : end);

    const headerStyle = TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: _textSecondary,
        letterSpacing: 0.5);

    DataColumn col(String label) =>
        DataColumn(label: Text(label.toUpperCase(), style: headerStyle));

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          width: constraints.maxWidth,
          child: DataTable(
            headingRowColor:
            MaterialStateProperty.all(const Color(0xFFF9FAFB)),
            headingRowHeight: 44,
            dataRowMinHeight: 52,
            dataRowMaxHeight: 60,
            dividerThickness: 1,
            columnSpacing: 0,
            horizontalMargin: 14,
            columns: [
              col("Name".tr),
              col("Ref".tr),
              col("PrixG".tr),
              col("PrixT".tr),
              col("Stock".tr),
              col("Profit".tr),
              col("Date".tr),
              col("Availability".tr),
              col("Category".tr),
              col("Actions".tr),
            ],
            rows: pageItems.map((item) {
              final isEditing =
                  controller.selectedItem.value?.id == item.id;
              final profit =
              (item.prixt - item.prixg).toStringAsFixed(2);
              final isAvailable = item.stock > 0;

              return DataRow(
                color: MaterialStateProperty.resolveWith((states) {
                  if (states.contains(MaterialState.hovered)) {
                    return const Color(0xFFF0F4FF);
                  }
                  return Colors.transparent;
                }),
                cells: [
                  DataCell(_editableCell(
                    isEditing: isEditing,
                    controller: controller.nameController,
                    displayWidget: Text(item.nomproduit,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _textPrimary)),
                  )),
                  DataCell(_editableCell(
                    isEditing: isEditing,
                    controller: controller.refController,
                    displayWidget: Text(item.reference,
                        style: const TextStyle(
                            fontSize: 12, color: _textSecondary)),
                  )),
                  DataCell(_editableCell(
                    isEditing: isEditing,
                    controller: controller.priceGController,
                    displayWidget: Text(item.prixg.toString(),
                        style: const TextStyle(
                            fontSize: 13, color: _textPrimary)),
                  )),
                  DataCell(_editableCell(
                    isEditing: isEditing,
                    controller: controller.priceTController,
                    displayWidget: Text(item.prixt.toString(),
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _textPrimary)),
                  )),
                  DataCell(_editableCell(
                    isEditing: isEditing,
                    controller: controller.stockController,
                    displayWidget: _buildStockBadge(item.stock),
                  )),
                  DataCell(Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: double.tryParse(profit) != null &&
                          double.parse(profit) > 0
                          ? _successLight
                          : _dangerLight,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text("$profit DA",
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: double.tryParse(profit) != null &&
                                double.parse(profit) > 0
                                ? _success
                                : _danger)),
                  )),
                  DataCell(Text(item.time,
                      style: const TextStyle(
                          fontSize: 12, color: _textSecondary))),
                  DataCell(_buildAvailabilityBadge(isAvailable)),
                  DataCell(isEditing
                      ? Obx(() => SizedBox(
                    width: 160,
                    child: DropdownButtonFormField<String>(
                      value: controller.selectedCategory.value.isEmpty
                          ? null
                          : controller.selectedCategory.value,
                      style: const TextStyle(
                          fontSize: 12, color: _textPrimary),
                      decoration: InputDecoration(
                        labelText: "Category",
                        labelStyle:
                        const TextStyle(fontSize: 11),
                        filled: true,
                        fillColor: _bg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding:
                        const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 10),
                      ),
                      items: controller.categories
                          .map((c) => DropdownMenuItem(
                          value: c.name,
                          child: Text(c.name)))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          // controller.setSelectedCategory(value);
                        }
                      },
                    ),
                  ))
                      : Text(item.Category ?? "-",
                      style: const TextStyle(
                          fontSize: 12, color: _textSecondary))),
                  DataCell(Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _tableAction(
                        icon: isEditing
                            ? Icons.check_rounded
                            : Icons.edit_outlined,
                        color: isEditing ? _success : _primary,
                        tooltip: isEditing ? "Save".tr : "Edit".tr,
                        onTap: () {
                          if (isEditing) {
                            controller.updateStockItem();
                          } else {
                            controller.selectItemForEditing(item);
                          }
                        },
                      ),
                      const SizedBox(width: 4),
                      _tableAction(
                        icon: Icons.delete_outline_rounded,
                        color: _danger,
                        tooltip: "Delete".tr,
                        onTap: () {
                          Get.defaultDialog(
                            title: "Confirm Deletion".tr,
                            middleText:
                            "Are you sure you want to delete this item?"
                                .tr,
                            textCancel: "Cancel".tr,
                            textConfirm: "Delete".tr,
                            confirmTextColor: Colors.white,
                            onConfirm: () {
                              Get.back();
                              controller.deleteStockItem(
                                  item.id.toString());
                            },
                          );
                        },
                      ),
                      const SizedBox(width: 4),
                      _tableAction(
                        icon: Icons.print_outlined,
                        color: _warning,
                        tooltip: "Print".tr,
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(14)),
                              content: CodebareprinterSmall(
                                item.codebar,
                                item.prixt.toString(),
                                item.nomproduit,
                                1,
                                1,
                                "",
                              ),
                              actions: [
                                CupertinoButton(
                                  color: Colors.orange,
                                  child: Text("Annuler".tr),
                                  onPressed: () =>
                                      Navigator.of(context).pop(),
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  )),
                ],
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _editableCell({
    required bool isEditing,
    required TextEditingController controller,
    required Widget displayWidget,
  }) {
    if (!isEditing) return displayWidget;
    return SizedBox(
      width: 110,
      child: TextField(
        controller: controller,
        style: const TextStyle(fontSize: 13),
        decoration: InputDecoration(
          filled: true,
          fillColor: _bg,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide.none,
          ),
          contentPadding:
          const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        ),
      ),
    );
  }

  Widget _buildStockBadge(int stock) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: stock > 0 ? _successLight : _dangerLight,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(stock.toString(),
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: stock > 0 ? _success : _danger)),
    );
  }

  Widget _buildAvailabilityBadge(bool isAvailable) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isAvailable ? _successLight : _dangerLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: isAvailable ? _success : _danger,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            isAvailable ? "Available".tr : "Out of Stock".tr,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isAvailable ? _success : _danger),
          ),
        ],
      ),
    );
  }

  Widget _tableAction({
    required IconData icon,
    required Color color,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(7),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(7),
          ),
          child: Icon(icon, size: 16, color: color),
        ),
      ),
    );
  }

  // ─── PAGINATION ────────────────────────────────────────────────────────────

  Widget _buildPagination() {
    final totalItems = controller.filteredStockItems.length;
    final totalPages = (totalItems / _rowsPerPage).ceil();
    final start = _currentPage * _rowsPerPage + 1;
    final end = ((_currentPage + 1) * _rowsPerPage)
        .clamp(0, totalItems);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Row(
        children: [
          Text(
            "Showing $start–$end of $totalItems",
            style: const TextStyle(
                fontSize: 12, color: _textSecondary),
          ),
          const Spacer(),
          _paginationButton(
            icon: Icons.chevron_left_rounded,
            enabled: _currentPage > 0,
            onTap: () => setState(() => _currentPage--),
          ),
          const SizedBox(width: 4),
          Flexible(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(totalPages, (i) {
                  final isActive = i == _currentPage;
                  return GestureDetector(
                    onTap: () => setState(() => _currentPage = i),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isActive ? _primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(7),
                        border: isActive ? null : Border.all(color: _border),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "${i + 1}",
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isActive ? Colors.white : _textSecondary),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(width: 4),
          _paginationButton(
            icon: Icons.chevron_right_rounded,
            enabled: (_currentPage + 1) < totalPages,
            onTap: () => setState(() => _currentPage++),
          ),
        ],
      ),
    );
  }

  Widget _paginationButton({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: _border),
        ),
        alignment: Alignment.center,
        child: Icon(icon,
            size: 18,
            color: enabled ? _textPrimary : _border),
      ),
    );
  }
}