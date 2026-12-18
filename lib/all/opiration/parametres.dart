import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:qr_flutter/qr_flutter.dart';
import 'package:quickcounts/controleur/product.dart';
import 'package:quickcounts/veiw/Category/Category.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/inscri/update.dart';
import 'package:quickcounts/vesrion_check/application.dart';
import 'package:quickcounts/all/opiration/themee.dart';
import 'package:quickcounts/all/all/opiration/qr.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'dart:math' as math;

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with TickerProviderStateMixin {
  final TextEditingController _expirationController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _addProductController = TextEditingController();
  final ProductController controller = Get.put(ProductController());

  late AnimationController _animationController;
  late AnimationController _headerController;
  late Animation<double> _fadeAnimation;

  String language = 'Francer';
  double version = 1.2;
  List<String> customProducts = [];

  String? _myIp;
  List<String> _networkDevices = [];

  @override
  void initState() {
    super.initState();
    _loadPreferences();

    // Initialize animation controllers
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _headerController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _headerController.dispose();
    _expirationController.dispose();
    _quantityController.dispose();
    _addProductController.dispose();
    super.dispose();
  }

  // ===== ORIGINAL METHODS - UNCHANGED =====
  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      language = prefs.getString("langage") ?? 'Francer';
    });
  }

  Future<Map<String, dynamic>> _fetchUpdateJson() async {
    final res = await http.get(Uri.parse(
        "https://raw.githubusercontent.com/seif00dinne/version/main/version.json"));
    return jsonDecode(res.body);
  }

  Future<void> _checkForUpdates() async {
    final json = await _fetchUpdateJson();
    final latestVersion = json["version"];
    final updateContent = language == "Francer"
        ? "Nouvelle interface avec amélioration de performance et mise à jour à distance."
        : "واجهة جديدة مع تحسينات وسرعة وتحديث عن بعد.";

    if (latestVersion > AppLicationconfig.currentVersion) {
      _showUpdateDialog(json["name"], latestVersion.toString(), updateContent);
    } else {
      _showInfoDialog("✅", language == "Francer" ? "À jour" : "أنت في آخر إصدار");
    }
  }

  final box = GetStorage();

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (_) => _buildModernLanguageDialog(),
    );
  }

  // ===== FIXED LANGUAGE SETTER =====
  void _setLanguage(String langCode) async {
    final locale = Locale(langCode);
    Get.updateLocale(locale);

    // ✅ Save to GetStorage with correct key (no .tr on key name!)
    box.write("language", langCode);

    // ✅ Also save to SharedPreferences for extra persistence
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("language", langCode);
    await prefs.setString("langage", langCode); // Keep both for compatibility

    Navigator.pop(context);
    setState(() {});

    // Show success message
    Get.snackbar(
      "Success",
      "Language changed successfully",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF009688),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(16),
      borderRadius: 15,
      icon: const Icon(Icons.check_circle, color: Colors.white),
    );
  }

  Future<void> _scanNetworkDart3Safe() async {
    final info = NetworkInfo();
    String? ip = await info.getWifiIP();

    setState(() {
      _myIp = ip;
      _networkDevices.clear();
    });

    if (ip != null) {
      final subnet = ip.substring(0, ip.lastIndexOf('.'));
      for (int i = 1; i < 255; i++) {
        final host = '$subnet.$i';
        Socket.connect(host, 80, timeout: const Duration(milliseconds: 200))
            .then((socket) {
          setState(() {
            _networkDevices.add(host);
          });
          socket.destroy();
        }).catchError((e) {
          // ignore unreachable IPs
        });
      }
    }
  }

  void _showUpdateDialog(String name, String version, String content) {
    showDialog(
      context: context,
      builder: (_) => _buildModernDialog(
        title: "$name $version",
        content: content,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text("Annuler".tr),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text("Mise à jour".tr),
                  content: update(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF009688),
            ),
            child: Text("Mettre à jour".tr, style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (_) => _buildModernDialog(
        title: title,
        content: content,
        actions: [
          ElevatedButton(
            child: Text("Fermer".tr, style: TextStyle(color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF009688),
            ),
            onPressed: () => Navigator.of(context).pop(),
          )
        ],
      ),
    );
  }

  void _showBottomInputSheet(String title, TextEditingController controller) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _buildModernBottomSheet(title, controller),
    );
  }

  void _showNetworkInfoDialog() {
    final qrData = StringBuffer();
    qrData.writeln("$_myIp");
    for (var ip in _networkDevices) {
      qrData.writeln(ip);
    }

    showDialog(
      context: context,
      builder: (_) => _buildNetworkDialog(qrData.toString()),
    );
  }

  // ===== MODERN UI BUILDERS =====

  Widget _buildModernDialog({
    required String title,
    required String content,
    required List<Widget> actions,
  }) {
    const primaryTeal = Color(0xFF009688);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      elevation: 10,
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: primaryTeal.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                title.contains("✅") ? Icons.check_circle : Icons.info,
                color: primaryTeal,
                size: 40,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Text(
              content,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[700],
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: actions,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernLanguageDialog() {
    const primaryTeal = Color(0xFF009688);

    final languages = [
      {'code': 'en', 'name': 'English', 'flag': '🇬🇧'},
      {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
      {'code': 'ar', 'name': 'العربية', 'flag': '🇩🇿'},
    ];

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryTeal, primaryTeal.withOpacity(0.7)],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.language, color: Colors.white, size: 35),
            ),
            const SizedBox(height: 20),
            Text(
              "Choisissez la langue".tr,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 25),
            ...languages.map((lang) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () => _setLanguage(lang['code']!),
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey[200]!, width: 1.5),
                    ),
                    child: Row(
                      children: [
                        Text(lang['flag']!, style: TextStyle(fontSize: 32)),
                        const SizedBox(width: 16),
                        Text(
                          lang['name']!,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildModernBottomSheet(String title, TextEditingController controller) {
    const primaryTeal = Color(0xFF009688);

    return Container(
      margin: const EdgeInsets.all(20),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 30,
        left: 30,
        right: 30,
        top: 30,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryTeal.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.edit, color: primaryTeal, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: "Entrez une valeur".tr,
              filled: true,
              fillColor: Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: primaryTeal, width: 2),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              controller.clear();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryTeal,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 5,
            ),
            child: Text(
              "Confirmer".tr,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkDialog(String qrData) {
    const primaryTeal = Color(0xFF009688);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: Container(
        constraints: BoxConstraints(maxWidth: 400, maxHeight: 600),
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryTeal, primaryTeal.withOpacity(0.7)],
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.wifi, color: Colors.white, size: 35),
            ),
            const SizedBox(height: 20),
            Text(
              "Informations réseau".tr,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow(Icons.router, "IP locale:".tr, _myIp ?? "N/A"),
                    const SizedBox(height: 15),
                    Text(
                      "Appareils détectés sur le réseau:".tr,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 10),
                    ..._networkDevices.map((ip) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: _buildDeviceChip(ip),
                    )),
                    const SizedBox(height: 20),
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: primaryTeal, width: 2),
                        ),
                        child: QrImageView(
                          data: qrData,
                          size: 180.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryTeal,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text("Fermer".tr, style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    const primaryTeal = Color(0xFF009688);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: primaryTeal.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: primaryTeal, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceChip(String ip) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Icon(Icons.devices, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            ip,
            style: TextStyle(
              fontSize: 13,
              color: Colors.black87,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF009688);
    const darkTeal = Color(0xFF00796B);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // ===== ANIMATED HEADER =====
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: primaryTeal,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  // Gradient background
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [primaryTeal, darkTeal],
                      ),
                    ),
                  ),
                  // Animated pattern
                  AnimatedBuilder(
                    animation: _headerController,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: SettingsHeaderPainter(_headerController.value),
                        size: Size.infinite,
                      );
                    },
                  ),
                  // Content
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                          ),
                          child: const Icon(
                            Icons.settings,
                            size: 50,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          "Paramètres".tr,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== SETTINGS CONTENT =====
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // General Section
                      _buildSectionHeader(Icons.tune, "Général".tr, primaryTeal),
                      const SizedBox(height: 12),
                      _buildModernCard([
                        _buildModernTile(
                          icon: Icons.date_range,
                          title: "Définir la durée d'expiration".tr,
                          iconColor: const Color(0xFF6366F1),
                          onTap: () => _showBottomInputSheet(
                            "Nombre de mois entre deux dates".tr,
                            _expirationController,
                          ),
                        ),
                        _buildDivider(),
                        _buildModernTile(
                          icon: Icons.inventory_2,
                          title: "Quantité restante".tr,
                          iconColor: const Color(0xFFEC4899),
                          onTap: () => _showBottomInputSheet(
                            "Quantité du produit restante".tr,
                            _quantityController,
                          ),
                        ),
                        _buildDivider(),
                        _buildModernTile(
                          icon: Icons.category,
                          title: "Category".tr,
                          iconColor: const Color(0xFFFF9800),
                          onTap: () => Get.to(CategoryView()),
                        ),
                      ]),

                      const SizedBox(height: 30),

                      // Appearance Section
                      _buildSectionHeader(
                          Icons.palette, "Apparence".tr, primaryTeal),
                      const SizedBox(height: 12),
                      _buildModernCard([
                        _buildModernTile(
                          icon: Icons.color_lens,
                          title: "Thème".tr,
                          iconColor: const Color(0xFF9C27B0),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => themee()),
                          ),
                        ),
                        _buildDivider(),
                        _buildModernTile(
                          icon: Icons.language,
                          title: "Langue".tr,
                          iconColor: const Color(0xFF2196F3),
                          onTap: _showLanguageDialog,
                        ),
                      ]),

                      const SizedBox(height: 30),

                      // Updates & Tools Section
                      _buildSectionHeader(
                          Icons.system_update, "Mises à jour".tr, primaryTeal),
                      const SizedBox(height: 12),
                      _buildModernCard([
                        _buildModernTile(
                          icon: Icons.system_update,
                          title: "Vérifier les mises à jour".tr,
                          iconColor: const Color(0xFF4CAF50),
                          onTap: _checkForUpdates,
                        ),
                        _buildDivider(),
                        _buildModernTile(
                          icon: Icons.qr_code,
                          title: "QR Code".tr,
                          iconColor: primaryTeal,
                          onTap: () => showDialog(
                            context: context,
                            builder: (_) => AlertDialog(content: My_qr()),
                          ),
                        ),
                        _buildDivider(),
                        _buildModernTile(
                          icon: Icons.network_check,
                          title: "Infos réseau (IP & appareils)".tr,
                          iconColor: const Color(0xFFFF5722),
                          onTap: () async {
                            await _scanNetworkDart3Safe();
                            _showNetworkInfoDialog();
                          },
                        ),
                        _buildDivider(),
                        _buildModernTile(
                          icon: Icons.cloud_download,
                          title: "Export Database".tr,
                          iconColor: const Color(0xFF00BCD4),
                          onTap: () async {
                            // controller.downloadSqlBackup();
                          },
                        ),
                      ]),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ===== UI COMPONENTS =====

  Widget _buildSectionHeader(IconData icon, String title, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildModernCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildModernTile({
    required IconData icon,
    required String title,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey[400], size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Divider(height: 1, color: Colors.grey[200]),
    );
  }
}

// ===== ANIMATED HEADER PAINTER =====
class SettingsHeaderPainter extends CustomPainter {
  final double animationValue;

  SettingsHeaderPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white.withOpacity(0.05);

    // Draw animated circles
    for (int i = 0; i < 5; i++) {
      final offset = animationValue * 2 * math.pi + i * math.pi / 2;
      final x = size.width * (0.2 + i * 0.15) +
          math.sin(offset) * 30;
      final y = size.height * 0.5 + math.cos(offset) * 40;
      canvas.drawCircle(Offset(x, y), 40 + i * 10, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}