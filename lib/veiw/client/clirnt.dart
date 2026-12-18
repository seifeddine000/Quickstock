// screens/clients_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:quickcounts/Model/clientModel.dart';
import 'package:quickcounts/controleur/boneorginal.dart';
import 'package:quickcounts/controleur/clientcontroleur.dart';
import 'package:quickcounts/veiw/client/Facture.dart';
import 'package:quickcounts/veiw/client/addclient.dart';

// ── Luxury Refined Palette ────────────────────────────────
const _ink        = Color(0xFF0E0F11);   // near-black
const _charcoal   = Color(0xFF1C1E22);   // card/surface dark
const _graphite   = Color(0xFF2A2D33);   // borders, dividers
const _ash        = Color(0xFF3D4148);   // muted elements
const _smoke      = Color(0xFF8A8F99);   // secondary text
const _silver     = Color(0xFFBDC3CC);   // tertiary / labels
const _parchment  = Color(0xFFF5F2EC);   // warm white body bg
const _ivory      = Color(0xFFFFFFFF);
const _gold       = Color(0xFFB8962E);   // single accent — aged gold
const _goldLight  = Color(0xFFF5EDD4);
const _goldBright = Color(0xFFD4A843);
const _danger     = Color(0xFFC0392B);
const _dangerDim  = Color(0xFF2D0F0D);
const _success    = Color(0xFF2E7D5E);
const _successDim = Color(0xFF0D2D1E);
// ──────────────────────────────────────────────────────────

class ClientsScreen extends StatelessWidget {
  final ClientController controller = Get.put(ClientController());

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _parchment,
        body: Column(children: [
          _Header(controller: controller),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(
                      color: _gold, strokeWidth: 1.5),
                );
              }
              if (controller.filteredList.isEmpty) {
                return const _EmptyState();
              }
              return _ClientTable(controller: controller);
            }),
          ),
        ]),
      ),
    );
  }
}

// ── Header ────────────────────────────────────────────────
class _Header extends StatelessWidget {
  final ClientController controller;
  const _Header({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _ink,
      child: SafeArea(
        bottom: false,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // ── Top bar ──────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 20, 20, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // eyebrow label
                      Row(children: [
                        Container(width: 16, height: 1, color: _gold),
                        const SizedBox(width: 8),
                        Text('RÉPERTOIRE',
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: _gold,
                                letterSpacing: 3.0)),
                      ]),
                      const SizedBox(height: 8),
                      const Text('Clients',
                          style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w300,
                              color: _ivory,
                              letterSpacing: -1.5,
                              height: 1.0)),
                      const SizedBox(height: 6),
                      Obx(() => Text(
                        '${controller.filteredList.length} enregistrements',
                        style: TextStyle(
                            fontSize: 12,
                            color: _smoke,
                            letterSpacing: 0.3),
                      )),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // New client button
                _GoldButton(
                  label: 'Nouveau client',
                  icon: Icons.add,
                  onTap: () => Get.to(() => AddEditClientScreen()),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ── KPI strip ────────────────────────────────
          Obx(() => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: IntrinsicHeight(
              child: Row(children: [
                _KpiCell(
                  value: '${controller.totalCredit.toStringAsFixed(0)} DA',
                  label: 'Crédit total',
                  accent: _goldBright,
                ),
                _KpiDivider(),
                _KpiCell(
                  value: '${controller.clientsWithCredit}',
                  label: 'Avec crédit',
                  accent: _silver,
                ),
                _KpiDivider(),
                _KpiCell(
                  value: '${controller.clientsOverLimit}',
                  label: 'Dépassement',
                  accent: controller.clientsOverLimit > 0
                      ? const Color(0xFFE05555)
                      : _ash,
                  alert: controller.clientsOverLimit > 0,
                ),
              ]),
            ),
          )),

          const SizedBox(height: 20),

          // ── Search + filter row ───────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 0, 20, 0),
            child: Row(children: [
              Expanded(
                child: _SearchField(controller: controller),
              ),
              const SizedBox(width: 10),
              _FilterDropdown(controller: controller),
            ]),
          ),

