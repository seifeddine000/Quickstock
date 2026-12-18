import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/Model/Auth.dart';
import 'package:quickcounts/all/all/opiration/home.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthController extends GetxController {
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  final users = <UserModel>[].obs;
  final Role = UserModel(nom: "", prenom: "", card: "", role: "").obs;
  final String baseUrl = "http://127.0.0.1/jam3iya/useroptoin.php";
  Future<void> login(String card, String password) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await http.post(
        Uri.parse("http://localhost/jam3iya/user.php"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"card": card, "mot_de_pass": password}),
      );

      final data = jsonDecode(response.body);

      if (data['status'] == 'success') {
        UserModel user = UserModel.fromJson(data['user']);
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString("user", user.nom);
        await prefs.setString("motdepass", user.role == 'sdb' ? 'yes' : 'no');
        Role.value=UserModel(nom: user.nom, prenom:user.prenom, card: user.card, role: user.role);

        Get.offAll(() =>  MyHomePage(title: 'Accueil'));
      } else {
        errorMessage.value = 'Numéro ou mot de passe incorrect.';
      }
    } catch (e) {
      errorMessage.value = 'Erreur : $e';
    } finally {
      isLoading.value = false;
    }
  }
  void onInit() {
    fetchUsers();
    super.onInit();
  }

  Future<void> fetchUsers() async {
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'success') {
          users.value = List<UserModel>.from(
            data['users'].map((user) => UserModel.fromJson(user)),
          );
        }
      } else {
        Get.snackbar("Error", "Failed to load users");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addUser(UserModel user, String motDePass) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "nom": user.nom,
        "prenom": user.prenom,
        "card": user.card,
        "role": user.role,
        "mot_de_pass": motDePass,
      }),
    );

    final data = json.decode(response.body);
    if (data['status'] == 'success') {
      fetchUsers();
      Get.snackbar("Success", "User added");
    } else {
      Get.snackbar("Error", data['message']);
    }
  }

  Future<void> updateUser(UserModel user) async {
    final response = await http.put(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: json.encode(user.toJson()),
    );

    final data = json.decode(response.body);
    if (data['status'] == 'success') {
      fetchUsers();
      Get.snackbar("Success", "User updated");
    } else {
      Get.snackbar("Error", data['message']);
    }
  }

  Future<void> deleteUser(String card) async {
    final response = await http.delete(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: json.encode({"card": card}),
    );

    final data = json.decode(response.body);
    if (data['status'] == 'success') {
      fetchUsers();
      Get.snackbar("Deleted", "User deleted");
    } else {
      Get.snackbar("Error", data['message']);
    }
  }
}
