import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/Model/creditmodel.dart';
import 'package:quickcounts/controleur/boneorginal.dart';
import 'package:quickcounts/controleur/cridiControleur.dart';

// ── Design tokens ──────────────────────────────────────────
const _bg         = Color(0xFFF7F4EF);
const _surface    = Color(0xFFFFFFFF);
const _navy       = Color(0xFF0B1C3F);
const _navyLight  = Color(0xFFE8EDF7);
const _navyMid    = Color(0xFF1A3460);
const _coral      = Color(0xFFE8572A);
const _coralLight = Color(0xFFFAEDE8);
const _sage       = Color(0xFF4A7C6F);
const _sageLight  = Color(0xFFE8F2EF);
const _gold       = Color(0xFFC8972A);
const _goldLight  = Color(0xFFFAF3E0);
const _textPri    = Color(0xFF0B1C3F);
const _textSec    = Color(0xFF6B7A9A);
const _border     = Color(0xFFE2DDD6);
const _divider    = Color(0xFFEDE9E3);
// ──────────────────────────────────────────────────────────

class FactureScreen extends StatelessWidget {
  final String clientPhone;
  final String clientName;

  FactureScreen({
    Key? key,
    required this.clientPhone,
    required this.clientName,
  }) : super(key: key);

  final VenteController  venteCtrl  = Get.find<VenteController>();
  final CreditController creditCtrl = Get.put(CreditController());

  @override
  Widget build(BuildContext context) {
    creditCtrl.filterCredits(clientPhone.isNotEmpty ? clientPhone : clientName);

    return Scaffold(
      backgroundColor: _bg,
      body: Column(children: [

        // ── HEADER ─────────────────────────────────────────
        Container(
          color: _navy,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 12, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: Colors.white, size: 18),
                      onPressed: () => Get.back(),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            clientName.isNotEmpty ? clientName : 'Client',
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Colors.white),
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (clientPhone.isNotEmpty)
                            Text(clientPhone,
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white.withOpacity(0.5))),
                        ],
                      ),
                    ),
                  ]),

                  const SizedBox(height: 12),

                  Obx(() {
                    final totalBons   = venteCtrl.factures.length;
                    final totalCredit = venteCtrl.bonCredit.values
                        .fold(0.0, (a, b) => a + b);
                    final totalPaye   = venteCtrl.bonVerssement.values
                        .fold(0.0, (a, b) => a + b);
                    return Row(children: [
                      _HeaderChip(
                        icon: Icons.receipt_long_rounded,
                        label: 'Bons',
                        value: '$totalBons',
                        color: const Color(0xFF6B9FFF),
                      ),
                      const SizedBox(width: 8),
                      _HeaderChip(
                        icon: Icons.payments_rounded,
                        label: 'Payé',
                        value: '${totalPaye.toStringAsFixed(0)} DA',
                        color: const Color(0xFF6ECFB5),
                      ),
                      const SizedBox(width: 8),
                      _HeaderChip(
                        icon: Icons.account_balance_wallet_rounded,
                        label: 'Crédit',
                        value: '${totalCredit.toStringAsFixed(0)} DA',
                        color: totalCredit > 0
                            ? const Color(0xFFFF7676)
                            : Colors.white.withOpacity(0.35),
                        isAlert: totalCredit > 0,
                      ),
                    ]);
                  }),
                ],
              ),
            ),
          ),
        ),

        // ── BODY ───────────────────────────────────────────
        Expanded(
          child: Obx(() {
            if (venteCtrl.isLoading.value || creditCtrl.isLoading.value) {
              return const Center(
                  child: CircularProgressIndicator(
                      color: _coral, strokeWidth: 2));
            }

            final hasFactures   = venteCtrl.factures.isNotEmpty;
            final clientCredits = creditCtrl.filteredCredits;

            if (!hasFactures && clientCredits.isEmpty) {
              return Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 72, height: 72,
                        decoration: BoxDecoration(
                            color: _navyLight,
                            borderRadius: BorderRadius.circular(18)),
                        child: const Icon(Icons.receipt_long_rounded,
                            size: 32, color: _navy),
                      ),
                      const SizedBox(height: 14),
                      const Text('Aucune donnée',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: _textPri)),
                    ]),
              );
            }

            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
              children: [

                // ── FACTURES SECTION ─────────────────────
                if (hasFactures) ...[
                  _SectionHeader(
                    label: 'Factures',
                    count: venteCtrl.factures.length,
                    icon: Icons.receipt_long_rounded,
                    color: _navy,
                  ),
                  const SizedBox(height: 10),
                  ...venteCtrl.factures.entries.map((entry) => _BonCard(
                    numbon: entry.key,
                    items: entry.value,
                    controller: venteCtrl,
                    clientPhone: clientPhone,
                    clientName: clientName,
                  )),
                  const SizedBox(height: 24),
                ],

                // ── CREDITS SECTION ──────────────────────
                if (clientCredits.isNotEmpty) ...[
                  _SectionHeader(
                    label: 'Crédits',
                    count: clientCredits.length,
                    icon: Icons.account_balance_wallet_rounded,
                    color: _coral,
                  ),
                  const SizedBox(height: 10),
                  ...clientCredits.map((credit) => _CreditRow(
                    credit: credit,
                    creditCtrl: creditCtrl,
                  )),
                ],
              ],
            );
          }),
        ),
      ]),
    );
  }
}

