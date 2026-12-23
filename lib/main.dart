import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/constants/app_constants.dart';
import 'core/service/notification_service.dart';
import 'feature/home_feature/data/models/note_model.dart';
import 'feature/home_feature/presentesion/cubits/notes_cubit/notes_cubit.dart';
import 'feature/home_feature/presentesion/views/homePage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(AppConstants.kNotesBox);
  await NotificationService.init();

  runApp(BlocProvider(create: (context) => NotesCubit(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

// class CounterApp extends StatelessWidget {
//   const CounterApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Avatar App',
//       home_feature: Login(),
//     );
//   }
// }
//
// class Login extends StatelessWidget {
//   const Login({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CircleAvatar(
//                 radius: 40,
//                 child: Icon(Icons.lock_outline, size: 40, color: Colors.blue),
//               ),
//
//               SizedBox(height: 25),
//
//               Text(
//                 'Welcome Back',
//                 style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
//               ),
//
//               SizedBox(height: 10),
//
//               Text(
//                 'Log in to continue',
//                 style: TextStyle(fontSize: 17, color: Colors.grey),
//               ),
//
//               SizedBox(height: 35),
//
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Email or Phone Number',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//               ),
//
//               SizedBox(height: 10),
//
//               TextField(
//                 decoration: InputDecoration(
//                   hintText: 'Enter email or phone number',
//                   prefixIcon: Icon(Icons.email_outlined, color: Colors.blue),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 25),
//
//               MaterialButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => VerifyOtpPage()),
//                   );
//                 },
//                 color: Colors.blue,
//                 minWidth: double.infinity,
//                 height: 44,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Text(
//                   'Send Code',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 20),
//
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text("Don't have an account? "),
//                   TextButton(
//                     onPressed: () {},
//                     child: Text(
//                       'Sign up',
//                       style: TextStyle(
//                         color: Colors.blue,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class VerifyOtpPage extends StatelessWidget {
//   const VerifyOtpPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: Text('Verify OTP'),
//         centerTitle: true,
//       ),
//
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 24),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircleAvatar(
//               radius: 60,
//               backgroundColor: Color(0xFFEAF0FC),
//               child: Icon(
//                 Icons.verified_user_outlined,
//                 size: 65,
//                 color: Colors.blue,
//               ),
//             ),
//
//             SizedBox(height: 35),
//
//             Text(
//               'Verification Code',
//               style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
//             ),
//
//             SizedBox(height: 15),
//
//             Text(
//               'We sent a 4-digit verification code to',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16, color: Colors.grey),
//             ),
//
//             SizedBox(height: 5),
//
//             Text(
//               '+1 (234) 567-8901',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//
//             SizedBox(height: 35),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [otpField(), otpField(), otpField(), otpField()],
//             ),
//
//             SizedBox(height: 35),
//
//             MaterialButton(
//               onPressed: () {},
//               color: Color(0xFF2155F5),
//               minWidth: double.infinity,
//               height: 50,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Text(
//                 'Verify & Proceed',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//
//             SizedBox(height: 25),
//
//             Text(
//               "Didn't receive the code?",
//               style: TextStyle(fontSize: 15, color: Colors.grey),
//             ),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 TextButton(
//                   onPressed: () {},
//                   child: Text(
//                     'Resend Code',
//                     style: TextStyle(color: Colors.blue),
//                   ),
//                 ),
//                 Text('(00:45)', style: TextStyle(color: Colors.grey)),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget otpField() {
//     return SizedBox(
//       width: 60,
//       height: 65,
//       child: TextField(
//         textAlign: TextAlign.center,
//         keyboardType: TextInputType.number,
//         maxLength: 1,
//         style: TextStyle(fontSize: 25),
//         decoration: InputDecoration(
//           counterText: '',
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//         ),
//       ),
//     );
//   }
// }

// class HomePage extends StatelessWidget {
//   HomePage({super.key});
//
//   List<String> names = [
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//     'mohammed ',
//     ' ali',
//     'cname',
//     'moka',
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: ListView.builder(
//         itemCount: names.length,
//         padding: EdgeInsets.all(10),
//         itemBuilder: (context, index) {
//           return Contact(name: names[index]);
//         },
//       ),
//     );
//   }
// }
//
// class Contact extends StatelessWidget {
//   final String name;
//   const Contact({required this.name, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         CircleAvatar(child: Icon(Icons.person)),
//         SizedBox(width: 10),
//         Text(name, style: TextStyle(fontSize: 20)),
//         SizedBox(width: 10),
//         Text('05999999999', style: TextStyle(color: Colors.blue)),
//       ],
//     );
//   }
// }
