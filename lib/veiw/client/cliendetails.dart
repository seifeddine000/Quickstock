// screens/client_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/Model/Factureclien.dart';
import 'package:quickcounts/Model/clientCredit.dart';
import 'package:quickcounts/Model/clientModel.dart';
import 'package:quickcounts/controleur/Creditclient.dart';
import 'package:quickcounts/controleur/Facturecontroleur.dart';
import 'package:quickcounts/controleur/clientcontroleur.dart';

// ── Design tokens ──────────────────────────────────────────
const _bg         = Color(0xFFF7F4EF);
const _surface    = Color(0xFFFFFFFF);
const _navy       = Color(0xFF0B1C3F);
const _navyLight  = Color(0xFFE8EDF7);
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

class ClientDetailScreen extends StatefulWidget {
  final int clientId;
  ClientDetailScreen({required this.clientId});

  @override
  _ClientDetailScreenState createState() => _ClientDetailScreenState();
}

class _ClientDetailScreenState extends State<ClientDetailScreen> {
  final ClientController clientController = Get.find<ClientController>();
  final FactureController factureController = Get.find();
  final CreditController creditController = Get.put(CreditController());

  Client? client;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => isLoading = true);
    client = await clientController.getClientDetail(widget.clientId);
    await factureController.getFacturesByClient(widget.clientId);
    await creditController.fetchCreditsByClient(widget.clientId);
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: _bg,
        body: Center(child: CircularProgressIndicator(color: _coral, strokeWidth: 2)),
      );
    }
    if (client == null) {
      return const Scaffold(
        backgroundColor: _bg,
        body: Center(child: Text('Client non trouvé')),
      );
    }

    final hasCredit   = (client!.creditActuel ?? 0) > 0;
    final isOverLimit = client!.isOverCreditLimit;
    final isGrossiste = client!.typeClient == 'grossiste';

    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        slivers: [

          // ── STICKY HEADER ────────────────────────────────
          SliverAppBar(
            pinned: true,
            expandedHeight: 220,
            backgroundColor: _navy,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 18),
              onPressed: () => Get.back(),
            ),
            title: const Text('Fiche Client',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: _navy,
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Avatar + name
                    Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                      Container(
                        width: 56, height: 56,
                        decoration: BoxDecoration(
                          color: isOverLimit
                              ? _coral.withOpacity(0.3)
                              : Colors.white.withOpacity(0.13),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Center(
                          child: Text(
                            client!.nom.isNotEmpty
                                ? client!.nom[0].toUpperCase()
                                : '?',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(client!.fullName,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                      letterSpacing: -0.3)),
                              const SizedBox(height: 4),
                              Row(children: [
                                if (client!.telephone.isNotEmpty) ...[
                                  Icon(Icons.phone_rounded,
                                      size: 12,
                                      color: Colors.white.withOpacity(0.5)),
                                  const SizedBox(width: 4),
                                  Text(client!.telephone,
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white.withOpacity(0.6))),
                                  const SizedBox(width: 8),
                                ],
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                    isGrossiste ? 'Grossiste' : 'Détail',
                                    style: const TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white),
                                  ),
                                ),
                              ]),
                            ]),
                      ),
                    ]),

                    const SizedBox(height: 16),

                    // 3 stat tiles
                    Row(children: [
                      _HeaderStat(
                        label: 'Factures',
                        value: '${client!.totalFactures ?? 0}',
                        icon: Icons.receipt_long_rounded,
                        color: const Color(0xFF6B9FFF),
                      ),
                      const SizedBox(width: 8),
                      _HeaderStat(
                        label: 'Total Achats',
                        value:
                        '${(client!.totalAchats ?? 0).toStringAsFixed(0)} DA',
                        icon: Icons.shopping_bag_rounded,
                        color: const Color(0xFF6ECFB5),
                      ),
                      const SizedBox(width: 8),
                      _HeaderStat(
                        label: 'Crédit',
                        value:
                        '${(client!.creditActuel ?? 0).toStringAsFixed(0)} DA',
                        icon: Icons.account_balance_wallet_rounded,
                        color: isOverLimit
                            ? const Color(0xFFFF7676)
                            : hasCredit
                            ? const Color(0xFFFFCC66)
                            : Colors.white.withOpacity(0.4),
                        isAlert: isOverLimit,
                      ),
                    ]),
                  ],
                ),
              ),
            ),
          ),

          // ── ALL CONTENT AS SLIVERS ────────────────────────

          // ① Client info
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: _SectionLabel(label: 'Coordonnées'),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: _surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _border),
                ),
                child: Column(children: [
                  if (client!.prenom.isNotEmpty)
                    _InfoRow(
                        icon: Icons.person_rounded,
                        label: 'Prénom',
                        value: client!.prenom),
                  if (client!.telephone.isNotEmpty)
                    _InfoRow(
                        icon: Icons.phone_rounded,
                        label: 'Téléphone',
                        value: client!.telephone),
                  if (client!.email.isNotEmpty)
                    _InfoRow(
                        icon: Icons.email_rounded,
                        label: 'Email',
                        value: client!.email),
                  if (client!.adresse.isNotEmpty)
                    _InfoRow(
                        icon: Icons.location_on_rounded,
                        label: 'Adresse',
                        value: client!.adresse),
                  _InfoRow(
                    icon: Icons.category_rounded,
                    label: 'Type',
                    value: isGrossiste ? 'Grossiste' : 'Détail',
                    divider: false,
                  ),
                ]),
              ),
            ),
          ),

          // ② Credit limit
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: _SectionLabel(label: 'Limite de Crédit'),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isOverLimit ? _coral.withOpacity(0.35) : _border,
                  ),
                ),
                child: Column(children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Statut',
                            style: TextStyle(fontSize: 13, color: _textSec)),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: isOverLimit ? _coralLight : _sageLight,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            isOverLimit ? 'Dépassé' : 'Normal',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: isOverLimit ? _coral : _sage),
                          ),
                        ),
                      ]),
                  const SizedBox(height: 16),
                  Row(children: [
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Limite',
                                style:
                                TextStyle(fontSize: 11, color: _textSec)),
                            const SizedBox(height: 3),
                            Text(
                                '${client!.creditLimit.toStringAsFixed(2)} DA',
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: _textPri)),
                          ]),
                    ),
                    Container(width: 1, height: 36, color: _divider),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Utilisé',
                                style:
                                TextStyle(fontSize: 11, color: _textSec)),
                            const SizedBox(height: 3),
                            Text(
                              '${(client!.creditActuel ?? 0).toStringAsFixed(2)} DA',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color:
                                  isOverLimit ? _coral : _textPri),
                            ),
                          ]),
                    ),
                  ]),
                  if (client!.hasCreditLimit) ...[
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: ((client!.creditActuel ?? 0) /
                            client!.creditLimit)
                            .clamp(0.0, 1.0),
                        backgroundColor: _border,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isOverLimit ? _coral : _sage,
                        ),
                        minHeight: 7,
                      ),
                    ),
                  ],
                ]),
              ),
            ),
          ),

          // ③ Factures section label
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const _SectionLabel(label: 'Factures'),
                    Obx(() => Text(
                      '${factureController.filteredList.length} facture(s)',
                      style: const TextStyle(fontSize: 11, color: _textSec),
                    )),
                  ]),
            ),
          ),

          // ③ Factures list
          Obx(() {
            if (factureController.isLoading.value) {
              return const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Center(
                      child: CircularProgressIndicator(
                          color: _coral, strokeWidth: 2)),
                ),
              );
            }
            if (factureController.filteredList.isEmpty) {
              return SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Center(
                    child: Column(children: [
                      Container(
                        width: 60, height: 60,
                        decoration: BoxDecoration(
                            color: _navyLight,
                            borderRadius: BorderRadius.circular(14)),
                        child: const Icon(Icons.receipt_long_rounded,
                            size: 28, color: _navy),
                      ),
                      const SizedBox(height: 12),
                      const Text('Aucune facture',
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: _textPri)),
                    ]),
                  ),
                ),
              );
            }
            return SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final facture =
                    factureController.filteredList[index];
                    return _FactureRow(facture: facture);
                  },
                  childCount: factureController.filteredList.length,
                ),
              ),
            );
          }),

          // ④ Credits section label
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const _SectionLabel(label: 'Historique Crédits'),
                    Obx(() => Text(
                      '${creditController.filteredList.length} opération(s)',
                      style: const TextStyle(fontSize: 11, color: _textSec),
                    )),
                  ]),
            ),
          ),

          // ④ Credit summary card
          Obx(() => SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _navy,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(children: [
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Solde Actuel',
                              style: TextStyle(
                                  fontSize: 11,
                                  color:
                                  Colors.white.withOpacity(0.5))),
                          const SizedBox(height: 4),
                          Text(
                            '${creditController.creditSummary.value.soldeActuel.toStringAsFixed(2)} DA',
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Colors.white),
                          ),
                        ]),
                  ),
                  Container(
                      width: 1,
                      height: 36,
                      color: Colors.white.withOpacity(0.12)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Total Crédit',
                              style: TextStyle(
                                  fontSize: 10,
                                  color:
                                  Colors.white.withOpacity(0.5))),
                          const SizedBox(height: 2),
                          Text(
                            '${creditController.creditSummary.value.totalCredit.toStringAsFixed(0)} DA',
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.white),
                          ),
                        ]),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Paiements',
                              style: TextStyle(
                                  fontSize: 10,
                                  color:
                                  Colors.white.withOpacity(0.5))),
                          const SizedBox(height: 2),
                          Text(
                            '${creditController.creditSummary.value.totalPaiements.toStringAsFixed(0)} DA',
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.white),
                          ),
                        ]),
                  ),
                ]),
              ),
            ),
          )),

          // ④ Credits list
          Obx(() {
            if (creditController.isLoading.value) {
              return const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                      child: CircularProgressIndicator(
                          color: _coral, strokeWidth: 2)),
                ),
              );
            }
            if (creditController.filteredList.isEmpty) {
              return SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text('Aucune opération',
                        style: const TextStyle(
                            fontSize: 13, color: _textSec)),
                  ),
                ),
              );
            }
            return SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final credit =
                    creditController.filteredList[index];
                    return _CreditRow(credit: credit);
                  },
                  childCount: creditController.filteredList.length,
                ),
              ),
            );
          }),

          // bottom padding
          const SliverToBoxAdapter(child: SizedBox(height: 60)),
        ],
      ),
    );
  }
}

