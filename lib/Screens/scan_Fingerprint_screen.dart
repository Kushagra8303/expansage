import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/header_Color.dart';
import '../theme/theme_provider.dart';

class ScanFingerprintScreen extends StatefulWidget {
  const ScanFingerprintScreen({super.key});

  @override
  State<ScanFingerprintScreen> createState() => _ScanFingerprintScreenState();
}

class _ScanFingerprintScreenState extends State<ScanFingerprintScreen>
    with SingleTickerProviderStateMixin {
  final LocalAuthentication auth = LocalAuthentication();
  bool _isAuthenticating = false;
  bool _isAuthenticated = false;

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Animation setup
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _scaleAnimation =
        Tween<double>(begin: 1.0, end: 1.2).animate(CurvedAnimation(
          parent: _controller,
          curve: Curves.easeInOut,
        ));

    // 🔹 Trigger fingerprint scan automatically
    Future.delayed(Duration.zero, _authenticate);
  }

  Future<void> _authenticate() async {
    try {
      // Check if device supports biometrics
      bool canCheckBiometrics = await auth.canCheckBiometrics;
      bool isSupported = await auth.isDeviceSupported();
      debugPrint("Can check biometrics: $canCheckBiometrics, Supported: $isSupported");

      if (!canCheckBiometrics || !isSupported) {
        debugPrint("Biometric not available or not supported on this device");
        return;
      }

      setState(() {
        _isAuthenticating = true;
      });

      // 🔹 Authenticate
      bool authenticated = await auth.authenticate(
        localizedReason: 'Scan your fingerprint to continue',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
          useErrorDialogs: true, // Show system error dialogs
        ),
      );

      debugPrint("Authentication result: $authenticated");

      if (authenticated) {
        setState(() {
          _isAuthenticated = true;
        });

        // 🔹 Start animation
        _controller.repeat(reverse: true);

        // 🔹 Save preference
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool("isFingerprintEnabled", true);
      }
    } catch (e) {
      debugPrint("Authentication error: $e");
    } finally {
      setState(() {
        _isAuthenticating = false;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Column(
        children: [
          // ---------- Header ----------
          Container(
            decoration: BoxDecoration(
              gradient: themeProvider.currentTheme == 'Pink'
                  ? HeaderColor.pinkGradient
                  : themeProvider.currentTheme == 'Green'
                  ? HeaderColor.greenGradient
                  : themeProvider.currentTheme == 'Blue'
                  ? HeaderColor.blueGradient
                  : themeProvider.currentTheme == 'Orange'
                  ? HeaderColor.orangeGradient
                  : HeaderColor.darkGradient,
            ),
            child: SafeArea(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 20),
                    const Text(
                      'Scan your fingerprint',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ---------- Main Section ----------
          Expanded(
            child: Center(
              child: AnimatedBuilder(
                animation: _scaleAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _isAuthenticated ? _scaleAnimation.value : 1.0,
                    child: Icon(
                      Icons.fingerprint,
                      size: 120,
                      color: _isAuthenticated
                          ? Colors.green
                          : (_isAuthenticating ? Colors.blue : Colors.grey[700]),
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 30),
          Text(
            _isAuthenticated
                ? "Fingerprint Verified ✅"
                : "Scanning fingerprint...",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

























// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:local_auth/local_auth.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../theme/header_Color.dart';
// import '../theme/theme_provider.dart';
//
// class ScanFingerprintScreen extends StatefulWidget {
//   const ScanFingerprintScreen({super.key});
//
//   @override
//   State<ScanFingerprintScreen> createState() => _ScanFingerprintScreenState();
// }
//
// class _ScanFingerprintScreenState extends State<ScanFingerprintScreen>
//     with SingleTickerProviderStateMixin {
//   final LocalAuthentication auth = LocalAuthentication();
//   bool _isAuthenticating = false;
//   bool _isAuthenticated = false;
//
//   late AnimationController _controller;
//   late Animation<double> _scaleAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller =
//         AnimationController(vsync: this, duration: const Duration(seconds: 1));
//     _scaleAnimation =
//         Tween<double>(begin: 1.0, end: 1.2).animate(CurvedAnimation(
//           parent: _controller,
//           curve: Curves.easeInOut,
//         ));
//   }
//
//   Future<void> _authenticate() async {
//     try {
//       setState(() {
//         _isAuthenticating = true;
//       });
//
//       bool authenticated = await auth.authenticate(
//         localizedReason: 'Scan your fingerprint to continue',
//         options: const AuthenticationOptions(
//           biometricOnly: true,
//           stickyAuth: true,
//         ),
//       );
//
//       if (authenticated) {
//         setState(() {
//           _isAuthenticated = true;
//         });
//
//         // ✅ Animation trigger
//         _controller.repeat(reverse: true);
//
//         // ✅ Save to SharedPreferences
//         SharedPreferences prefs = await SharedPreferences.getInstance();
//         await prefs.setBool("isFingerprintEnabled", true);
//       }
//     } catch (e) {
//       debugPrint("Auth error: $e");
//     } finally {
//       setState(() {
//         _isAuthenticating = false;
//       });
//     }
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//
//     return Scaffold(
//       body: Column(
//         children: [
//           // ---------- Header ----------
//           Container(
//             decoration: BoxDecoration(
//               gradient: themeProvider.currentTheme == 'Pink'
//                   ? HeaderColor.pinkGradient
//                   : themeProvider.currentTheme == 'Green'
//                   ? HeaderColor.greenGradient
//                   : themeProvider.currentTheme == 'Blue'
//                   ? HeaderColor.blueGradient
//                   : themeProvider.currentTheme == 'Orange'
//                   ? HeaderColor.orangeGradient
//                   : HeaderColor.darkGradient,
//             ),
//             child: SafeArea(
//               child: Padding(
//                 padding:
//                 const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20),
//                 child: Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context);
//                       },
//                       child: const Icon(
//                         Icons.arrow_back,
//                         color: Colors.white,
//                         size: 24,
//                       ),
//                     ),
//                     const SizedBox(width: 20),
//                     const Text(
//                       'Scan your fingerprint',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           // ---------- Main Section ----------
//           Expanded(
//             child: Center(
//               child: GestureDetector(
//                 onTap: _authenticate,
//                 child: AnimatedBuilder(
//                   animation: _scaleAnimation,
//                   builder: (context, child) {
//                     return Transform.scale(
//                       scale: _isAuthenticated ? _scaleAnimation.value : 1.0,
//                       child: Icon(
//                         Icons.fingerprint,
//                         size: 120,
//                         color: _isAuthenticated
//                             ? Colors.green
//                             : (_isAuthenticating
//                             ? Colors.blue
//                             : Colors.grey[700]),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 30),
//           Text(
//             _isAuthenticated
//                 ? "Fingerprint Verified ✅"
//                 : "Tap to scan fingerprint",
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//           ),
//           const SizedBox(height: 50),
//         ],
//       ),
//     );
//   }
// }
