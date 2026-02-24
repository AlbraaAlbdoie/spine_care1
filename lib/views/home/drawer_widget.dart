import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../services/database_helper.dart';
import '../../models/scan_model.dart';
import '../report_details_view.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // Access auth controller to get real user data
    final authController = AuthController.instance;
    final user = authController.currentUser;
    
    // Get user email and name from Firebase
    final email = user?.email ?? "guest@example.com";
    final name = user?.displayName ?? email.split('@')[0];

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
             decoration: const BoxDecoration(color: Color(0xFF4DB6AC)),
             accountName: Text(
               name, 
               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Cairo')
             ),
             accountEmail: Text(
               email, 
               style: const TextStyle(fontFamily: 'Cairo')
             ),
             currentAccountPicture: CircleAvatar(
               backgroundColor: Colors.white,
               child: Text(
                 name.isNotEmpty ? name[0].toUpperCase() : 'U',
                 style: const TextStyle(fontSize: 40, color: Color(0xFF4DB6AC), fontWeight: FontWeight.bold),
               ),
             ),
           ),
           
           // History Section Title
           Padding(
             padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
             child: Row(
               children: [
                 const Icon(Icons.history, size: 20, color: Colors.grey),
                 const SizedBox(width: 8),
                 Text(
                   'history'.tr, // "History"
                   style: const TextStyle(
                     color: Colors.grey,
                     fontWeight: FontWeight.bold,
                     fontFamily: 'Cairo'
                   ),
                 ),
               ],
             ),
           ),
           
           // Scans List (ChatGPT Style)
           Expanded(
             child: FutureBuilder<List<ScanModel>>(
               future: DatabaseHelper().getUserScans(email),
               builder: (context, snapshot) {
                 if (snapshot.connectionState == ConnectionState.waiting) {
                   return const Center(child: CircularProgressIndicator());
                 }
                 
                 if (!snapshot.hasData || snapshot.data!.isEmpty) {
                   return Center(
                     child: Text(
                       'no_records'.tr, // No records
                       style: TextStyle(color: Colors.grey[400], fontFamily: 'Cairo'),
                     ),
                   );
                 }

                 final scans = snapshot.data!;
                 
                 return ListView.builder(
                   padding: EdgeInsets.zero,
                   itemCount: scans.length,
                   itemBuilder: (context, index) {
                     final scan = scans[index];
                     final date = DateTime.parse(scan.date);
                     final dateStr = "${date.year}-${date.month}-${date.day}";
                     
                     return ListTile(
                       dense: true,
                       leading: const Icon(Icons.description_outlined, size: 20),
                       title: Text(
                         _translateClassName(scan.className),
                         style: const TextStyle(fontFamily: 'Cairo', fontSize: 14),
                         maxLines: 1,
                         overflow: TextOverflow.ellipsis,
                       ),
                       subtitle: Text(
                         dateStr,
                         style: const TextStyle(fontSize: 10),
                       ),
                       onTap: () {
                         Get.back(); // Close drawer
                         Get.to(() => ReportDetailsView(scan: scan));
                       },
                     );
                   },
                 );
               },
             ),
           ),

           const Divider(),
           ListTile(
             leading: const Icon(Icons.home, color: Color(0xFF4DB6AC)),
              title: Text('home'.tr, style: const TextStyle(fontFamily: 'Cairo')), // Home
             onTap: () => Get.back(), 
           ),
           ListTile(
             leading: const Icon(Icons.settings, color: Color(0xFF4DB6AC)),
              title: Text('settings'.tr, style: const TextStyle(fontFamily: 'Cairo')), // Settings
             onTap: () {
               Get.back();
               Get.toNamed('/settings');
             },
           ),
           ListTile(
             leading: const Icon(Icons.exit_to_app, color: Color(0xFF4DB6AC)),
              title: Text('logout'.tr, style: const TextStyle(fontFamily: 'Cairo')), // Logout
             onTap: () {
               AuthController.instance.logout();
             },
           ),
           const SizedBox(height: 20),
        ],
      ),
    );
  }
  String _translateClassName(String className) {
    switch (className.toLowerCase()) {
      case 'scoliosis':
        return 'scoliosis'.tr;
      case 'slip':
        return 'slip'.tr;
      case 'kyphosis':
        return 'kyphosis'.tr;
      case 'lordosis':
        return 'lordosis'.tr;
      case 'normal':
        return 'normal'.tr;
      case 'invalid_image':
        return 'invalid_image'.tr;
      default:
        return className;
    }
  }
}
