import 'dart:convert'; // untuk fungsi jsonDecode
import 'package:http/http.dart' as http; // import package http
import 'user_model.dart'; // import model User

class ApiService {
  // ✅ Gunakan URL langsung agar tidak ada karakter tersembunyi
  final String baseUrl = "https://reqres.in/api";

  // =====================================================
  // READ (GET): Mengambil daftar pengguna dari API
  // =====================================================
  Future<List<User>> fetchUsers() async {
    try {
      // Hardcode URL agar tidak 401 (bukan dari interpolasi string)
      final response = await http.get(Uri.parse('https://reqres.in/api/users?page=2'));

      print("🔗 GET: https://reqres.in/api/users?page=2");
      print("📡 Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        List<dynamic> userListJson = data['data'];
        return userListJson.map((json) => User.fromJson(json)).toList();
      } else {
        print("❌ Gagal memuat pengguna: ${response.statusCode}");
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      print("⚠️ Error di fetchUsers(): $e");
      rethrow;
    }
  }

  // =====================================================
  // CREATE (POST): Menambahkan pengguna baru ke API
  // =====================================================
  Future<Map<String, dynamic>> createUser(String name, String job) async {
    try {
      final response = await http.post(
        Uri.parse('https://reqres.in/api/users'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, String>{
          'name': name,
          'job': job,
        }),
      );

      print("🆕 POST: https://reqres.in/api/users");
      print("📡 Status Code: ${response.statusCode}");

      if (response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        print("❌ Gagal menambah pengguna: ${response.statusCode}");
        throw Exception('Failed to create user: ${response.statusCode}');
      }
    } catch (e) {
      print("⚠️ Error di createUser(): $e");
      rethrow;
    }
  }

  // =====================================================
  // UPDATE (PUT): Memperbarui data pengguna berdasarkan ID
  // =====================================================
  Future<Map<String, dynamic>> updateUser(
      String id, String name, String job) async {
    try {
      final response = await http.put(
        Uri.parse('https://reqres.in/api/users/$id'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, String>{
          'name': name,
          'job': job,
        }),
      );

      print("✏️ PUT: https://reqres.in/api/users/$id");
      print("📡 Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print("❌ Gagal memperbarui pengguna: ${response.statusCode}");
        throw Exception('Failed to update user: ${response.statusCode}');
      }
    } catch (e) {
      print("⚠️ Error di updateUser(): $e");
      rethrow;
    }
  }

  // =====================================================
  // DELETE: Menghapus pengguna berdasarkan ID
  // =====================================================
  Future<void> deleteUser(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('https://reqres.in/api/users/$id'),
      );

      print("🗑️ DELETE: https://reqres.in/api/users/$id");
      print("📡 Status Code: ${response.statusCode}");

      if (response.statusCode != 204) {
        print("❌ Gagal menghapus pengguna: ${response.statusCode}");
        throw Exception('Failed to delete user: ${response.statusCode}');
      } else {
        print("✅ User dengan ID $id berhasil dihapus (simulasi).");
      }
    } catch (e) {
      print("⚠️ Error di deleteUser(): $e");
      rethrow;
    }
  }
}
