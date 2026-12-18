import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/controleur/Pdfgerater.dart';
import 'package:quickcounts/controleur/dashbord.dart';
import 'package:quickcounts/controleur/product.dart';
import 'package:quickcounts/inscri/datarecherche.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SearchOption extends StatefulWidget {
  const SearchOption({super.key});

  @override
  State<SearchOption> createState() => _SearchOptionState();
}

class _SearchOptionState extends State<SearchOption> {
  final DashController dashbordcontroleur = Get.put(DashController());
  final generatpdf pdfcontroleur = Get.put(generatpdf());
  final ProductController controller = Get.put(ProductController());

  // ── Design tokens ──────────────────────────────────────────────────────────
  static const _primary      = Color(0xFF1A56DB);
  static const _primaryLight = Color(0xFFEBF2FF);
  static const _success      = Color(0xFF0E9F6E);
  static const _successLight = Color(0xFFDEF7EC);
  static const _warning      = Color(0xFFD97706);
  static const _warningLight = Color(0xFFFFF8E1);
  static const _border       = Color(0xFFE5E7EB);
  static const _textPrimary  = Color(0xFF111928);
  static const _textSecondary = Color(0xFF6B7280);

  Future<void> _updateSearchType(String type) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('type_de_recherche', type);
    setState(() {
      dashbordcontroleur.val_switch1 = type == 'nom';
      dashbordcontroleur.val_switch2 = type == 'prix';
      dashbordcontroleur.val_switch3 = type == 'Ref';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _buildPillToggle(
          icon: Icons.inventory_2_outlined,
          label: "Name".tr,
          value: dashbordcontroleur.val_switch1,
          activeColor: _primary,
          activeBg: _primaryLight,
          onTap: () => _updateSearchType('nom'),
        ),
        const SizedBox(width: 8),
        _buildPillToggle(
          icon: Icons.attach_money_rounded,
          label: "Price".tr,
          value: dashbordcontroleur.val_switch2,
          activeColor: _success,
          activeBg: _successLight,
          onTap: () => _updateSearchType('prix'),
        ),
        const SizedBox(width: 8),
        _buildPillToggle(
          icon: Icons.label_outline_rounded,
          label: "Référence".tr,
          value: dashbordcontroleur.val_switch3,
          activeColor: _warning,
          activeBg: _warningLight,
          onTap: () => _updateSearchType('Ref'),
        ),
      ],
    );
  }

  Widget _buildPillToggle({
    required IconData icon,
    required String label,
    required bool value,
    required Color activeColor,
    required Color activeBg,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: value ? activeBg : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: value ? activeColor.withOpacity(0.4) : _border,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: value ? activeColor : _textSecondary),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: value ? activeColor : _textSecondary,
              ),
            ),
            const SizedBox(width: 8),
            // Mini toggle dot
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: value ? activeColor : _border,
              ),
            ),
          ],
        ),
      ),
    );
  }
}