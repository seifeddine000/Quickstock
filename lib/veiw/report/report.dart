import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/controleur/report.dart';

class ReportView extends StatefulWidget {
  @override
  State<ReportView> createState() => _ReportViewState();
}

class _ReportViewState extends State<ReportView> with TickerProviderStateMixin {
  late ReportController controller;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  // ── Design tokens ───────────────────────────────────────────────────────────
  static const _bg            = Color(0xFFF4F6FA);
  static const _surface       = Colors.white;
  static const _primary       = Color(0xFF1A56DB);
  static const _primaryLight  = Color(0xFFEBF2FF);
  static const _success       = Color(0xFF0E9F6E);
  static const _successLight  = Color(0xFFDEF7EC);
  static const _danger        = Color(0xFFE02424);
  static const _dangerLight   = Color(0xFFFDE8E8);
  static const _warning       = Color(0xFFFF5A1F);
  static const _warningLight  = Color(0xFFFFF3E0);
  static const _teal          = Color(0xFF0694A2);
  static const _tealLight     = Color(0xFFD5F5F6);
  static const _purple        = Color(0xFF7E3AF2);
  static const _purpleLight   = Color(0xFFEDEBFE);
  static const _textPrimary   = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);
  static const _border        = Color(0xFFE5E7EB);
  static const _chartColor    = Color(0xFF1A56DB);

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _fadeController.forward();

    if (!Get.isRegistered<ReportController>()) {
      Get.lazyPut(() => ReportController());
    }
    controller = Get.find<ReportController>();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    if (Get.isRegistered<ReportController>()) {
      Get.delete<ReportController>();
    }
    super.dispose();
  }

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
              child: CircularProgressIndicator(color: _primary),
            );
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 16),
                _buildStatsCards(),
                const SizedBox(height: 24),
                _buildChartSection(),
                const SizedBox(height: 24),
                _buildTopProductsTable(),
                const SizedBox(height: 16),
              ],
            ),
          );
        }),
      ),
    );
  }

  // ── HEADER ──────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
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
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _purpleLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.bar_chart_rounded,
                color: _purple, size: 22),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Analytics Report'.tr,
                  style: const TextStyle(
                      color: _textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3)),
              Text('Overview of sales, stock and profit'.tr,
                  style: const TextStyle(
                      color: _textSecondary, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  // ── STAT CARDS ──────────────────────────────────────────────────────────────

  Widget _buildStatsCards() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _buildStatCard(
          label: "${"Total Profit".tr} (${"sells".tr})",
          value:
          "${controller.totalProfit.value.toStringAsFixed(2)} DA",
          icon: Icons.trending_up_rounded,
          color: _success,
          bgColor: _successLight,
        ),
        _buildStatCard(
          label: "${"Total Wholesale".tr} (${"stock".tr})",
          value:
          "${controller.totalWholesale.value.toStringAsFixed(2)} DA",
          icon: Icons.shopping_cart_outlined,
          color: _warning,
          bgColor: _warningLight,
        ),
        _buildStatCard(
          label: "Zakat".tr,
          value: "${controller.zakat.value.toStringAsFixed(2)} DA",
          icon: Icons.mosque_outlined,
          color: _teal,
          bgColor: _tealLight,
        ),
        _buildStatCard(
          label: "Total Products".tr,
          value: controller.totalProducts.value.toString(),
          icon: Icons.inventory_2_outlined,
          color: _primary,
          bgColor: _primaryLight,
        ),
        _buildStatCard(
          label: "In Stock".tr,
          value: controller.inStock.value.toString(),
          icon: Icons.check_circle_outline_rounded,
          color: _success,
          bgColor: _successLight,
        ),
        _buildStatCard(
          label: "Out of Stock".tr,
          value: controller.outOfStock.value.toString(),
          icon: Icons.warning_amber_rounded,
          color: _danger,
          bgColor: _dangerLight,
        ),
      ],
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
        border: Border.all(color: _border),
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
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 14,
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

  // ── CHART SECTION ───────────────────────────────────────────────────────────

  Widget _buildChartSection() {
    return Container(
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
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Chart header row
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: _primaryLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.show_chart_rounded,
                    color: _primary, size: 18),
              ),
              const SizedBox(width: 10),
              Obx(() => Text(
                controller.showMonthlyChart.value
                    ? "Monthly Profit Overview".tr
                    : "Daily Profit Overview".tr,
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary),
              )),
              const Spacer(),
              // Toggle pill
              Obx(() => Container(
                decoration: BoxDecoration(
                  color: _bg,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _border),
                ),
                child: Row(
                  children: [
                    _chartToggleBtn(
                      label: "Daily".tr,
                      active: !controller.showMonthlyChart.value,
                      onTap: () =>
                      controller.showMonthlyChart.value = false,
                    ),
                    _chartToggleBtn(
                      label: "Monthly".tr,
                      active: controller.showMonthlyChart.value,
                      onTap: () =>
                      controller.showMonthlyChart.value = true,
                    ),
                  ],
                ),
              )),
            ],
          ),
          const SizedBox(height: 20),
          // Chart
          Obx(() {
            final chartData = controller.showMonthlyChart.value
                ? controller.profitByMonth
                : controller.profitByDay;

            if (chartData.isEmpty) {
              return Container(
                height: 200,
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.bar_chart_outlined,
                        size: 40, color: _textSecondary),
                    const SizedBox(height: 8),
                    Text('No chart data available'.tr,
                        style: const TextStyle(
                            color: _textSecondary, fontSize: 13)),
                  ],
                ),
              );
            }

            List<FlSpot> spots = [];
            List<String> xLabels = [];

            for (int i = 0; i < chartData.length; i++) {
              final item = chartData[i];
              spots.add(
                  FlSpot(i.toDouble(), (item['value'] ?? 0).toDouble()));
              xLabels.add(item['date'].toString());
            }

            return SizedBox(
              height: 260,
              child: LineChart(
                LineChartData(
                  backgroundColor: _surface,
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= xLabels.length) {
                            return const SizedBox();
                          }
                          final label = controller.showMonthlyChart.value
                              ? DateTime.parse(xLabels[index])
                              .month
                              .toString()
                              : DateTime.parse(xLabels[index])
                              .day
                              .toString();
                          return Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(label,
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: _textSecondary,
                                    fontWeight: FontWeight.w500)),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 44,
                        getTitlesWidget: (value, meta) => Text(
                          value.toInt().toString(),
                          style: const TextStyle(
                              fontSize: 10, color: _textSecondary),
                        ),
                      ),
                    ),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: _border,
                      strokeWidth: 1,
                      dashArray: [4, 4],
                    ),
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border(
                      bottom: const BorderSide(color: _border),
                      left: const BorderSide(color: _border),
                      right: BorderSide.none,
                      top: BorderSide.none,
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: _chartColor,
                      barWidth: 2.5,
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            _chartColor.withOpacity(0.18),
                            _chartColor.withOpacity(0.0),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, bar, index) =>
                            FlDotCirclePainter(
                              radius: 3.5,
                              color: _surface,
                              strokeColor: _chartColor,
                              strokeWidth: 2,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _chartToggleBtn({
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? _primary : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Text(
          label,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: active ? Colors.white : _textSecondary),
        ),
      ),
    );
  }

  // ── TOP PRODUCTS TABLE ───────────────────────────────────────────────────────

  Widget _buildTopProductsTable() {
    return Container(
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: _warningLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.emoji_events_outlined,
                        color: _warning, size: 18),
                  ),
                  const SizedBox(width: 10),
                  Text("Top Selling Products".tr,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: _textPrimary)),
                ],
              ),
            ),
            const Divider(height: 1, color: _border),
            // Table
            LayoutBuilder(
              builder: (context, constraints) {
                const headerStyle = TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _textSecondary,
                    letterSpacing: 0.5);

                DataColumn col(String label) => DataColumn(
                    label: Text(label.toUpperCase(),
                        style: headerStyle));

                return SizedBox(
                  width: constraints.maxWidth,
                  child: DataTable(
                    headingRowColor: MaterialStateProperty.all(
                        const Color(0xFFF9FAFB)),
                    headingRowHeight: 44,
                    dataRowMinHeight: 52,
                    dataRowMaxHeight: 60,
                    dividerThickness: 1,
                    columnSpacing: 0,
                    horizontalMargin: 16,
                    columns: [
                      col("Product Name".tr),
                      col("Barcode".tr),
                      col("Qty Sold".tr),
                      col("Profit (DA)".tr),
                      col("Wholesale (DA)".tr),
                    ],
                    rows: controller.topProducts.map((product) {
                      final profit =
                      (product['profit'] as num).toDouble();
                      return DataRow(
                        color: MaterialStateProperty.resolveWith(
                                (states) {
                              if (states
                                  .contains(MaterialState.hovered)) {
                                return const Color(0xFFF0F4FF);
                              }
                              return Colors.transparent;
                            }),
                        cells: [
                          DataCell(Text(
                              product['nomproduit'].toString(),
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary))),
                          DataCell(Text(
                              product['codebar'].toString(),
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: _textSecondary))),
                          DataCell(Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: _primaryLight,
                              borderRadius:
                              BorderRadius.circular(6),
                            ),
                            child: Text(
                                product['qt'].toString(),
                                style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: _primary)),
                          )),
                          DataCell(Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: profit >= 0
                                  ? _successLight
                                  : _dangerLight,
                              borderRadius:
                              BorderRadius.circular(6),
                            ),
                            child: Text(
                                profit.toStringAsFixed(2),
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: profit >= 0
                                        ? _success
                                        : _danger)),
                          )),
                          DataCell(Text(
                              (product['wholesale'] as num)
                                  .toStringAsFixed(2),
                              style: const TextStyle(
                                  fontSize: 13,
                                  color: _textPrimary))),
                        ],
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}