          const SizedBox(height: 16),

          // ── Column headers ────────────────────────────
          Container(
            color: _charcoal,
            padding: const EdgeInsets.fromLTRB(28, 10, 20, 10),
            child: Row(children: [
              const SizedBox(width: 44),
              _ColHeader('CLIENT', flex: 5, align: TextAlign.left),
              _ColHeader('FACTURES', flex: 2, align: TextAlign.center),
              _ColHeader('ACHATS', flex: 2, align: TextAlign.center),
              _ColHeader('CRÉDIT', flex: 2, align: TextAlign.right),
              const SizedBox(width: 28),
            ]),
          ),
          Container(height: 1, color: _graphite),
        ]),
      ),
    );
  }
}

// ── Client Table ──────────────────────────────────────────
class _ClientTable extends StatelessWidget {
  final ClientController controller;
  const _ClientTable({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _parchment,
      child: ListView.builder(
        padding: const EdgeInsets.only(bottom: 80),
        itemCount: controller.filteredList.length,
        itemBuilder: (context, index) {
          final client = controller.filteredList[index];
          return _ClientRow(
            client: client,
            controller: controller,
            index: index,
          );
        },
      ),
    );
  }
}

// ── Client Row ────────────────────────────────────────────
class _ClientRow extends StatelessWidget {
  final Client client;
  final ClientController controller;
  final int index;
  const _ClientRow({
    required this.client,
    required this.controller,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final hasCredit   = (client.creditActuel ?? 0) > 0;
    final isOverLimit = client.isOverCreditLimit;
    final isGrossiste = client.typeClient == 'grossiste';
    final isEven      = index % 2 == 0;

    return Container(
      decoration: BoxDecoration(
        color: isOverLimit
            ? const Color(0xFFFDF1F0)
            : isEven
            ? _ivory
            : const Color(0xFFFBF9F5),
        border: Border(
          bottom: BorderSide(color: const Color(0xFFEAE7E1), width: 1),
          left: isOverLimit
              ? const BorderSide(color: _danger, width: 3)
              : BorderSide.none,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            final vc = Get.put(VenteController());
            vc.fetchFacture(client.telephone);
            Get.to(() => FactureScreen(
              clientPhone: client.telephone,
              clientName:  client.fullName,
            ));
          },
          hoverColor: const Color(0xFFF0EDE5),
          splashColor: _goldLight.withOpacity(0.4),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 14, 20, 14),
            child: Row(children: [

              // ── Avatar ────────────────────────────────
              _Avatar(
                letter: client.nom.isNotEmpty
                    ? client.nom[0].toUpperCase()
                    : '?',
                isOverLimit: isOverLimit,
              ),
              const SizedBox(width: 14),

              // ── Name + meta ───────────────────────────
              Expanded(
                flex: 5,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Flexible(
                          child: Text(client.fullName,
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: _ink,
                                  letterSpacing: -0.2),
                              overflow: TextOverflow.ellipsis),
                        ),
                        const SizedBox(width: 8),
                        _TypePill(isGrossiste: isGrossiste),
                      ]),
                      const SizedBox(height: 3),
                      Row(children: [
                        if (client.telephone.isNotEmpty) ...[
                          Icon(Icons.phone_outlined,
                              size: 11, color: _smoke),
                          const SizedBox(width: 3),
                          Text(client.telephone,
                              style: const TextStyle(
                                  fontSize: 11,
                                  color: _smoke,
                                  letterSpacing: 0.2)),
                        ],
                        if (isOverLimit) ...[
                          const SizedBox(width: 10),
                          Icon(Icons.warning_rounded,
                              size: 11, color: _danger),
                          const SizedBox(width: 3),
                          Text(
                            'Limite: ${client.creditLimit.toStringAsFixed(0)} DA',
                            style: const TextStyle(
                                fontSize: 10,
                                color: _danger,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ]),
                    ]),
              ),

              // ── Factures ──────────────────────────────
              Expanded(
                flex: 2,
                child: Center(
                  child: Text(
                    '${client.totalFactures ?? 0}',
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: _ink),
                  ),
                ),
              ),

              // ── Achats ────────────────────────────────
              Expanded(
                flex: 2,
                child: Center(
                  child: Text(
                    '${(client.totalAchats ?? 0).toStringAsFixed(0)} DA',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: _ash),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),

              // ── Crédit ────────────────────────────────
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: hasCredit
                      ? Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: isOverLimit
                          ? _danger.withOpacity(0.08)
                          : _goldLight,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: isOverLimit
                            ? _danger.withOpacity(0.3)
                            : _gold.withOpacity(0.4),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      '${(client.creditActuel ?? 0).toStringAsFixed(0)} DA',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: isOverLimit ? _danger : _gold,
                          letterSpacing: 0.2),
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                      : Text('—',
                      style: TextStyle(
                          fontSize: 14, color: _silver)),
                ),
              ),

