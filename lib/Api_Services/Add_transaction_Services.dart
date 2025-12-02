import 'dart:io';
import 'package:dio/dio.dart';

class TransactionService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://expense-tracker-backend-48vm.onrender.com/api",
    ),
  );

  // ✅ Updated return type to Future<bool>
  Future<bool> createTransaction({
    required String token,
    required String userId,
    required String item,
    required int amount,
    required File? invoiceFile,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        "userId": userId,
        "item": item,
        "amount": amount,
        if (invoiceFile != null)
          "invoice": await MultipartFile.fromFile(
            invoiceFile.path,
            filename: invoiceFile.path.split('/').last,
          ),
      });

      final response = await _dio.post(
        "/transactions",
        data: formData,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Content-Type": "multipart/form-data",
          },
        ),
      );

      print("TOKEN ---> $token");
      print("USER ID ---> $userId");
      print("SUCCESS: ${response.data}");

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print("TOKEN ---> $token");
      print("USER ID ---> $userId");
      print("🔥 ERROR: $e");
      return false; // 🔹 Error return
    }
  }
}


















// import 'dart:io';
// import 'package:dio/dio.dart';
//
// class TransactionService {
//   final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: "https://expense-tracker-backend-48vm.onrender.com/api",
//     ),
//   );
//
//   Future<void> createTransaction({
//     required String token,
//     required String userId,
//     required String item,
//     required int amount,
//     required File? invoiceFile,
//   }) async {
//     try {
//       FormData formData = FormData.fromMap({
//         "userId": userId,
//         "item": item,
//         "amount": amount,
//         if (invoiceFile != null)
//           "invoice": await MultipartFile.fromFile(
//             invoiceFile.path,
//             filename: invoiceFile.path.split('/').last,
//           ),
//       });
//
//       final response = await _dio.post(
//         "/transactions",
//         data: formData,
//         options: Options(
//           headers: {
//             "Authorization": "Bearer $token",
//             "Content-Type": "multipart/form-data",
//           },
//         ),
//       );
//       print("TOKEN ---> $token");
//       print("USER ID ---> $userId");
//       print("SUCCESS pppppp : ${response.data}");
//     } catch (e) {
//       print("TOKEN ---> $token");
//       print("USER ID ---> $userId");
//       print("🔥 ERROR pppp : $e");
//     }
//   }
// }