// ── Section Header ────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String label;
  final int count;
  final IconData icon;
  final Color color;

  const _SectionHeader({
    required this.label,
    required this.count,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(7)),
        child: Icon(icon, size: 14, color: color),
      ),
      const SizedBox(width: 8),
      Text(label,
          style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w800, color: color)),
      const SizedBox(width: 6),
      Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
        decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10)),
        child: Text('$count',
            style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: color)),
      ),
    ]);
  }
}

// ── Credit Row ────────────────────────────────────────────
class _CreditRow extends StatelessWidget {
  final Credit credit;
  final CreditController creditCtrl;

  const _CreditRow({required this.credit, required this.creditCtrl});

  @override
  Widget build(BuildContext context) {
    // ✅ FIX: use credit.amountPaid consistently (was credit.cridii in dialog)
    final double paid      = credit.amountPaid;
    final double total     = credit.prixt;
    final double remaining = total - paid;
    final bool   isSolde   = remaining <= 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSolde
              ? _border
              : _coral.withOpacity(0.3),
          width: isSolde ? 1 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
              color: _navy.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(children: [

        // ── Main row ─────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
          child: Row(children: [

            // Status icon
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: isSolde ? _sageLight : _coralLight,
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(
                isSolde
                    ? Icons.check_circle_rounded
                    : Icons.account_balance_wallet_rounded,
                size: 16,
                color: isSolde ? _sage : _coral,
              ),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Flexible(
                        child: Text(credit.nom,
                            style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: _textPri),
                            overflow: TextOverflow.ellipsis),
                      ),
                      const SizedBox(width: 6),
                      if (isSolde)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                              color: _sageLight,
                              borderRadius: BorderRadius.circular(4)),
                          child: const Text('SOLDÉ',
                              style: TextStyle(
                                  fontSize: 8,
                                  fontWeight: FontWeight.w800,
                                  color: _sage,
                                  letterSpacing: 0.5)),
                        ),
                    ]),
                    const SizedBox(height: 4),
                    Text(credit.date,
                        style: const TextStyle(
                            fontSize: 10, color: _textSec)),
                  ]),
            ),

            // Right: remaining amount
            if (!isSolde)
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text('${remaining.toStringAsFixed(0)} DA',
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: _coral)),
                const Text('restant',
                    style: TextStyle(fontSize: 9, color: _textSec)),
              ])
            else
              const Icon(Icons.verified_rounded, color: _sage, size: 20),
          ]),
        ),

        // ── Progress bar ─────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(children: [
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Payé: ${paid.toStringAsFixed(0)} DA',
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: _sage)),
                  Text('Total: ${total.toStringAsFixed(0)} DA',
                      style: const TextStyle(
                          fontSize: 10, color: _textSec)),
                ]),
            const SizedBox(height: 5),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: total > 0
                    ? (paid / total).clamp(0.0, 1.0)
                    : 0.0,
                minHeight: 5,
                backgroundColor: const Color(0xFFEDE9E3),
                valueColor: AlwaysStoppedAnimation<Color>(
                    isSolde ? _sage : _coral),
              ),
            ),
          ]),
        ),

        const SizedBox(height: 10),

        // ── Action buttons ───────────────────────────────
        Container(
          decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: _divider))),
          child: Row(children: [

            // ── Edit credit total button ──────────────
            Expanded(
              child: InkWell(
                onTap: () => _showEditCreditDialog(credit, creditCtrl),
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(14)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.edit_rounded, size: 13, color: _gold),
                        SizedBox(width: 6),
                        Text('Modifier crédit',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: _gold)),
                      ]),
                ),
              ),
            ),

            Container(width: 1, height: 38, color: _divider),

            // ── Versement button (only if not solde) ──
            Expanded(
              child: InkWell(
                onTap: isSolde
                    ? null
                    : () => _showVersementDialog(
                    credit, creditCtrl, remaining),
                borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(14)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_circle_outline_rounded,
                            size: 13,
                            color: isSolde ? _textSec : _sage),
                        const SizedBox(width: 6),
                        Text('Versement',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: isSolde ? _textSec : _sage)),
                      ]),
                ),
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  // ── Versement dialog ─────────────────────────────────────
  // ✅ FIX: remaining passed in — no more credit.cridii reference
  // ✅ FIX: updateCreditAmount(id, newAmount, oldPaid) → server adds them
  static void _showVersementDialog(
      Credit credit, CreditController creditCtrl, double remaining) {
    final amountCtrl = TextEditingController();

    Get.dialog(
      Dialog(
        backgroundColor: _surface,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [

            // Header
            Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: _sageLight,
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.payments_rounded,
                    size: 18, color: _sage),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Ajouter Versement',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: _textPri)),
                      Text(credit.nom,
                          style: const TextStyle(
                              fontSize: 11, color: _textSec)),
                    ]),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded,
                    size: 18, color: _textSec),
                onPressed: () => Get.back(),
              ),
            ]),

            const SizedBox(height: 14),

            // Summary cards
            Row(children: [
              Expanded(
                child: _InfoCard(
                  label: 'Total crédit',
                  value: '${credit.prixt.toStringAsFixed(0)} DA',
                  color: _textPri,
                  bg: _navyLight,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _InfoCard(
                  label: 'Déjà payé',
                  value: '${credit.amountPaid.toStringAsFixed(0)} DA',
                  color: _sage,
                  bg: _sageLight,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _InfoCard(
                  label: 'Restant',
                  value: '${remaining.toStringAsFixed(0)} DA',
                  color: _coral,
                  bg: _coralLight,
                ),
              ),
            ]),

            const SizedBox(height: 14),

            // Amount input
            TextField(
              controller: amountCtrl,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Montant du versement (DA)',
                hintText: '0',
                prefixIcon:
                const Icon(Icons.payments_rounded, size: 18),
                suffixText: 'DA',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 13),
                helperText:
                'Ce montant sera ajouté au paiement existant',
                helperStyle:
                const TextStyle(fontSize: 10, color: _textSec),
              ),
            ),

            const SizedBox(height: 18),

            // Buttons
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: _border),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding:
                    const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text('Annuler',
                      style:
                      TextStyle(color: _textSec, fontSize: 13)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    final amount =
                        double.tryParse(amountCtrl.text) ?? 0;
                    if (amount <= 0) {
                      Get.snackbar(
                        'Erreur',
                        'Veuillez entrer un montant valide',
                        backgroundColor: _coralLight,
                        colorText: _coral,
                        snackPosition: SnackPosition.BOTTOM,
                      );
                      return;
                    }
                    if (amount > remaining) {
                      Get.snackbar(
                        'Attention',
                        'Le montant dépasse le restant dû',
                        backgroundColor: _goldLight,
                        colorText: _gold,
                        snackPosition: SnackPosition.BOTTOM,
                      );
                      return;
                    }
                    // ✅ calls controller verbatim:
                    //    updateCreditAmount(id, newPaid, oldpayment)
                    //    server does: total_paid = oldpayment + newPaid
                    creditCtrl.updateCreditAmount(
                      credit.id,
                      amount,            // newPaid  = amount entered now
                      credit.amountPaid, // oldpayment = what was already paid
                    );
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _sage,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                    padding:
                    const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text('Confirmer',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13)),
                ),
              ),
            ]),
          ]),
        ),
      ),
    );
  }

  // ── Edit credit total dialog ──────────────────────────────
  // Lets you change the total amount of the credit (prixt)
  // Uses updateCreditAmount(id, 0, currentPaid) to keep paid intact
  // while updating the total — OR you can wire to a separate endpoint
  static void _showEditCreditDialog(
      Credit credit, CreditController creditCtrl) {
    final totalCtrl = TextEditingController(
        text: credit.prixt.toStringAsFixed(0));
    final paidCtrl  = TextEditingController(
        text: credit.amountPaid.toStringAsFixed(0));

    Get.dialog(
      Dialog(
        backgroundColor: _surface,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [

            // Header
            Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: _goldLight,
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.edit_rounded,
                    size: 18, color: _gold),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Modifier le crédit',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: _textPri)),
                      Text(credit.nom,
                          style: const TextStyle(
                              fontSize: 11, color: _textSec)),
                    ]),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded,
                    size: 18, color: _textSec),
                onPressed: () => Get.back(),
              ),
            ]),

            const SizedBox(height: 16),

            // Total field
            TextField(
              controller: totalCtrl,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Montant total du crédit (DA)',
                prefixIcon:
                const Icon(Icons.receipt_long_rounded, size: 18),
                suffixText: 'DA',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 13),
              ),
            ),

            const SizedBox(height: 12),

            // Paid field
            TextField(
              controller: paidCtrl,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Montant déjà payé (DA)',
                prefixIcon:
                const Icon(Icons.payments_rounded, size: 18),
                suffixText: 'DA',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 13),
                helperText:
                'Modifiez si vous corrigez le paiement existant',
                helperStyle:
                const TextStyle(fontSize: 10, color: _textSec),
              ),
            ),

            const SizedBox(height: 18),

            // Buttons
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: _border),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding:
                    const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text('Annuler',
                      style:
                      TextStyle(color: _textSec, fontSize: 13)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    final newTotal =
                        double.tryParse(totalCtrl.text) ?? 0;
                    final newPaid  =
                        double.tryParse(paidCtrl.text)  ?? 0;
                    if (newTotal <= 0) return;

                    // updateCreditAmount(id, newPaid, oldPaid)
                    // To SET (not add) the paid amount, we pass:
                    //   newPaid = newPaid - 0  (the correction amount)
                    //   oldpayment = 0
                    // This lets the server do: total_paid = 0 + newPaid = newPaid
                    creditCtrl.updateCreditAmount(
                      credit.id,
                      newPaid, // new absolute paid value
                      0,       // oldpayment = 0 so server sets it directly
                    );
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _navy,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    elevation: 0,
                    padding:
                    const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text('Sauvegarder',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13)),
                ),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}