              const SizedBox(width: 4),

              // ── Actions ───────────────────────────────
              _RowMenu(client: client, controller: controller),
            ]),
          ),
        ),
      ),
    );
  }
}

// ── Avatar ────────────────────────────────────────────────
class _Avatar extends StatelessWidget {
  final String letter;
  final bool isOverLimit;
  const _Avatar({required this.letter, required this.isOverLimit});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34, height: 34,
      decoration: BoxDecoration(
        color: isOverLimit ? _danger.withOpacity(0.1) : _ink,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isOverLimit ? _danger.withOpacity(0.4) : _graphite,
        ),
      ),
      child: Center(
        child: Text(letter,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isOverLimit ? _danger : _goldBright,
                letterSpacing: 0)),
      ),
    );
  }
}

// ── Type Pill ─────────────────────────────────────────────
class _TypePill extends StatelessWidget {
  final bool isGrossiste;
  const _TypePill({required this.isGrossiste});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(
          color: isGrossiste ? _gold.withOpacity(0.5) : const Color(0xFFBDC3CC).withOpacity(0.4),
        ),
      ),
      child: Text(
        isGrossiste ? 'GROSSISTE' : 'DÉTAIL',
        style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w700,
            color: isGrossiste ? _gold : _smoke,
            letterSpacing: 1.0),
      ),
    );
  }
}

// ── Row Menu ──────────────────────────────────────────────
class _RowMenu extends StatelessWidget {
  final Client client;
  final ClientController controller;
  const _RowMenu({required this.client, required this.controller});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_horiz_rounded, color: _silver, size: 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 8,
      color: _charcoal,
      onSelected: (value) {
        if (value == 'edit') {
          Get.to(() => AddEditClientScreen(client: client));
        } else if (value == 'delete') {
          _showDeleteDialog(context, client, controller);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'edit',
          child: Row(children: [
            Icon(Icons.edit_outlined, size: 14, color: _silver),
            const SizedBox(width: 10),
            const Text('Modifier',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: _ivory)),
          ]),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(children: [
            const Icon(Icons.delete_outline_rounded,
                size: 14, color: Color(0xFFE05555)),
            const SizedBox(width: 10),
            const Text('Supprimer',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFE05555))),
          ]),
        ),
      ],
    );
  }

  void _showDeleteDialog(
      BuildContext context, Client client, ClientController controller) {
    Get.dialog(
      Dialog(
        backgroundColor: _charcoal,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                  color: _dangerDim,
                  borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.delete_outline_rounded,
                  color: Color(0xFFE05555), size: 22),
            ),
            const SizedBox(height: 16),
            const Text('Supprimer le client',
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: _ivory)),
            const SizedBox(height: 8),
            Text(
              'Cette action est irréversible.\n${client.fullName} sera définitivement supprimé.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 13, color: _smoke, height: 1.6),
            ),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Get.back(),
                  style: TextButton.styleFrom(
                    padding:
                    const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: _graphite)),
                  ),
                  child: const Text('Annuler',
                      style: TextStyle(
                          color: _smoke,
                          fontWeight: FontWeight.w500)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                    controller.deleteClient(client.id);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _danger,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                    padding:
                    const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text('Supprimer',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white)),
                ),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}

