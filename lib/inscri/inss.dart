import 'dart:convert';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;

import 'dart:async';
import 'dart:math' as math;

import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quickcounts/inscri/inscrption.dart';

class ins extends StatefulWidget {
  const ins({Key? key}) : super(key: key);

  @override
  _insState createState() => _insState();
}

class _insState extends State<ins> with TickerProviderStateMixin {
  // Animation Controllers
  late AnimationController _backgroundController;
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late AnimationController _particleController;
  late AnimationController _rotateController;
  late AnimationController _scaleController;

  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  // Step tracking - 4 STEPS (Language is Step 1)
  int currentStep = 0;
  final int totalSteps = 4;

  // Language selection
  String selectedLanguage = 'English';
  String selectedLanguageCode = 'en';
  final List<Map<String, String>> languages = [
    {'code': 'en', 'name': 'English', 'flag': '🇬🇧', 'greeting': 'Hello'},
    {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷', 'greeting': 'Bonjour'},
    {'code': 'ar', 'name': 'العربية', 'flag': '🇩🇿', 'greeting': 'مرحبا'},
  ];

  // Original methods - UNCHANGED
  addinforamtion() async {
    SharedPreferences inf = await SharedPreferences.getInstance();
    SharedPreferences inff = await SharedPreferences.getInstance();
    SharedPreferences infff = await SharedPreferences.getInstance();
    SharedPreferences logo = await SharedPreferences.getInstance();
    SharedPreferences NIF = await SharedPreferences.getInstance();
    SharedPreferences SIF = await SharedPreferences.getInstance();
    SharedPreferences RCN = await SharedPreferences.getInstance();
    SharedPreferences Adrasse = await SharedPreferences.getInstance();
    SharedPreferences lang = await SharedPreferences.getInstance();

    inf.setString("boutique", Text1.text);
    inff.setString("telephone", Text2.text);
    infff.setString("facebook", Text3.text);
    logo.setString("logo", photo);
    RCN.setString("RCN", RCN1.text);
    NIF.setString("NIF", NIF1.text);
    SIF.setString("SIF", SIF1.text);
    Adrasse.setString("adrasse", adrasse.text);
    lang.setString("language", selectedLanguage);
    lang.setString("languageCode", selectedLanguageCode);
  }

  typedeboutique(type) async {
    SharedPreferences mot = await SharedPreferences.getInstance();
    mot.setString("typedeboutique", type);
  }

  var vir;
  ent() async {
    vir = "yes";
    SharedPreferences inf = await SharedPreferences.getInstance();
    inf.setString("vir", vir);
  }

  var photo;

  bool pass = true;
  late List test;
  Future gedata() async {
    var response =
    await http.get(Uri.parse("http://localhost/jam3iya/user.php"));
    var responsebody = jsonDecode(response.body);
    test = responsebody;

    return responsebody;
  }

  Future adddata(text1, text2, text4) async {}
  var valuechose;
  List listitem = ["telphone", 'vetement', "Cosmitique"];

  Color pickerColor = const Color(0xff443a49);
  var currentColor;
  void changeColor(Color color) {
    setState(() => pickerColor = color);
  }

  getboutique() async {
    SharedPreferences boutiquee = await SharedPreferences.getInstance();
    vir = boutiquee.getString("vir");
    if (vir == "yes") {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => LoginScreen()));
    }
  }

  @override
  void initState() {
    super.initState();

    getboutique();

    // Initialize animation controllers
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 30),
      vsync: this,
    )..repeat();

    _particleController = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat();

    _rotateController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();

    _scaleController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutQuart,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutBack,
    ));

    // Start initial animations
    Future.delayed(const Duration(milliseconds: 100), () {
      _slideController.forward();
      _fadeController.forward();
    });
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _slideController.dispose();
    _fadeController.dispose();
    _particleController.dispose();
    _rotateController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  // Animate step transitions
  void _nextStep() {
    if (currentStep < totalSteps - 1) {
      _slideController.reset();
      _fadeController.reset();
      setState(() {
        currentStep++;
      });
      _slideController.forward();
      _fadeController.forward();
    }
  }

  void _previousStep() {
    if (currentStep > 0) {
      _slideController.reset();
      _fadeController.reset();
      setState(() {
        currentStep--;
      });
      _slideController.forward();
      _fadeController.forward();
    }
  }

  TextEditingController Text1 = TextEditingController();
  TextEditingController Text2 = TextEditingController();
  TextEditingController Text3 = TextEditingController();
  TextEditingController NIF1 = TextEditingController();
  TextEditingController SIF1 = TextEditingController();
  TextEditingController RCN1 = TextEditingController();
  TextEditingController adrasse = TextEditingController();
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF009688);
    const darkTeal = Color(0xFF00796B);
    const lightTeal = Color(0xFF80CBC4);
    const accentPurple = Color(0xFF6366F1);
    const accentPink = Color(0xFFEC4899);

    return Scaffold(
      body: Stack(
        children: [
          // ===== ANIMATED PATTERN BACKGROUND =====
          PatternBackground(
            controller: _backgroundController,
            rotateController: _rotateController,
          ),

          // ===== GRADIENT OVERLAY =====
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  primaryTeal.withOpacity(0.05),
                  accentPurple.withOpacity(0.03),
                  accentPink.withOpacity(0.02),
                ],
              ),
            ),
          ),

          // ===== FLOATING ORBS =====
          ...List.generate(
            6,
                (index) => FloatingOrb(
              controller: _particleController,
              index: index,
            ),
          ),

          // ===== MAIN CONTENT =====
          SafeArea(
            child: Column(
              children: [
                // ===== TOP BAR WITH LOGO AND PROGRESS =====
                _buildTopBar(),

                // ===== MAIN FORM CARD =====
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: ScaleTransition(
                          scale: _scaleAnimation,
                          child: SlideTransition(
                            position: _slideAnimation,
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.85,
                              constraints: const BoxConstraints(maxWidth: 650),
                              child: _buildMainCard(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== TOP BAR =====
  Widget _buildTopBar() {
    const primaryTeal = Color(0xFF009688);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: Row(
        children: [
          // Logo
          GestureDetector(
            onTap: () async {
              FilePickerResult? result = await FilePicker.platform.pickFiles(
                type: FileType.custom,
                allowedExtensions: ['jpg', 'png', 'gif'],
              );
              setState(() {
                photo = result?.paths.first;
              });
            },
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [primaryTeal, primaryTeal.withOpacity(0.7)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: primaryTeal.withOpacity(0.3),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: photo == null
                        ? Icon(Icons.store, color: Colors.white, size: 28)
                        : Image.file(File("$photo"), fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'QuickStock',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: primaryTeal,
                      ),
                    ),
                    Text(
                      'Business Setup',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          // Circular Progress Indicator
          _buildCircularProgress(),
        ],
      ),
    );
  }

  // ===== CIRCULAR PROGRESS =====
  Widget _buildCircularProgress() {
    const primaryTeal = Color(0xFF009688);
    const accentPurple = Color(0xFF6366F1);
    final progress = (currentStep + 1) / totalSteps;

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 60,
          height: 60,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 5,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(
              currentStep == totalSteps - 1 ? primaryTeal : accentPurple,
            ),
          ),
        ),
        Text(
          '${currentStep + 1}/$totalSteps',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  // ===== MAIN CARD =====
  Widget _buildMainCard() {
    const primaryTeal = Color(0xFF009688);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: primaryTeal.withOpacity(0.15),
            blurRadius: 50,
            spreadRadius: 10,
            offset: const Offset(0, 20),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(35),
        child: Column(
          children: [
            // Animated progress dots
            _buildProgressDots(),
            // Form content
            Padding(
              padding: const EdgeInsets.fromLTRB(50, 30, 50, 50),
              child: Form(
                key: formkey,
                child: Column(
                  children: [
                    _buildStepContent(),
                    const SizedBox(height: 40),
                    _buildNavigationButtons(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== PROGRESS DOTS =====
  Widget _buildProgressDots() {
    const primaryTeal = Color(0xFF009688);
    const accentPurple = Color(0xFF6366F1);
    const accentPink = Color(0xFFEC4899);

    final colors = [accentPurple, primaryTeal, accentPink, primaryTeal];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.grey[50]!,
            Colors.white,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(totalSteps, (index) {
          final isActive = index == currentStep;
          final isPassed = index < currentStep;

          return Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                width: isActive ? 50 : 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isPassed || isActive
                      ? colors[index]
                      : Colors.grey[300],
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: isActive || isPassed
                      ? [
                    BoxShadow(
                      color: colors[index].withOpacity(0.4),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ]
                      : [],
                ),
              ),
              if (index < totalSteps - 1)
                Container(
                  width: 30,
                  height: 2,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: isPassed ? colors[index] : Colors.grey[300],
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }

  // ===== STEP CONTENT =====
  Widget _buildStepContent() {
    switch (currentStep) {
      case 0:
        return _buildLanguageStep();
      case 1:
        return _buildBusinessStep();
      case 2:
        return _buildContactStep();
      case 3:
        return _buildLegalStep();
      default:
        return Container();
    }
  }

  // ===== STEP 0: LANGUAGE SELECTION =====
  Widget _buildLanguageStep() {
    const accentPurple = Color(0xFF6366F1);

    return Column(
      children: [
        // Icon header
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [accentPurple, accentPurple.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: accentPurple.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 3,
              ),
            ],
          ),
          child: const Icon(Icons.language, color: Colors.white, size: 40),
        ),
        const SizedBox(height: 25),
        Text(
          'Choose Your Language',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Select the language for your application',
          style: TextStyle(
            fontSize: 15,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 40),
        // Language options
        ...languages.map((language) {
          final isSelected = language['name'] == selectedLanguage;
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _buildLanguageOption(language, isSelected),
          );
        }).toList(),
      ],
    );
  }

  // ===== LANGUAGE OPTION =====
  Widget _buildLanguageOption(Map<String, String> language, bool isSelected) {
    const accentPurple = Color(0xFF6366F1);

    return InkWell(
      onTap: () {
        setState(() {
          selectedLanguage = language['name']!;
          selectedLanguageCode = language['code']!;
        });
      },
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected
              ? accentPurple.withOpacity(0.08)
              : Colors.grey[50],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? accentPurple : Colors.grey[300]!,
            width: isSelected ? 2.5 : 1.5,
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: accentPurple.withOpacity(0.15),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ]
              : [],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? accentPurple : Colors.grey[300]!,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  language['flag']!,
                  style: const TextStyle(fontSize: 32),
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    language['name']!,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? accentPurple : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    language['greeting']!,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isSelected ? accentPurple : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? accentPurple : Colors.grey[400]!,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  // ===== STEP 1: BUSINESS INFORMATION =====
  Widget _buildBusinessStep() {
    const primaryTeal = Color(0xFF009688);

    return _buildFormStep(
      icon: Icons.business_center,
      iconColor: primaryTeal,
      title: 'Business Details',
      subtitle: 'Tell us about your business',
      children: [
        _buildNeonTextField(
          controller: Text1,
          label: 'Business Name',
          hint: 'Enter your business name',
          icon: Icons.store,
          validator: (val) =>
          val!.isEmpty ? "Please enter your business name" : null,
        ),
        const SizedBox(height: 20),
        _buildNeonDropdown(),
        const SizedBox(height: 20),
        _buildNeonTextField(
          controller: Text2,
          label: 'Phone Number',
          hint: 'Enter phone number',
          icon: Icons.phone,
          validator: (val) =>
          val!.isEmpty ? "Please enter phone number" : null,
        ),
      ],
    );
  }

  // ===== STEP 2: CONTACT & SOCIAL =====
  Widget _buildContactStep() {
    const accentPink = Color(0xFFEC4899);

    return _buildFormStep(
      icon: Icons.contacts,
      iconColor: accentPink,
      title: 'Contact Information',
      subtitle: 'How can customers reach you?',
      children: [
        _buildNeonTextField(
          controller: Text3,
          label: 'Facebook Link',
          hint: 'Enter Facebook page link',
          icon: Icons.facebook,
          validator: (val) =>
          val!.isEmpty ? "Please enter Facebook link" : null,
        ),
        const SizedBox(height: 20),
        _buildNeonTextField(
          controller: adrasse,
          label: 'Business Address',
          hint: 'Enter your address',
          icon: Icons.location_on,
          validator: (val) =>
          val!.isEmpty ? "Please enter your address" : null,
        ),
      ],
    );
  }

  // ===== STEP 3: LEGAL INFORMATION =====
  Widget _buildLegalStep() {
    const primaryTeal = Color(0xFF009688);

    return _buildFormStep(
      icon: Icons.verified,
      iconColor: primaryTeal,
      title: 'Legal Documents',
      subtitle: 'Complete your registration',
      children: [
        _buildNeonTextField(
          controller: SIF1,
          label: 'NIS Number',
          hint: 'Enter NIS number',
          icon: Icons.badge,
          validator: (val) =>
          val!.isEmpty ? "Please enter NIS number" : null,
        ),
        const SizedBox(height: 20),
        _buildNeonTextField(
          controller: NIF1,
          label: 'NIF Number',
          hint: 'Enter NIF number',
          icon: Icons.badge_outlined,
          validator: (val) =>
          val!.isEmpty ? "Please enter NIF number" : null,
        ),
        const SizedBox(height: 20),
        _buildNeonTextField(
          controller: RCN1,
          label: 'RCN Number',
          hint: 'Enter RCN number',
          icon: Icons.assignment,
          validator: (val) =>
          val!.isEmpty ? "Please enter RCN number" : null,
        ),
      ],
    );
  }

  // ===== FORM STEP WRAPPER =====
  Widget _buildFormStep({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [iconColor, iconColor.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: iconColor.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 3,
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 40),
        ),
        const SizedBox(height: 25),
        Text(
          title,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 15,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 40),
        ...children,
      ],
    );
  }

  // ===== NEON TEXT FIELD =====
  Widget _buildNeonTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    const primaryTeal = Color(0xFF009688);

    return TextFormField(
      controller: controller,
      validator: validator,
      style: const TextStyle(fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: primaryTeal.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: primaryTeal, size: 20),
        ),
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.grey[200]!, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: primaryTeal, width: 2.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.red, width: 2.5),
        ),
        labelStyle: TextStyle(color: Colors.grey[700]),
        floatingLabelStyle: const TextStyle(color: primaryTeal),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      ),
    );
  }

  // ===== NEON DROPDOWN =====
  Widget _buildNeonDropdown() {
    const primaryTeal = Color(0xFF009688);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey[200]!, width: 2),
      ),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.all(4),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: primaryTeal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.category, color: primaryTeal, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                hint: Text(
                  "Select business type",
                  style: TextStyle(color: Colors.grey[700]),
                ),
                value: valuechose,
                isExpanded: true,
                icon: const Icon(Icons.arrow_drop_down, color: primaryTeal),
                style: const TextStyle(color: Colors.black87, fontSize: 16),
                onChanged: (newValue) {
                  setState(() {
                    valuechose = newValue!;
                    typedeboutique(valuechose);
                  });
                },
                items: listitem.map((val) {
                  return DropdownMenuItem<String>(
                    value: val,
                    child: Text(val),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== NAVIGATION BUTTONS =====
  Widget _buildNavigationButtons() {
    const primaryTeal = Color(0xFF009688);
    const accentPurple = Color(0xFF6366F1);

    final buttonColors = [accentPurple, primaryTeal, const Color(0xFFEC4899), primaryTeal];

    return Row(
      children: [
        if (currentStep > 0)
          Expanded(
            child: Container(
              height: 58,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.grey[300]!, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: TextButton(
                onPressed: _previousStep,
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_back, color: Colors.grey[700], size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Back',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (currentStep > 0) const SizedBox(width: 16),
        Expanded(
          flex: 2,
          child: Container(
            height: 58,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  buttonColors[currentStep],
                  buttonColors[currentStep].withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: buttonColors[currentStep].withOpacity(0.4),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () {
                if (currentStep < totalSteps - 1) {
                  _nextStep();
                } else {
                  if (formkey.currentState!.validate()) {
                    addinforamtion();
                    ent();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    currentStep < totalSteps - 1 ? 'Continue' : 'Finish',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    currentStep < totalSteps - 1
                        ? Icons.arrow_forward
                        : Icons.check_circle_outline,
                    color: Colors.white,
                    size: 22,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ===== PATTERN BACKGROUND =====
class PatternBackground extends StatelessWidget {
  final AnimationController controller;
  final AnimationController rotateController;

  const PatternBackground({
    Key? key,
    required this.controller,
    required this.rotateController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([controller, rotateController]),
      builder: (context, child) {
        return CustomPaint(
          painter: PatternPainter(
            controller.value,
            rotateController.value,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class PatternPainter extends CustomPainter {
  final double animationValue;
  final double rotationValue;

  PatternPainter(this.animationValue, this.rotationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final spacing = 80.0;
    final offset = animationValue * spacing;

    // Draw grid pattern
    for (double y = -spacing; y < size.height + spacing; y += spacing) {
      for (double x = -spacing; x < size.width + spacing; x += spacing) {
        final centerX = x - offset;
        final centerY = y - offset;

        // Rotating hexagon
        final path = Path();
        for (int i = 0; i < 6; i++) {
          final angle = (i * 60 + rotationValue * 360) * math.pi / 180;
          final px = centerX + 25 * math.cos(angle);
          final py = centerY + 25 * math.sin(angle);
          if (i == 0) {
            path.moveTo(px, py);
          } else {
            path.lineTo(px, py);
          }
        }
        path.close();

        paint.color = const Color(0xFF009688).withOpacity(0.03);
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ===== FLOATING ORB =====
class FloatingOrb extends StatelessWidget {
  final AnimationController controller;
  final int index;

  const FloatingOrb({
    Key? key,
    required this.controller,
    required this.index,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final random = math.Random(index);
    final size = 150.0 + random.nextDouble() * 200;
    final left = random.nextDouble() * MediaQuery.of(context).size.width;
    final top = random.nextDouble() * MediaQuery.of(context).size.height;

    final colors = [
      const Color(0xFF6366F1),
      const Color(0xFF009688),
      const Color(0xFFEC4899),
    ];

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Positioned(
          left: left + math.sin(controller.value * 2 * math.pi + index) * 30,
          top: top + math.cos(controller.value * 2 * math.pi + index) * 30,
          child: Opacity(
            opacity: 0.05 +
                math.sin(controller.value * math.pi + index * 2) * 0.03,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    colors[index % 3],
                    colors[index % 3].withOpacity(0.1),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}