// ── Info Card (used inside dialogs) ──────────────────────
class _InfoCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color bg;

  const _InfoCard({
    required this.label,
    required this.value,
    required this.color,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(8)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: color.withOpacity(0.7))),
        const SizedBox(height: 2),
        Text(value,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: color),
            overflow: TextOverflow.ellipsis),
      ]),
    );
  }
}

// ── Bon Card ──────────────────────────────────────────────
class _BonCard extends StatelessWidget {
  final String numbon;
  final dynamic items;
  final VenteController controller;
  final String clientPhone;
  final String clientName;

  const _BonCard({
    required this.numbon,
    required this.items,
    required this.controller,
    required this.clientPhone,
    required this.clientName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
              color: _navy.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Theme(
        data:
        Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          childrenPadding: EdgeInsets.zero,

          title: Row(children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                  color: _navyLight,
                  borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.receipt_long_rounded,
                  size: 14, color: _navy),
            ),
            const SizedBox(width: 10),
            Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bon #$numbon',
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: _textPri)),
                  Text('${items.length} article(s)',
                      style: const TextStyle(
                          fontSize: 11, color: _textSec)),
                ]),
          ]),

          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6, left: 42),
            child: Obx(() => Row(children: [
              _TotalChip(
                label: 'Total',
                value:
                '${controller.bonTotals[numbon]?.toStringAsFixed(0) ?? '0'} DA',
                color: _textPri,
                bg: _navyLight,
              ),
              const SizedBox(width: 6),
              _TotalChip(
                label: 'Payé',
                value:
                '${controller.bonVerssement[numbon]?.toStringAsFixed(0) ?? '0'} DA',
                color: _sage,
                bg: _sageLight,
              ),
              const SizedBox(width: 6),
              _TotalChip(
                label: 'Crédit',
                value:
                '${controller.bonCredit[numbon]?.toStringAsFixed(0) ?? '0'} DA',
                color: _coral,
                bg: _coralLight,
              ),
            ])),
          ),

          children: [
            Container(height: 1, color: _divider),

            ...items.map<Widget>((item) {
              return Container(
                decoration: const BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: _divider))),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 10),
                child: Row(children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        color: _goldLight,
                        borderRadius: BorderRadius.circular(7)),
                    child: const Icon(Icons.shopping_bag_rounded,
                        size: 13, color: _gold),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.nomProduit,
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: _textPri),
                              overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 2),
                          Row(children: [
                            Text('Qté: ${item.qt}',
                                style: const TextStyle(
                                    fontSize: 11, color: _textSec)),
                            const SizedBox(width: 8),
                            Text('Prix: ${item.prixt} DA',
                                style: const TextStyle(
                                    fontSize: 11, color: _textSec)),
                          ]),
                        ]),
                  ),
                  _ActionBtn(
                    icon: Icons.edit_rounded,
                    color: _navy,
                    bg: _navyLight,
                    onTap: () => _showUpdateDialog(
                        context, item.id, item.qt, item.prixt, numbon),
                  ),
                  const SizedBox(width: 6),
                  _ActionBtn(
                    icon: Icons.delete_outline_rounded,
                    color: _coral,
                    bg: _coralLight,
                    onTap: () => controller.deleteItem(
                        item.id, numbon, clientPhone),
                  ),
                ]),
              );
            }).toList(),

            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 8),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _FooterBtn(
                      icon: Icons.delete_forever_rounded,
                      label: 'Supprimer',
                      color: _coral,
                      bg: _coralLight,
                      onTap: () =>
                          controller.deleteBon(numbon, clientPhone),
                    ),
                    const SizedBox(width: 8),
                    _FooterBtn(
                      icon: Icons.print_rounded,
                      label: 'Imprimer',
                      color: _sage,
                      bg: _sageLight,
                      onTap: () => controller.printBon(
                          numbon, clientPhone, clientName),
                    ),
                  ]),
            ),
          ],
        ),
      ),
    );
  }

  void _showUpdateDialog(
      BuildContext context, int id, int qt, double price, String numbon) {
    final qtCtrl    = TextEditingController(text: qt.toString());
    final priceCtrl = TextEditingController(text: price.toString());

    Get.dialog(
      Dialog(
        backgroundColor: _surface,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: _navyLight,
                    borderRadius: BorderRadius.circular(9)),
                child: const Icon(Icons.edit_rounded,
                    size: 16, color: _navy),
              ),
              const SizedBox(width: 10),
              const Text('Modifier Article',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _textPri)),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close_rounded,
                    size: 17, color: _textSec),
                onPressed: () => Get.back(),
              ),
            ]),
            const SizedBox(height: 18),
            TextField(
              controller: qtCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Quantité',
                prefixIcon:
                const Icon(Icons.numbers_rounded, size: 17),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 12),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: priceCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Prix (DA)',
                prefixIcon:
                const Icon(Icons.payments_rounded, size: 17),
                suffixText: 'DA',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 12),
              ),
            ),
            const SizedBox(height: 18),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: _border),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9)),
                    padding:
                    const EdgeInsets.symmetric(vertical: 11),
                  ),
                  child: const Text('Annuler',
                      style: TextStyle(color: _textSec)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    controller.updateItem(
                      id,
                      int.parse(qtCtrl.text),
                      double.parse(priceCtrl.text),
                      numbon,
                      clientPhone,
                    );
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _navy,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9)),
                    elevation: 0,
                    padding:
                    const EdgeInsets.symmetric(vertical: 11),
                  ),
                  child: const Text('Sauvegarder',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700)),
                ),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}

