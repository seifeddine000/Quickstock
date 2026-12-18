import 'dart:math' as math;
import 'dart:ui' show FontFeature;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:intl/intl.dart';
import 'package:quickcounts/Model/Vente.dart';
import 'package:quickcounts/controleur/Auth.dart';
import 'package:quickcounts/controleur/Vente.dart';

class VenteDetailsView extends StatefulWidget {
  @override
  State<VenteDetailsView> createState() => _VenteDetailsViewState();
}

class _VenteDetailsViewState extends State<VenteDetailsView>
    with TickerProviderStateMixin {
  late VenteController controller;
  AuthController auth = Get.put(AuthController());

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  int _currentPage = 0;
  final int _rowsPerPage = 10;

  final NumberFormat _fmt = NumberFormat('#,##0.00');

  // ── Design tokens ───────────────────────────────────────────────────────────
  // Neutral slate base, one brand colour, semantic colours only where they
  // carry meaning (profit / loss / credit).
  static const _bg        = Color(0xFFF3F5F8);
  static const _surface   = Colors.white;
  static const _brand     = Color(0xFF1F4E79);
  static const _brandSoft = Color(0xFFE8EFF7);
  static const _ink       = Color(0xFF0F172A);
  static const _muted     = Color(0xFF64748B);
  static const _line      = Color(0xFFE2E8F0);
  static const _headFill  = Color(0xFFF1F6FF);
  static const _positive  = Color(0xFF15803D);
  static const _negative  = Color(0xFFB91C1C);
  static const _credit    = Color(0xFFB45309);

  // Accent colours used for icons, charts and soft badges.
  static const _blue       = Color(0xFF2563EB);
  static const _blueSoft   = Color(0xFFDBEAFE);
  static const _greenSoft  = Color(0xFFDCFCE7);
  static const _redSoft    = Color(0xFFFEE2E2);
  static const _purple     = Color(0xFF7C3AED);
  static const _purpleSoft = Color(0xFFEDE9FE);
  static const _amber      = Color(0xFFD97706);
  static const _amberSoft  = Color(0xFFFEF3C7);
  static const _teal       = Color(0xFF0D9488);
  static const _tealSoft   = Color(0xFFCCFBF1);
  static const List<Color> _palette = [
    _blue, _purple, _teal, _amber, _positive, _negative
  ];

  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _fadeController.forward();

    if (!Get.isRegistered<VenteController>()) {
      Get.lazyPut(() => VenteController());
    }
    controller = Get.find<VenteController>();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    if (Get.isRegistered<VenteController>()) {
      Get.delete<VenteController>();
    }
    super.dispose();
  }

  // ── Helpers ─────────────────────────────────────────────────────────────────

  String _money(num v) => '${_fmt.format(v)} DA';

  int _totalPages(int items) => math.max(1, (items / _rowsPerPage).ceil());

  /// Keeps the page index valid when filters shrink the list.
  int _safePage(int items) =>
      math.min(_currentPage, _totalPages(items) - 1);

  // ── BUILD ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(color: _brand, strokeWidth: 3),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildStatsStrip(),
              _buildInsights(),
              _buildToolbar(),
              Expanded(child: _buildTableCard()),
              _buildPagination(),
              const SizedBox(height: 12),
            ],
          );
        }),
      ),
    );
  }

  // ── HEADER ──────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF14365A), Color(0xFF2563EB)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.16),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(FluentIcons.receipt_20_regular,
                color: Colors.white, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Recent Transactions'.tr,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2)),
                const SizedBox(height: 2),
                Text('Sales history and details'.tr,
                    style: const TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          FilledButton.icon(
            onPressed: _printReport,
            icon: const Icon(FluentIcons.print_16_regular, size: 16),
            label: Text('Generate Report'.tr),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: _brand,
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              textStyle: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w600),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ],
      ),
    );
  }

  // ── KPI STRIP ───────────────────────────────────────────────────────────────

  Widget _buildStatsStrip() {
    return Obx(() {
      final role = auth.Role.value.role;
      final s = controller.venteSummary.value;
      if (role != "sdb") return const SizedBox.shrink();

      final cells = <_Kpi>[
        _Kpi('Total Sales'.tr, _money(s.prixtotal - s.retour),
            FluentIcons.money_16_filled, _positive, _greenSoft),
        _Kpi('Wholesale'.tr, _money(s.prixgros),
            Icons.inventory_2_outlined, _blue, _blueSoft),
        _Kpi('Total Profit'.tr, _money(s.prixbene),
            Icons.trending_up_rounded, _purple, _purpleSoft,
            valueColor: s.prixbene >= 0 ? _positive : _negative),
        _Kpi('Backup'.tr, _money(s.retour),
            Icons.refresh_outlined, _amber, _amberSoft),
        _Kpi('Amount Paid'.tr, _money(s.verssement),
            FluentIcons.payment_16_filled, _teal, _tealSoft),
        _Kpi('Top Product'.tr, '${s.topProduct} (${s.topProductCount})',
            FluentIcons.star_16_filled, _brand, _brandSoft),
      ];

      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: LayoutBuilder(builder: (context, c) {
          // 6, 3 or 2 columns: always divides 6 evenly, so no ragged last row.
          final cols = c.maxWidth >= 1000 ? 6 : (c.maxWidth >= 640 ? 3 : 2);
          final inner = c.maxWidth - 2; // outer border
          final cellW = ((inner - (cols - 1)) / cols).floorToDouble();

          return Container(
            padding: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              color: _line, // shows through the 1px gaps as dividers
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: Wrap(
                spacing: 1,
                runSpacing: 1,
                children: cells
                    .map((k) => SizedBox(width: cellW, child: _kpiCell(k)))
                    .toList(),
              ),
            ),
          );
        }),
      );
    });
  }

  Widget _kpiCell(_Kpi k) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: _surface,
        border: Border(top: BorderSide(color: k.color, width: 3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: k.soft,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(k.icon, size: 17, color: k.color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(k.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 12,
                        color: _muted,
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 3),
                Text(k.value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: k.valueColor ?? _ink,
                        fontFeatures: _tabular)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── INSIGHTS (small charts) ─────────────────────────────────────────────────

  Widget _buildInsights() {
    return Obx(() {
      final items = controller.filteredList.toList();
      if (items.isEmpty) return const SizedBox.shrink();

      final byProduct = <String, double>{};
      var cashN = 0;
      var creditN = 0;
      for (final v in items) {
        final total = (v.prixt * v.qt).toDouble();
        byProduct[v.nomproduit] = (byProduct[v.nomproduit] ?? 0) + total;
        if (v.verssement > 0) {
          creditN++;
        } else {
          cashN++;
        }
      }
      final top = (byProduct.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value)))
          .take(4)
          .toList();

      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: LayoutBuilder(builder: (context, c) {
          if (c.maxWidth < 640) return const SizedBox.shrink();
          return SizedBox(
            height: 150,
            child: Row(
              children: [
                Expanded(flex: 3, child: _topProductsCard(top)),
                const SizedBox(width: 12),
                Expanded(flex: 2, child: _paymentSplitCard(cashN, creditN)),
              ],
            ),
          );
        }),
      );
    });
  }

  Widget _insightCard({
    required String title,
    required IconData icon,
    required Color color,
    required Color soft,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  color: soft, borderRadius: BorderRadius.circular(6)),
              child: Icon(icon, size: 14, color: color),
            ),
            const SizedBox(width: 8),
            Text(title,
                style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600, color: _ink)),
          ]),
          const SizedBox(height: 10),
          Expanded(child: child),
        ],
      ),
    );
  }

  Widget _topProductsCard(List<MapEntry<String, double>> top) {
    final maxV = top.first.value <= 0 ? 1.0 : top.first.value;
    return _insightCard(
      title: 'Top Product'.tr,
      icon: FluentIcons.star_16_filled,
      color: _purple,
      soft: _purpleSoft,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (var i = 0; i < top.length; i++)
            Row(
              children: [
                SizedBox(
                  width: 110,
                  child: Text(top[i].key,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: _ink)),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (top[i].value / maxV).clamp(0.0, 1.0).toDouble(),
                      minHeight: 8,
                      backgroundColor: _bg,
                      valueColor: AlwaysStoppedAnimation(
                          _palette[i % _palette.length]),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 96,
                  child: Text(_money(top[i].value),
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _ink,
                          fontFeatures: _tabular)),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _paymentSplitCard(int cash, int credit) {
    final total = cash + credit;
    String pct(int n) =>
        total == 0 ? '0%' : '${(n * 100 / total).round()}%';

    Widget legend(Color color, String label, int n) => Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(label,
              style: const TextStyle(fontSize: 12, color: _ink)),
        ),
        Text('$n  ${pct(n)}',
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _ink,
                fontFeatures: _tabular)),
      ],
    );

    return _insightCard(
      title: 'Type'.tr,
      icon: FluentIcons.payment_16_filled,
      color: _teal,
      soft: _tealSoft,
      child: Row(
        children: [
          SizedBox(
            width: 84,
            height: 84,
            child: CustomPaint(
              painter: _DonutPainter(
                values: [cash.toDouble(), credit.toDouble()],
                colors: const [_positive, _credit],
                track: _bg,
              ),
              child: Center(
                child: Text('$total',
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: _ink,
                        fontFeatures: _tabular)),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                legend(_positive, 'Cash'.tr, cash),
                const SizedBox(height: 10),
                legend(_credit, 'Credit'.tr, credit),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── TOOLBAR ─────────────────────────────────────────────────────────────────

  InputDecoration _fieldDecoration({String? label, String? hint, Widget? prefix}) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color),
    );
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(fontSize: 13, color: _muted),
      hintStyle: const TextStyle(fontSize: 13, color: _muted),
      prefixIcon: prefix,
      isDense: true,
      filled: true,
      fillColor: _surface,
      contentPadding:
      const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      enabledBorder: border(_line),
      focusedBorder: border(_brand),
      border: border(_line),
    );
  }

  Widget _buildToolbar() {
    final dropdown = Obx(() => DropdownButtonFormField<String>(
      value: controller.selectedFilter.value,
      isExpanded: true,
      style: const TextStyle(fontSize: 13, color: _ink),
      decoration: _fieldDecoration(label: "Search Field".tr),
      items: controller.filterOptions
          .map((o) => DropdownMenuItem(
          value: o, child: Text(o.capitalizeFirst!)))
          .toList(),
      onChanged: (value) {
        if (value != null) controller.selectedFilter.value = value;
      },
    ));

    final search = TextField(
      onChanged: (v) {
        setState(() => _currentPage = 0);
        controller.filterList(v);
      },
      style: const TextStyle(fontSize: 13, color: _ink),
      decoration: _fieldDecoration(
        hint: 'Search...'.tr,
        prefix: const Icon(Icons.search_rounded, color: _muted, size: 18),
      ),
    );

    final filterBtn = OutlinedButton.icon(
      onPressed: _showFilterOptions,
      icon: const Icon(FluentIcons.filter_16_regular, size: 16),
      label: Text('Filter'.tr),
      style: OutlinedButton.styleFrom(
        foregroundColor: _blue,
        backgroundColor: _blueSoft,
        side: const BorderSide(color: _blueSoft),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        textStyle:
        const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8)),
      ),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: LayoutBuilder(builder: (context, c) {
        if (c.maxWidth < 640) {
          return Column(
            children: [
              Row(children: [
                Expanded(child: search),
                const SizedBox(width: 8),
                filterBtn,
              ]),
              const SizedBox(height: 8),
              dropdown,
            ],
          );
        }
        return Row(
          children: [
            Expanded(flex: 2, child: dropdown),
            const SizedBox(width: 10),
            Expanded(flex: 3, child: search),
            const SizedBox(width: 10),
            filterBtn,
          ],
        );
      }),
    );
  }

  // ── TABLE ───────────────────────────────────────────────────────────────────

  Widget _buildTableCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _line),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(9),
          child: Obx(() {
            if (controller.filteredList.isEmpty) {
              return _buildEmptyState();
            }
            return _buildDataTable();
          }),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(FluentIcons.document_search_24_regular,
                size: 36, color: _muted),
            const SizedBox(height: 12),
            Text('No transactions found'.tr,
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: _ink)),
            const SizedBox(height: 4),
            Text('Try adjusting your filters'.tr,
                style: const TextStyle(fontSize: 13, color: _muted)),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () {
                setState(() => _currentPage = 0);
                controller.filterByDate('');
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: _brand,
                side: const BorderSide(color: _line),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Text('Reset filters'.tr),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable() {
    final items = controller.filteredList;
    final page = _safePage(items.length);
    final start = page * _rowsPerPage;
    final end = math.min(start + _rowsPerPage, items.length);
    final pageItems = items.sublist(start, end);

    const headerStyle = TextStyle(
        fontSize: 12, fontWeight: FontWeight.w700, color: _brand);

    DataColumn col(String label, {bool numeric = false}) =>
        DataColumn(numeric: numeric, label: Text(label, style: headerStyle));

    TextStyle cell({
      double size = 13,
      FontWeight weight = FontWeight.w400,
      Color color = _ink,
    }) =>
        TextStyle(
            fontSize: size,
            fontWeight: weight,
            color: color,
            fontFeatures: _tabular);

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(_headFill),
                headingRowHeight: 44,
                dataRowMinHeight: 52,
                dataRowMaxHeight: 52,
                dividerThickness: 1,
                columnSpacing: 28,
                horizontalMargin: 20,
                border: const TableBorder(
                  horizontalInside: BorderSide(color: _line, width: 1),
                  bottom: BorderSide(color: _line, width: 1),
                ),
                columns: [
                  col("Product".tr),
                  col("Time".tr),
                  col("Qty".tr, numeric: true),
                  col("Unit Price".tr, numeric: true),
                  col("Total".tr, numeric: true),
                  col("Wholesale".tr, numeric: true),
                  col("Profit".tr, numeric: true),
                  col("Paid".tr, numeric: true),
                  col("Type".tr),
                  col("User".tr),
                  col("".tr),
                ],
                rows: pageItems.map((vente) {
                  final isProfit = vente.prixbene >= 0;

                  return DataRow(
                    color: MaterialStateProperty.resolveWith((states) {
                      if (states.contains(MaterialState.hovered)) {
                        return _headFill;
                      }
                      return null;
                    }),
                    cells: [
                      DataCell(Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _avatar(vente.nomproduit),
                          const SizedBox(width: 10),
                          Text(vente.nomproduit,
                              style: cell(weight: FontWeight.w600)),
                        ],
                      )),
                      DataCell(Text(vente.timeid,
                          style: cell(size: 12, color: _muted))),
                      DataCell(Text(vente.qt.toString(), style: cell())),
                      DataCell(Text(_money(vente.prixt), style: cell())),
                      DataCell(Text(_money(vente.prixt * vente.qt),
                          style: cell(
                              weight: FontWeight.w700, color: _blue))),
                      DataCell(Text(_money(vente.prixg),
                          style: cell(color: _muted))),
                      DataCell(Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isProfit ? _greenSoft : _redSoft,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                            '${isProfit ? '+' : ''}${_money(vente.prixbene)}',
                            style: cell(
                                size: 12,
                                weight: FontWeight.w700,
                                color: isProfit ? _positive : _negative)),
                      )),
                      DataCell(Text(_money(vente.verssement), style: cell())),
                      DataCell(_typeBadge(vente)),
                      DataCell(Text(vente.user,
                          style: cell(size: 12, color: _muted))),
                      DataCell(IconButton(
                        tooltip: "Delete".tr,
                        icon: const Icon(Icons.delete_outline_rounded,
                            size: 18),
                        color: _muted,
                        hoverColor: _negative.withOpacity(0.08),
                        splashRadius: 18,
                        onPressed: () => _showConfirmationDialog(
                            context, vente.id, vente.qt, vente.codebar),
                      )),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _avatar(String name) {
    final color = _palette[name.hashCode.abs() % _palette.length];
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(initial,
          style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w700, color: color)),
    );
  }

  Widget _typeBadge(Vente vente) {
    final color = _getPaymentColor(vente);
    final label = vente.verssement > 0 ? 'Credit'.tr : 'Cash'.tr;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(label,
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w600, color: color)),
        ],
      ),
    );
  }

  Color _getPaymentColor(Vente vente) {
    if (vente.verssement > 0 && vente.cridi == 0) return _credit;
    if (vente.cridi > 0) return _brand;
    return _positive;
  }

  // ── PAGINATION ──────────────────────────────────────────────────────────────

  Widget _buildPagination() {
    final totalItems = controller.filteredList.length;
    final totalPages = _totalPages(totalItems);
    final page = _safePage(totalItems);

    final first = totalItems == 0 ? 0 : page * _rowsPerPage + 1;
    final last = math.min((page + 1) * _rowsPerPage, totalItems);

    // Show a window of at most 5 page numbers.
    var from = math.max(0, page - 2);
    final to = math.min(totalPages, from + 5);
    from = math.max(0, to - 5);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          Text(
            '${'Showing'.tr} $first–$last ${'of'.tr} $totalItems',
            style: const TextStyle(fontSize: 12, color: _muted),
          ),
          const Spacer(),
          _pageBtn(
            child: const Icon(Icons.chevron_left_rounded, size: 18),
            enabled: page > 0,
            onTap: () => setState(() => _currentPage = page - 1),
          ),
          for (var i = from; i < to; i++)
            _pageBtn(
              active: i == page,
              enabled: true,
              onTap: () => setState(() => _currentPage = i),
              child: Text('${i + 1}',
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600)),
            ),
          _pageBtn(
            child: const Icon(Icons.chevron_right_rounded, size: 18),
            enabled: page + 1 < totalPages,
            onTap: () => setState(() => _currentPage = page + 1),
          ),
        ],
      ),
    );
  }

  Widget _pageBtn({
    required Widget child,
    required bool enabled,
    required VoidCallback onTap,
    bool active = false,
  }) {
    final fg = active ? Colors.white : (enabled ? _ink : _line);
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? _brand : _surface,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: active ? _brand : _line),
          ),
          child: IconTheme(
            data: IconThemeData(color: fg),
            child: DefaultTextStyle(
                style: TextStyle(color: fg), child: child),
          ),
        ),
      ),
    );
  }

  // ── DIALOGS & BOTTOM SHEETS ──────────────────────────────────────────────────

  void _showConfirmationDialog(
      BuildContext context, int saleId, int quantity, String codebar) {
    Get.defaultDialog(
      title: "Confirm Deletion".tr,
      titleStyle: const TextStyle(
          fontSize: 17, fontWeight: FontWeight.w700, color: _ink),
      middleText:
      "Do you really want to delete this sale and update the stock?".tr,
      middleTextStyle: const TextStyle(fontSize: 13, color: _muted),
      radius: 12,
      textCancel: "Cancel".tr,
      cancelTextColor: _muted,
      textConfirm: "Delete".tr,
      confirmTextColor: Colors.white,
      buttonColor: _negative,
      onConfirm: () {
        Get.back();
        controller.deleteSale(saleId, quantity, codebar);
      },
    );
  }

  Widget _sheetShell({required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      decoration: const BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(bottom: 16, top: 6),
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: _line,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(title,
                style: const TextStyle(
                    fontSize: 17, fontWeight: FontWeight.w700, color: _ink)),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _filterTile(IconData icon, String title, VoidCallback onTap,
      {Color color = _brand}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color == _brand ? _brandSoft : color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 18),
      ),
      title: Text(title,
          style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.w500, color: _ink)),
      trailing:
      const Icon(Icons.chevron_right_rounded, size: 18, color: _muted),
      onTap: onTap,
    );
  }

  void _showFilterOptions() {
    Get.bottomSheet(
      _sheetShell(
        title: 'Filter Options'.tr,
        children: [
          _filterTile(Icons.calendar_today_outlined, 'By Specific Date'.tr,
                  () {
                Get.back();
                _showDatePicker();
              }),
          _filterTile(Icons.calendar_view_month_outlined, 'By Month'.tr, () {
            Get.back();
            _showMonthPicker();
          }),
          _filterTile(Icons.calendar_today_sharp, 'By Year'.tr, () {
            Get.back();
            _showYearPicker();
          }),
          _filterTile(Icons.date_range_outlined, 'By Date Range'.tr, () {
            Get.back();
            _showDateRangePicker();
          }),
          const Divider(height: 20, color: _line),
          _filterTile(Icons.today_outlined, "Today's Sales".tr, () {
            Get.back();
            setState(() => _currentPage = 0);
            controller.filterByDate('today');
          }),
          _filterTile(Icons.view_week_outlined, 'Current Month'.tr, () {
            Get.back();
            setState(() => _currentPage = 0);
            controller.filterByDate('current_month');
          }),
          _filterTile(Icons.refresh_rounded, 'Reset Filters'.tr, () {
            Get.back();
            setState(() => _currentPage = 0);
            controller.resetFilters();
          }, color: _muted),
        ],
      ),
    );
  }

  ThemeData _pickerTheme(BuildContext context) => Theme.of(context).copyWith(
    colorScheme: const ColorScheme.light(
      primary: _brand,
      onPrimary: Colors.white,
    ),
  );

  void _showDatePicker() {
    showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) =>
          Theme(data: _pickerTheme(context), child: child!),
    ).then((date) {
      if (date != null) {
        final f =
            "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
        setState(() => _currentPage = 0);
        controller.filterByDate(f);
      }
    });
  }

  void _showMonthPicker() {
    final now = DateTime.now();
    showDialog(
      context: Get.context!,
      builder: (context) => Dialog(
        backgroundColor: _surface,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Select a Month'.tr,
                  style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: _ink)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(12, (i) {
                  final month = i + 1;
                  final formatted =
                      "${now.year}-${month.toString().padLeft(2, '0')}";
                  final name = DateFormat.MMM().format(DateTime(0, month));
                  return SizedBox(
                    width: 64,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _brand,
                        side: const BorderSide(color: _line),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        setState(() => _currentPage = 0);
                        controller.filterByDate(formatted);
                        Get.back();
                      },
                      child: Text(name,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600)),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Get.back(),
                child: Text('Cancel'.tr,
                    style: const TextStyle(color: _muted)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showYearPicker() {
    showDialog(
      context: Get.context!,
      builder: (context) => Dialog(
        backgroundColor: _surface,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Theme(
          data: _pickerTheme(context),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Select Year'.tr,
                    style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: _ink)),
              ),
              SizedBox(
                height: 300,
                width: 300,
                child: YearPicker(
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                  initialDate: DateTime.now(),
                  selectedDate: DateTime.now(),
                  onChanged: (date) {
                    setState(() => _currentPage = 0);
                    controller.filterByDate(date.year.toString());
                    Get.back();
                  },
                ),
              ),
              TextButton(
                onPressed: () => Get.back(),
                child: Text('Cancel'.tr,
                    style: const TextStyle(color: _muted)),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _showDateRangePicker() {
    showDateRangePicker(
      context: Get.context!,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) =>
          Theme(data: _pickerTheme(context), child: child!),
    ).then((dateRange) {
      if (dateRange != null) {
        final start =
            "${dateRange.start.year}-${dateRange.start.month.toString().padLeft(2, '0')}-${dateRange.start.day.toString().padLeft(2, '0')}";
        final end =
            "${dateRange.end.year}-${dateRange.end.month.toString().padLeft(2, '0')}-${dateRange.end.day.toString().padLeft(2, '0')}";
        setState(() => _currentPage = 0);
        controller.filterByDateRange(start, end);
        Get.snackbar(
          'Date Range Filter Applied'.tr,
          'From $start to $end',
          backgroundColor: _ink,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          borderRadius: 8,
        );
      }
    });
  }

  void _printReport() {
    Get.bottomSheet(
      _sheetShell(
        title: 'Generate Report'.tr,
        children: [
          _filterTile(Icons.picture_as_pdf_outlined, 'PDF Report'.tr, () {
            Get.back();
            Get.snackbar('PDF Report'.tr,
                '${"Generating PDF for".tr} ${controller.currentFilterDescription}');
          }),
          _filterTile(Icons.table_chart_outlined, 'Excel Export'.tr, () {
            Get.back();
            Get.snackbar('Excel Export'.tr, 'Preparing Excel data export'.tr);
          }),
          _filterTile(Icons.print_outlined, 'Print Directly'.tr, () {
            Get.back();
            Get.snackbar('Print'.tr, 'Connecting to printer...'.tr);
          }),
        ],
      ),
    );
  }
}

class _Kpi {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color soft;
  final Color? valueColor;
  const _Kpi(this.label, this.value, this.icon, this.color, this.soft,
      {this.valueColor});
}

class _DonutPainter extends CustomPainter {
  final List<double> values;
  final List<Color> colors;
  final Color track;
  const _DonutPainter(
      {required this.values, required this.colors, required this.track});

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 11.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    paint.color = track;
    canvas.drawArc(rect, 0, math.pi * 2, false, paint);

    final total = values.fold<double>(0, (a, b) => a + b);
    if (total <= 0) return;

    var start = -math.pi / 2;
    for (var i = 0; i < values.length; i++) {
      final sweep = values[i] / total * math.pi * 2;
      if (sweep <= 0) continue;
      paint.color = colors[i];
      canvas.drawArc(rect, start, sweep, false, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter old) =>
      old.values != values || old.colors != colors;
}