// ── Facture Row ───────────────────────────────────────────
class _FactureRow extends StatelessWidget {
  final Facture facture;
  const _FactureRow({required this.facture});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    Color statusBg;
    String statusText;

    if (facture.isPaid) {
      statusColor = _sage;  statusBg = _sageLight;  statusText = 'Payée';
    } else if (facture.isPartiallyPaid) {
      statusColor = _gold;  statusBg = _goldLight;  statusText = 'Partiel';
    } else {
      statusColor = _coral; statusBg = _coralLight; statusText = 'Impayée';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Navigate to facture detail
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(children: [
              // top row
              Row(children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                      color: _navyLight,
                      borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.receipt_long_rounded,
                      size: 14, color: _navy),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(facture.numeroFacture,
                            style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: _textPri)),
                        const SizedBox(height: 2),
                        Row(children: [
                          const Icon(Icons.calendar_today_rounded,
                              size: 10, color: _textSec),
                          const SizedBox(width: 3),
                          Text(facture.dateFacture,
                              style: const TextStyle(
                                  fontSize: 11, color: _textSec)),
                        ]),
                      ]),
                ),
                // status
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                      color: statusBg,
                      borderRadius: BorderRadius.circular(5)),
                  child: Text(statusText,
                      style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: statusColor)),
                ),
                const SizedBox(width: 8),
                // print
                InkWell(
                  onTap: () {
                    // print this facture
                  },
                  borderRadius: BorderRadius.circular(7),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        color: _coralLight,
                        borderRadius: BorderRadius.circular(7)),
                    child: const Icon(Icons.print_rounded,
                        size: 15, color: _coral),
                  ),
                ),
              ]),

              const SizedBox(height: 10),
              Container(height: 1, color: _divider),
              const SizedBox(height: 10),

              // amounts row
              Row(children: [
                _AmountCol(
                  label: 'Total',
                  value:
                  '${facture.montantTotal.toStringAsFixed(0)} DA',
                  color: _textPri,
                ),
                _AmountCol(
                  label: 'Payé',
                  value:
                  '${facture.montantPaye.toStringAsFixed(0)} DA',
                  color: _sage,
                ),
                _AmountCol(
                  label: 'Restant',
                  value:
                  '${facture.montantRestant.toStringAsFixed(0)} DA',
                  color: facture.montantRestant > 0 ? _coral : _textSec,
                ),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}

// ── Credit Row ────────────────────────────────────────────
class _CreditRow extends StatelessWidget {
  final Credit credit;
  const _CreditRow({required this.credit});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color;
    if (credit.isCredit) {
      icon = Icons.arrow_upward_rounded;   color = _coral;
    } else if (credit.isPaiement) {
      icon = Icons.arrow_downward_rounded; color = _sage;
    } else {
      icon = Icons.edit_rounded;           color = _gold;
    }

    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _divider)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: color, size: 14),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(credit.typeOperation.toUpperCase(),
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: color)),
            if (credit.numeroFacture != null) ...[
              const SizedBox(height: 1),
              Text(credit.numeroFacture!,
                  style: const TextStyle(
                      fontSize: 11, color: _textSec)),
            ],
            const SizedBox(height: 1),
            Text(credit.dateOperation,
                style: const TextStyle(fontSize: 10, color: _textSec)),
          ]),
        ),
        Text(
          '${credit.isCredit ? '+' : '-'}${credit.montant.toStringAsFixed(2)} DA',
          style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w700, color: color),
        ),
      ]),
    );
  }
}

// ── Helpers ───────────────────────────────────────────────
class _AmountCol extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _AmountCol(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontSize: 10, color: _textSec)),
        const SizedBox(height: 2),
        Text(value,
            style: TextStyle(
                fontSize: 13, fontWeight: FontWeight.w700, color: color),
            overflow: TextOverflow.ellipsis),
      ]),
    );
  }
}

class _HeaderStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final bool isAlert;

  const _HeaderStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.isAlert = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.22)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(height: 5),
          Text(value,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: color),
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 1),
          Text(label,
              style: TextStyle(
                  fontSize: 9, color: Colors.white.withOpacity(0.38))),
        ]),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(label,
        style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: _textSec,
            letterSpacing: 0.8));
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool divider;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.divider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
                color: _navyLight, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 14, color: _navy),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: const TextStyle(fontSize: 10, color: _textSec)),
            const SizedBox(height: 2),
            Text(value,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _textPri)),
          ]),
        ]),
      ),
      if (divider) Container(height: 1, color: _divider),
    ]);
  }
}