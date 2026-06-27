import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ZTSecurity/modules/auth/register/register_controller.dart';
import '../../../app/constants/app_colors.dart';
import '../register/register_screen.dart';
import 'login_controller.dart';

// class LoginScreen extends GetView<LoginController> {
//   const LoginScreen({super.key});

//   @override
//     @override
//   Widget build(BuildContext context) {
//     final role = controller.role;

//     return SafeArea(
//       top: false,
//       child: Scaffold(
//         resizeToAvoidBottomInset: true,
//         body: LayoutBuilder(
//           builder: (context, constraints) {
//             return SingleChildScrollView(
//               keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(minHeight: constraints.maxHeight),
//                 child: IntrinsicHeight(
//                   child: Container(
//                     width: double.infinity,
//                     decoration: const BoxDecoration(
//                       gradient: AppColors.bgGradient,
//                     ),
//                     child: Column(
//                       children: [
//                         const SizedBox(height: 80),

//                         Image.asset(
//                           "assets/images/logo.png",
//                           // width: MediaQuery.of(context).size.width * 0.65,
//                           // fit: BoxFit.contain,
//                         ),

//                         const Spacer(),

//                         // ✅ Bottom card
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 20,
//                             vertical: 30,
//                           ),
//                           decoration: const BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.only(
//                               topLeft: Radius.circular(35),
//                               topRight: Radius.circular(35),
//                             ),
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
                             
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     "Welcome Back 👋",
//                                     style: TextStyle(
//                                       fontSize: 22,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   SizedBox(height: 5),
//                                   Text(
//                                     "Login with your email to continue",
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.grey,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 20),

//                               inputField(
//                                 controller.email,
//                                 "Email",
//                                 Icons.email_outlined,
//                               ),
//                               const SizedBox(height: 15),

//                               Obx(
//                                     () => inputField(
//                                   controller.password,
//                                   "Password",
//                                   Icons.lock_outline,
//                                   isPassword: true,
//                                   isObscure: controller.isObscure.value,
//                                   onToggle: () {
//                                     controller.isObscure.value =
//                                     !controller.isObscure.value;
//                                   },
//                                 ),
//                               ),

//                               const SizedBox(height: 10),

//                               Obx(
//                                     () => Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Theme(
//                                       data: Theme.of(context).copyWith(
//                                         checkboxTheme: CheckboxThemeData(
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius:
//                                             BorderRadius.circular(50),
//                                           ),
//                                         ),
//                                       ),
//                                       child: Checkbox(
//                                         value: controller.isChecked.value,
//                                         activeColor: AppColors.primary,
//                                         onChanged: (v) => controller
//                                             .isChecked.value = v ?? false,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 6),
//                                     const Expanded(
//                                       child: Padding(
//                                         padding: EdgeInsets.only(top: 10),
//                                         child: Text(
//                                           "By Clicking Continue, you agree to our Terms of Service and Privacy Policy.",
//                                           style: TextStyle(fontSize: 12),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),

//                               const SizedBox(height: 15),

//                               Obx(
//                                     () => SizedBox(
//                                   width: double.infinity,
//                                   height: 55,
//                                   child: ElevatedButton(
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: AppColors.primaryDark,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(84),
//                                       ),
//                                     ),
//                                     onPressed: controller.isLoading.value
//                                         ? null
//                                         : controller.login,
//                                     child: controller.isLoading.value
//                                         ? const SizedBox(
//                                       height: 22,
//                                       width: 22,
//                                       child: CircularProgressIndicator(
//                                         strokeWidth: 2.4,
//                                         color: Colors.white,
//                                       ),
//                                     )
//                                         : const Text(
//                                       "Continue",
//                                       style: TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 18,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   const Text("Don't have account? "),
//                                   GestureDetector(
//                                     onTap: () {
//                                       Get.put(RegisterController()); // ✅ ADD THIS
//                                       Get.to(() => const RegisterScreen());
//                                     },
//                                     child: const Text(
//                                       "Register",
//                                       style: TextStyle(
//                                         color: Colors.blue,
//                                         fontWeight: FontWeight.bold,fontSize: 16
//                                       ),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                               const SizedBox(height: 20),

//                               // ✅ extra bottom safe space when keyboard open
//                               SizedBox(
//                                 height:
//                                 MediaQuery.of(context).viewInsets.bottom > 0
//                                     ? 10
//                                     : 0,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//   // ***********************
//   //     INPUT FIELD
//   // ***********************
//   Widget inputField(
//       TextEditingController c,
//       String label,
//       IconData icon, {
//         bool isPassword = false,
//         bool isObscure = false,
//         VoidCallback? onToggle,
//       }) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(48),
//         border: Border.all(color: AppColors.grey.withOpacity(0.4)),
//       ),
//       child: TextField(
//         controller: c,
//         obscureText: isPassword ? isObscure : false,
//         decoration: InputDecoration(
//           prefixIcon: Icon(icon, color: AppColors.grey),

