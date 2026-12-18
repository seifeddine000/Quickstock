import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quickcounts/controleur/product.dart';

class Totalcard extends StatelessWidget {
  Totalcard({super.key});

  final ProductController dashController = Get.put(ProductController());

  // ── Design tokens (same as Dashbord) ───────────────────────────────────────
  static const _ink = Color(0xFF111827);
  static const _line = Color(0xFFE5E7EB);
  static const _text2 = Color(0xFF4B5563);
  static const _muted = Color(0xFF9CA3AF);
  static const _primary = Color(0xFF1E40AF);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final total = dashController.totalPrice.value.toStringAsFixed(2);
      final count = dashController.products.value.length;

      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: _line),
        ),
        clipBehavior: Clip.antiAlias,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Nombre d'articles ─────────────────────────────────────────
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Product".tr,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: _text2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "$count",
                      style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: _ink,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
              const VerticalDivider(width: 1, color: _line),

              // ── Total (élément principal) ─────────────────────────────────
              Expanded(
                child: Container(
                  color: _primary,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total".tr,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFC7D2F0),
                        ),
                      ),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            "$total ${"DA".tr}",
                            style: GoogleFonts.inter(
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              fontFeatures: const [
                                FontFeature.tabularFigures()
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}