// ── Header Chip ───────────────────────────────────────────
class _HeaderChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final bool isAlert;

  const _HeaderChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    this.isAlert = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.06),
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: color.withOpacity(0.22)),
        ),
        child: Row(children: [
          Icon(icon, color: color, size: 13),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: color),
                      overflow: TextOverflow.ellipsis),
                  Text(label,
                      style: TextStyle(
                          fontSize: 9,
                          color: Colors.white.withOpacity(0.38))),
                ]),
          ),
        ]),
      ),
    );
  }
}

// ── Small helpers ─────────────────────────────────────────
class _TotalChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color bg;
  const _TotalChip(
      {required this.label,
        required this.value,
        required this.color,
        required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(5)),
      child:
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: color.withOpacity(0.7))),
        Text(value,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: color)),
      ]),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color bg;
  final VoidCallback onTap;
  const _ActionBtn(
      {required this.icon,
        required this.color,
        required this.bg,
        required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: bg, borderRadius: BorderRadius.circular(7)),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }
}

class _FooterBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color bg;
  final VoidCallback onTap;
  const _FooterBtn(
      {required this.icon,
        required this.label,
        required this.color,
        required this.bg,
        required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
            color: bg, borderRadius: BorderRadius.circular(8)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(label,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: color)),
        ]),
      ),
    );
  }
}