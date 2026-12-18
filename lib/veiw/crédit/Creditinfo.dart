import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class InvoiceDetailView extends StatefulWidget {
  final String nom;

  const InvoiceDetailView({super.key, required this.nom});

  @override
  State<InvoiceDetailView> createState() => _InvoiceDetailViewState();
}

class _InvoiceDetailViewState extends State<InvoiceDetailView>
    with SingleTickerProviderStateMixin {
  // ── Design tokens ──────────────────────────────────────────────────────────
  static const _bg            = Color(0xFFF4F6FA);
  static const _surface       = Colors.white;
  static const _primary       = Color(0xFF1A56DB);
  static const _primaryLight  = Color(0xFFEBF2FF);
  static const _success       = Color(0xFF0E9F6E);
  static const _successLight  = Color(0xFFDEF7EC);
  static const _danger        = Color(0xFFE02424);
  static const _dangerLight   = Color(0xFFFDE8E8);
  static const _warning       = Color(0xFFD97706);
  static const _warningLight  = Color(0xFFFFF8E1);
  static const _border        = Color(0xFFE5E7EB);
  static const _textPrimary   = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);

  List invoices = [];
  bool isLoading = true;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 350));
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    fetchInvoices();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> fetchInvoices() async {
    final url = Uri.parse(
        'http://localhost/jam3iya/get_invoices_by_name.php?nom=${Uri.encodeComponent(widget.nom)}');
    try {
      final res = await http.get(url);
      if (res.statusCode == 200) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              invoices  = json.decode(res.body);
              isLoading = false;
            });
            _fadeController.forward();
          }
        });
      } else {
        Get.snackbar("Error", "Failed to load invoices for ${widget.nom}");
      }
    } catch (e) {
      Get.snackbar("Error", "Connection failed: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      // ── AppBar ─────────────────────────────────────────────────────────────
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Container(
          color: _surface,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SafeArea(
            child: Row(children: [
              // Back button
              InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                      color: _bg, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.arrow_back_ios_new_rounded,
                      size: 15, color: _textPrimary),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                    color: _primaryLight,
                    borderRadius: BorderRadius.circular(8)),
                child:
                const Icon(Icons.receipt_long_outlined, color: _primary, size: 17),
              ),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text("Factures",
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary)),
                Text(widget.nom,
                    style: const TextStyle(fontSize: 11, color: _textSecondary)),
              ]),
            ]),
          ),
        ),
      ),

      // ── Body ───────────────────────────────────────────────────────────────
      body: isLoading
          ? _buildSkeleton()
          : invoices.isEmpty
          ? _buildEmpty()
          : FadeTransition(
        opacity: _fadeAnimation,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: invoices.length,
          itemBuilder: (context, index) =>
              _buildInvoiceCard(invoices[index], index),
        ),
      ),
    );
  }

  // ── LOADING SKELETON ───────────────────────────────────────────────────────

  Widget _buildSkeleton() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 4,
      itemBuilder: (_, i) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        height: 90,
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _border),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _shimmer(width: 160, height: 12),
                const SizedBox(height: 8),
                _shimmer(width: 260, height: 10),
                const SizedBox(height: 6),
                _shimmer(width: 120, height: 10),
              ]),
        ),
      ),
    );
  }

  Widget _shimmer({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFE5E7EB),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  // ── EMPTY STATE ────────────────────────────────────────────────────────────

  Widget _buildEmpty() {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: _primaryLight, shape: BoxShape.circle),
          child: const Icon(Icons.receipt_long_outlined,
              color: _primary, size: 36),
        ),
        const SizedBox(height: 16),
        const Text("Aucune facture trouvée",
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.w700, color: _textPrimary)),
        const SizedBox(height: 6),
        Text("Pas de factures pour ${widget.nom}",
            style: const TextStyle(fontSize: 13, color: _textSecondary)),
      ]),
    );
  }

  // ── INVOICE CARD ───────────────────────────────────────────────────────────

  Widget _buildInvoiceCard(Map invoice, int index) {
    final List products   = invoice['products'] ?? [];
    final String numbon   = invoice['numbon']?.toString() ?? '-';
    final String date     = invoice['date']?.toString() ?? '-';
    final double paid     = double.tryParse(invoice['verssement']?.toString() ?? '0') ?? 0;
    final double credit   = double.tryParse(invoice['cridi']?.toString() ?? '0') ?? 0;
    final bool hasCredit  = credit > 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Theme(
          // Remove default ExpansionTile dividers/splash tint
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            childrenPadding: EdgeInsets.zero,
            // ── Tile header ────────────────────────────────────────────────
            title: Row(children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                    color: _primaryLight,
                    borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.receipt_outlined,
                    color: _primary, size: 15),
              ),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text("Facture #$numbon",
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary)),
                Text(date,
                    style: const TextStyle(fontSize: 11, color: _textSecondary)),
              ]),
            ]),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 4, left: 40),
              child: Row(children: [
                _badge(
                  label: "${paid.toStringAsFixed(0)} DA",
                  icon: Icons.payments_outlined,
                  color: _success,
                  bg: _successLight,
                ),
                const SizedBox(width: 6),
                if (hasCredit)
                  _badge(
                    label: "${credit.toStringAsFixed(0)} DA",
                    icon: Icons.credit_card_outlined,
                    color: _danger,
                    bg: _dangerLight,
                  ),
                const SizedBox(width: 6),
                _badge(
                  label: "${products.length} produit${products.length != 1 ? 's' : ''}",
                  icon: Icons.inventory_2_outlined,
                  color: _warning,
                  bg: _warningLight,
                ),
              ]),
            ),
            // ── Expanded: products list ─────────────────────────────────────
            children: [
              const Divider(height: 1, color: _border),
              // Column header
              Container(
                color: const Color(0xFFF9FAFB),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(children: [
                  const Expanded(
                    flex: 4,
                    child: Text("PRODUIT",
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: _textSecondary,
                            letterSpacing: 0.5)),
                  ),
                  const Expanded(
                    flex: 2,
                    child: Text("TAILLE / CODE",
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: _textSecondary,
                            letterSpacing: 0.5)),
                  ),
                  const SizedBox(
                    width: 80,
                    child: Text("QTÉ / TOTAL",
                        textAlign: TextAlign.end,
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: _textSecondary,
                            letterSpacing: 0.5)),
                  ),
                ]),
              ),
              const Divider(height: 1, color: _border),
              // Product rows
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length,
                separatorBuilder: (_, __) =>
                const Divider(height: 1, color: _border),
                itemBuilder: (context, i) =>
                    _buildProductRow(products[i]),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  // ── PRODUCT ROW ────────────────────────────────────────────────────────────

  Widget _buildProductRow(Map p) {
    final double total = (double.tryParse(p['prixbene']?.toString() ?? '0') ?? 0) +
        (double.tryParse(p['prixg']?.toString() ?? '0') ?? 0);
    final String taille = p['taille']?.toString() ?? '-';
    final String code   = p['codebar']?.toString() ?? '-';
    final String qty    = p['qt']?.toString() ?? '0';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(children: [
        // Product name
        Expanded(
          flex: 4,
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                  color: _primaryLight, borderRadius: BorderRadius.circular(6)),
              child: const Icon(Icons.shopping_bag_outlined,
                  size: 13, color: _primary),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                p['nomproduit']?.toString() ?? '-',
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _textPrimary),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ]),
        ),
        // Taille / Code
        Expanded(
          flex: 2,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (taille.isNotEmpty && taille != '-')
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                    color: _warningLight,
                    borderRadius: BorderRadius.circular(4)),
                child: Text(taille,
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: _warning)),
              ),
            const SizedBox(height: 2),
            Text(code,
                style: const TextStyle(fontSize: 10, color: _textSecondary),
                overflow: TextOverflow.ellipsis),
          ]),
        ),
        // Qty + Total
        SizedBox(
          width: 80,
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                      color: _primaryLight,
                      borderRadius: BorderRadius.circular(4)),
                  child: Text("×$qty",
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: _primary)),
                ),
                const SizedBox(height: 3),
                Text("${total.toStringAsFixed(0)} DA",
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _textPrimary)),
              ]),
        ),
      ]),
    );
  }

  // ── BADGE HELPER ──────────────────────────────────────────────────────────

  Widget _badge({
    required String label,
    required IconData icon,
    required Color color,
    required Color bg,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(6)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 11, color: color),
        const SizedBox(width: 4),
        Text(label,
            style: TextStyle(
                fontSize: 10, fontWeight: FontWeight.w600, color: color)),
      ]),
    );
  }
}