//           // 🔥 Show Eye Icon Only for Password
//           suffixIcon: isPassword
//               ? IconButton(
//             icon: Icon(
//               isObscure ? Icons.visibility_off : Icons.visibility,
//               color: AppColors.grey,
//             ),
//             onPressed: onToggle,
//           )
//               : null,

//           labelText: label,
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
// }

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFFF8C00), Color(0xFFFF5500), Color(0xFFCC3300)],
                      ),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 70),

                        // ✅ LOGO with white circle glow
                        Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: Colors.white.withOpacity(0.9), width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.25),
                                blurRadius: 30,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              "assets/images/logo.png",
                              width: 130,
                              height: 130,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // App name
                        const Text(
                          "ZTSecurity EMI Solution",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "|| विश्वास आपका, साथ हमारा ||",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            letterSpacing: 1,
                          ),
                        ),

                        const Spacer(),

                        // ✅ Bottom white card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(32),
                              topRight: Radius.circular(32),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x1A000000),
                                blurRadius: 30,
                                offset: Offset(0, -4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                "Welcome Back 👋",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A1A1A),
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "Login with your email to continue",
                                style: TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                              const SizedBox(height: 20),

                              // ✅ Email Field
                              _inputField(
                                controller.email,
                                "Email",
                                Icons.email_outlined,
                              ),
                              const SizedBox(height: 12),

                              // ✅ Password Field
                              Obx(() => _inputField(
                                controller.password,
                                "Password",
                                Icons.lock_outline,
                                isPassword: true,
                                isObscure: controller.isObscure.value,
                                onToggle: () {
                                  controller.isObscure.value =
                                  !controller.isObscure.value;
                                },
                              )),

                              const SizedBox(height: 8),

                              // ✅ Checkbox
                              Obx(() => Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Theme(
                                    data: Theme.of(context).copyWith(
                                      checkboxTheme: CheckboxThemeData(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(50),
                                        ),
                                      ),
                                    ),
                                    child: Checkbox(
                                      value: controller.isChecked.value,
                                      activeColor: const Color(0xFFFF5500),
                                      onChanged: (v) =>
                                      controller.isChecked.value = v ?? false,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(top: 10),
                                      child: Text(
                                        "By Clicking Continue, you agree to our Terms of Service and Privacy Policy.",
                                        style: TextStyle(fontSize: 11, color: Color(0xFF888888)),
                                      ),
                                    ),
                                  ),
                                ],
                              )),

                              const SizedBox(height: 16),

                              // ✅ Continue Button
                              Obx(() => SizedBox(
                                width: double.infinity,
                                height: 54,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                  ).copyWith(
                                    backgroundColor:
                                    WidgetStateProperty.all(Colors.transparent),
                                    elevation: WidgetStateProperty.all(0),
                                  ),
                                  onPressed: controller.isLoading.value
                                      ? null
                                      : controller.login,
                                  child: Ink(
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [Color(0xFFFF8C00), Color(0xFFFF4500)],
                                      ),
                                      borderRadius: BorderRadius.circular(50),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFFFF5000).withOpacity(0.4),
                                          blurRadius: 18,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: controller.isLoading.value
                                          ? const SizedBox(
                                        height: 22,
                                        width: 22,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.4,
                                          color: Colors.white,
                                        ),
                                      )
                                          : const Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Continue",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(Icons.arrow_forward_rounded,
                                              color: Colors.white, size: 18),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              )),

                              const SizedBox(height: 14),

                              // Row(
                              //   mainAxisAlignment: MainAxisAlignment.center,
                              //   children: [
                              //     const Text(
                              //       "Don't have account? ",
                              //       style: TextStyle(fontSize: 12, color: Colors.grey),
                              //     ),
                              //     GestureDetector(
                              //       onTap: () {
                              //         Get.put(RegisterController());
                              //         Get.to(() => const RegisterScreen());
                              //       },
                              //       child: const Text(
                              //         "Register",
                              //         style: TextStyle(
                              //           color: Color(0xFFFF5500),
                              //           fontWeight: FontWeight.bold,
                              //           fontSize: 13,
                              //         ),
                              //       ),
                              //     ),
                                // ],
                              // ),
                              
                              SizedBox(
                                height: MediaQuery.of(context).viewInsets.bottom > 0 ? 10 : 0,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ✅ INPUT FIELD - same logic, new look
  Widget _inputField(
    TextEditingController c,
    String label,
    IconData icon, {
    bool isPassword = false,
    bool isObscure = false,
    VoidCallback? onToggle,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: const Color(0xFFEEEEEE), width: 1.5),
      ),
      child: TextField(
        controller: c,
        obscureText: isPassword ? isObscure : false,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.grey.shade400, size: 20),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: Colors.grey.shade400,
                    size: 20,
                  ),
                  onPressed: onToggle,
                )
              : null,
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 13),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}