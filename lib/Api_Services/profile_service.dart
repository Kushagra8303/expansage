import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../shared_prefrence/SharedPrefrenceMethods.dart';

class ProfileService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://expense-tracker-backend-48vm.onrender.com/api",
    ),
  );
  final SharedPreferenceMethods _prefs = SharedPreferenceMethods();
  /// --------------------------------------------------------
  /// CREATE / UPDATE PROFILE  -> POST /profiles
  /// --------------------------------------------------------
  Future<bool> submitProfile({
    required String userId,
    String? name,
    String? email,
    String? phone,
    File? profilePic,
  }) async {
    try {
      Map<String, dynamic> body = {};

      if (name != null && name.isNotEmpty) body['name'] = name;
      if (email != null && email.isNotEmpty) body['email'] = email;
      if (phone != null && phone.isNotEmpty) body['phone'] = phone;

      dynamic dataToSend;

      if (profilePic != null) {
        dataToSend = FormData.fromMap({
          ...body,
          "profilePic": await MultipartFile.fromFile(
            profilePic.path,
            filename: profilePic.path.split('/').last,
          ),
        });
      } else {
        dataToSend = body;
      }

      final response = await _dio.put(
        "/profiles/user/$userId",
        data: dataToSend,
      );

      debugPrint("📥 PROFILE UPDATE RESPONSE: ${response.data}");

      if (response.statusCode == 200) {
        final updatedData = response.data["data"]; // backend se jo actual updated data आया

        debugPrint("📥 PROFILE UPDATE SAVE TO PREFS: $updatedData");
        debugPrint("ppppppppppppp ${updatedData["name"]}");
        print("ppppppppppppp ${updatedData["name"]}");
        print("ppppppppppppp ${updatedData["name"]}");
        // 🔥 Save to SharedPreferences safely
        if (updatedData != null) {
          if (updatedData["name"] != null) {
            await _prefs.saveUserName(updatedData["name"]);
          }
          if (updatedData["email"] != null) {
            await _prefs.saveUserEmail(updatedData["email"]);
          }
          if (updatedData["phone"] != null) {
            await _prefs.saveUserMobileNo(updatedData["phone"]);
          }
          // if (updatedData["profilePic"] != null) {
          //   await _prefs.saveUserProfilePic(updatedData["profilePic"]);
          // }
        }
      }

      return response.statusCode == 200;

    } catch (e) {
      if (e is DioError) {
        debugPrint("🔥 DIO ERROR DATA: ${e.response?.data}");
      }
      return false;
    }
  }


}


















// import 'package:dio/dio.dart';
// import '../Api_Models/profile_model.dart';
//
// class ProfileService {
//   final Dio _dio = Dio(
//     BaseOptions(baseUrl: "https://expense-tracker-backend-48vm.onrender.com/api"),
//   );
//
//   Future<ProfileModel?> fetchUserProfile(String token) async {
//     try {
//       final response = await _dio.get(
//         '/profiles',
//         options: Options(
//           headers: {
//             'Authorization': 'Bearer $token',
//           },
//         ),
//       );
//
//       if (response.statusCode == 200) {
//         return ProfileModel.fromJson(response.data);
//       } else {
//         print("Failed: ${response.statusMessage}");
//         return null;
//       }
//     } on DioException catch (e) {
//       print("Dio Error: ${e.response?.data ?? e.message}");
//       return null;
//     } catch (e) {
//       print("Unknown Error: $e");
//       return null;
//     }
//   }
// }