// ── Empty State ───────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72, height: 72,
              decoration: BoxDecoration(
                  color: _ink,
                  borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.people_outline_rounded,
                  size: 30, color: _ash),
            ),
            const SizedBox(height: 20),
            const Text('Aucun client trouvé',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: _ink,
                    letterSpacing: -0.3)),
            const SizedBox(height: 6),
            const Text('Ajoutez votre premier client',
                style: TextStyle(
                    fontSize: 13, color: _smoke, letterSpacing: 0.2)),
          ]),
    );
  }
}

// ── Search Field ──────────────────────────────────────────
class _SearchField extends StatelessWidget {
  final ClientController controller;
  const _SearchField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: _charcoal,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _graphite),
      ),
      child: TextField(
        onChanged: (v) => controller.searchClients(v),
        style: const TextStyle(
            color: _ivory, fontSize: 13, letterSpacing: 0.1),
        decoration: InputDecoration(
          hintText: 'Rechercher un client...',
          hintStyle:
          const TextStyle(color: _ash, fontSize: 13),
          prefixIcon:
          const Icon(Icons.search, color: _ash, size: 17),
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(vertical: 11),
        ),
      ),
    );
  }
}

// ── Filter Dropdown ───────────────────────────────────────
class _FilterDropdown extends StatelessWidget {
  final ClientController controller;
  const _FilterDropdown({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: _charcoal,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _graphite),
      ),
      child: DropdownButton<String>(
        value: controller.filterType.value,
        dropdownColor: _charcoal,
        icon: const Icon(Icons.keyboard_arrow_down_rounded,
            color: _ash, size: 16),
        underline: const SizedBox(),
        style: const TextStyle(
            color: _ivory, fontSize: 12, letterSpacing: 0.2),
        items: const [
          DropdownMenuItem(value: 'all',         child: Text('Tous')),
          DropdownMenuItem(value: 'with_credit', child: Text('Avec crédit')),
          DropdownMenuItem(value: 'over_limit',  child: Text('Dépassement')),
        ],
        onChanged: (v) {
          if (v != null) controller.setFilterType(v);
        },
      ),
    ));
  }
}

// ── Gold Button ───────────────────────────────────────────
class _GoldButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _GoldButton(
      {required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: _gold,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: _ink, size: 16),
          const SizedBox(width: 7),
          Text(label,
              style: const TextStyle(
                  color: _ink,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                  letterSpacing: 0.3)),
        ]),
      ),
    );
  }
}

// ── KPI Cell ─────────────────────────────────────────────
class _KpiCell extends StatelessWidget {
  final String value;
  final String label;
  final Color accent;
  final bool alert;
  const _KpiCell({
    required this.value,
    required this.label,
    required this.accent,
    this.alert = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w300,
                      color: accent,
                      letterSpacing: -0.5),
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text(label,
                  style: const TextStyle(
                      fontSize: 10,
                      color: _smoke,
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.w500)),
            ]),
      ),
    );
  }
}

class _KpiDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 36, color: _graphite,
          margin: const EdgeInsets.symmetric(horizontal: 20));
}

// ── Column Header ─────────────────────────────────────────
class _ColHeader extends StatelessWidget {
  final String text;
  final int flex;
  final TextAlign align;
  const _ColHeader(this.text, {required this.flex, required this.align});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(text,
          textAlign: align,
          style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: _ash,
              letterSpacing: 1.2)),
    );
  }
}