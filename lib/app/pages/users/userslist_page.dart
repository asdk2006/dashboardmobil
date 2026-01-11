// import 'package:adminpanelnew/app/controller/usercontroller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:iconsax/iconsax.dart';
// import '../../layout/dashboard_layout.dart';
// import '../../theme/app_theme.dart';


// class UsersListPage extends StatelessWidget {
//   const UsersListPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final usersController = Get.put(UsersController());
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return DashboardLayout(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Page header
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Users Management',
//                     style: TextStyle(
//                       fontSize: 28.sp,
//                       fontWeight: FontWeight.bold,
//                       color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                     ),
//                   ),
//                   SizedBox(height: 8.h),
//                   Text(
//                     'Manage your application users',
//                     style: TextStyle(
//                       fontSize: 14.sp,
//                       color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                     ),
//                   ),
//                 ],
//               ),
//               ElevatedButton.icon(
//                 onPressed: () => _showAddUserDialog(context),
//                 icon: const Icon(Iconsax.add, size: 20),
//                 label: const Text('Add User'),
//               ),
//             ],
//           ),
          
//           SizedBox(height: 32.h),
          
//           // Stats cards
//           Obx(() {
//             final totalUsers = usersController.users.length;
//             final activeUsers = usersController.users
//                 .where((u) => u.status == 'Active').length;
//             final inactiveUsers = usersController.users
//                 .where((u) => u.status == 'Inactive').length;
//             final suspendedUsers = usersController.users
//                 .where((u) => u.status == 'Suspended').length;
            
//             return LayoutBuilder(
//               builder: (context, constraints) {
//                 final crossAxisCount = constraints.maxWidth < 768 
//                     ? 2 
//                     : constraints.maxWidth < 1200 
//                         ? 3 
//                         : 4;
                
//                 return GridView.count(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   crossAxisCount: crossAxisCount,
//                   crossAxisSpacing: 24.w,
//                   mainAxisSpacing: 24.h,
//                   childAspectRatio: 2,
//                   children: [
//                     _buildStatCard(context, 'Total Users', totalUsers.toString(), 
//                         Iconsax.user, AppTheme.primaryColor),
//                     _buildStatCard(context, 'Active', activeUsers.toString(), 
//                         Iconsax.tick_circle, AppTheme.successColor),
//                     _buildStatCard(context, 'Inactive', inactiveUsers.toString(), 
//                         Iconsax.clock, AppTheme.warningColor),
//                     _buildStatCard(context, 'Suspended', suspendedUsers.toString(), 
//                         Iconsax.close_circle, AppTheme.dangerColor),
//                   ],
//                 );
//               },
//             );
//           }),
          
//           SizedBox(height: 32.h),
          
//           // Filters and search
//           Card(
//             child: Padding(
//               padding: EdgeInsets.all(20.w),
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   final isMobile = constraints.maxWidth < 768;
                  
//                   return isMobile
//                       ? Column(
//                           children: [
//                             _buildSearchField(usersController, isDark),
//                             SizedBox(height: 16.h),
//                             Row(
//                               children: [
//                                 Expanded(child: _buildRoleFilter(usersController, isDark)),
//                                 SizedBox(width: 12.w),
//                                 Expanded(child: _buildStatusFilter(usersController, isDark)),
//                               ],
//                             ),
//                           ],
//                         )
//                       : Row(
//                           children: [
//                             Expanded(child: _buildSearchField(usersController, isDark)),
//                             SizedBox(width: 16.w),
//                             SizedBox(
//                               width: 180.w,
//                               child: _buildRoleFilter(usersController, isDark),
//                             ),
//                             SizedBox(width: 16.w),
//                             SizedBox(
//                               width: 180.w,
//                               child: _buildStatusFilter(usersController, isDark),
//                             ),
//                           ],
//                         );
//                 },
//               ),
//             ),
//           ),
          
//           SizedBox(height: 24.h),
          
//           // Users table
//           Obx(() {
//             if (usersController.isLoading.value && usersController.users.isEmpty) {
//               return const Center(child: CircularProgressIndicator());
//             }
            
//             return LayoutBuilder(
//               builder: (context, constraints) {
//                 final isMobile = constraints.maxWidth < 768;
                
//                 return isMobile
//                     ? _buildMobileUsersList(context, usersController)
//                     : _buildDesktopUsersTable(context, usersController);
//               },
//             );
//           }),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatCard(BuildContext context, String title, String value, 
//       IconData icon, Color color) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return Card(
//       child: Padding(
//         padding: EdgeInsets.all(16.w),
//         child: Row(
//           children: [
//             Container(
//               width: 48.w,
//               height: 48.w,
//               decoration: BoxDecoration(
//                 color: color.withOpacity(0.12),
//                 borderRadius: BorderRadius.circular(8.r),
//               ),
//               child: Icon(icon, color: color, size: 24.sp),
//             ),
//             SizedBox(width: 16.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     value,
//                     style: TextStyle(
//                       fontSize: 24.sp,
//                       fontWeight: FontWeight.bold,
//                       color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                     ),
//                   ),
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSearchField(UsersController controller, bool isDark) {
//     return TextField(
//       decoration: InputDecoration(
//         hintText: 'Search users...',
//         prefixIcon: const Icon(Iconsax.search_normal_1, size: 20),
//         contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//       ),
//       onChanged: (value) => controller.searchQuery.value = value,
//     );
//   }

//   Widget _buildRoleFilter(UsersController controller, bool isDark) {
//     return Obx(() => DropdownButtonFormField<String>(
//       value: controller.selectedRole.value,
//       decoration: const InputDecoration(
//         prefixIcon: Icon(Iconsax.user_tag, size: 20),
//         contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       ),
//       items: ['All', 'Admin', 'Moderator', 'User']
//           .map((role) => DropdownMenuItem(value: role, child: Text(role)))
//           .toList(),
//       onChanged: (value) => controller.selectedRole.value = value ?? 'All',
//     ));
//   }

//   Widget _buildStatusFilter(UsersController controller, bool isDark) {
//     return Obx(() => DropdownButtonFormField<String>(
//       value: controller.selectedStatus.value,
//       decoration: const InputDecoration(
//         prefixIcon: Icon(Iconsax.status, size: 20),
//         contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       ),
//       items: ['All', 'Active', 'Inactive', 'Suspended']
//           .map((status) => DropdownMenuItem(value: status, child: Text(status)))
//           .toList(),
//       onChanged: (value) => controller.selectedStatus.value = value ?? 'All',
//     ));
//   }

//   Widget _buildDesktopUsersTable(BuildContext context, UsersController controller) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return Card(
//       child: Column(
//         children: [
//           // Table header
//           Container(
//             padding: EdgeInsets.all(20.w),
//             decoration: BoxDecoration(
//               border: Border(
//                 bottom: BorderSide(
//                   color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
//                 ),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Expanded(flex: 3, child: _buildHeaderCell('User')),
//                 Expanded(flex: 2, child: _buildHeaderCell('Email')),
//                 Expanded(flex: 2, child: _buildHeaderCell('Role')),
//                 Expanded(flex: 2, child: _buildHeaderCell('Status')),
//                 Expanded(flex: 2, child: _buildHeaderCell('Last Login')),
//                 SizedBox(width: 100.w, child: _buildHeaderCell('Actions')),
//               ],
//             ),
//           ),
          
//           // Table body
//           Obx(() => controller.filteredUsers.isEmpty
//               ? Padding(
//                   padding: EdgeInsets.all(40.w),
//                   child: Column(
//                     children: [
//                       Icon(
//                         Iconsax.user_search,
//                         size: 64.sp,
//                         color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                       ),
//                       SizedBox(height: 16.h),
//                       Text(
//                         'No users found',
//                         style: TextStyle(
//                           fontSize: 16.sp,
//                           color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//               : ListView.separated(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: controller.filteredUsers.length,
//                   separatorBuilder: (context, index) => Divider(
//                     height: 1,
//                     color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
//                   ),
//                   itemBuilder: (context, index) {
//                     final user = controller.filteredUsers[index];
//                     return _buildUserRow(context, user, controller);
//                   },
//                 ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeaderCell(String text) {
//     return Text(
//       text,
//       style: TextStyle(
//         fontSize: 13.sp,
//         fontWeight: FontWeight.w600,
//         color: Get.isDarkMode ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//       ),
//     );
//   }

//   Widget _buildUserRow(BuildContext context, UserModel user, UsersController controller) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return InkWell(
//       onTap: () => Get.toNamed('/users/${user.id}'),
//       child: Container(
//         padding: EdgeInsets.all(20.w),
//         child: Row(
//           children: [
//             // User info
//             Expanded(
//               flex: 3,
//               child: Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 20.r,
//                     backgroundColor: AppTheme.primaryColor,
//                     child: Text(
//                       user.avatar,
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 12.w),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Flexible(
//                               child: Text(
//                                 user.name,
//                                 style: TextStyle(
//                                   fontSize: 14.sp,
//                                   fontWeight: FontWeight.w500,
//                                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                                 ),
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             ),
//                             if (user.isVerified) ...[
//                               SizedBox(width: 4.w),
//                               Icon(
//                                 Iconsax.verify5,
//                                 size: 16.sp,
//                                 color: AppTheme.successColor,
//                               ),
//                             ],
//                           ],
//                         ),
//                         Text(
//                           user.phone,
//                           style: TextStyle(
//                             fontSize: 12.sp,
//                             color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
            
//             // Email
//             Expanded(
//               flex: 2,
//               child: Text(
//                 user.email,
//                 style: TextStyle(
//                   fontSize: 13.sp,
//                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
            
//             // Role
//             Expanded(
//               flex: 2,
//               child: _buildRoleBadge(user.role),
//             ),
            
//             // Status
//             Expanded(
//               flex: 2,
//               child: _buildStatusBadge(user.status),
//             ),
            
//             // Last login
//             Expanded(
//               flex: 2,
//               child: Text(
//                 _formatLastLogin(user.lastLogin),
//                 style: TextStyle(
//                   fontSize: 13.sp,
//                   color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                 ),
//               ),
//             ),
            
//             // Actions
//             SizedBox(
//               width: 100.w,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   IconButton(
//                     icon: const Icon(Iconsax.edit, size: 18),
//                     onPressed: () => Get.toNamed('/users/${user.id}'),
//                     tooltip: 'Edit',
//                   ),
//                   IconButton(
//                     icon: const Icon(Iconsax.trash, size: 18),
//                     color: AppTheme.dangerColor,
//                     onPressed: () => _showDeleteDialog(context, user, controller),
//                     tooltip: 'Delete',
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildMobileUsersList(BuildContext context, UsersController controller) {
//     return Obx(() => controller.filteredUsers.isEmpty
//         ? Card(
//             child: Padding(
//               padding: EdgeInsets.all(40.w),
//               child: Column(
//                 children: [
//                   Icon(
//                     Iconsax.user_search,
//                     size: 64.sp,
//                     color: Get.isDarkMode ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                   ),
//                   SizedBox(height: 16.h),
//                   Text(
//                     'No users found',
//                     style: TextStyle(
//                       fontSize: 16.sp,
//                       color: Get.isDarkMode ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           )
//         : ListView.separated(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemCount: controller.filteredUsers.length,
//             separatorBuilder: (context, index) => SizedBox(height: 16.h),
//             itemBuilder: (context, index) {
//               final user = controller.filteredUsers[index];
//               return _buildMobileUserCard(context, user, controller);
//             },
//           ),
//     );
//   }

//   Widget _buildMobileUserCard(BuildContext context, UserModel user, UsersController controller) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return Card(
//       child: InkWell(
//         onTap: () => Get.toNamed('/users/${user.id}'),
//         borderRadius: BorderRadius.circular(8.r),
//         child: Padding(
//           padding: EdgeInsets.all(16.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 24.r,
//                     backgroundColor: AppTheme.primaryColor,
//                     child: Text(
//                       user.avatar,
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16.sp,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 12.w),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Flexible(
//                               child: Text(
//                                 user.name,
//                                 style: TextStyle(
//                                   fontSize: 16.sp,
//                                   fontWeight: FontWeight.w600,
//                                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                                 ),
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             ),
//                             if (user.isVerified) ...[
//                               SizedBox(width: 4.w),
//                               Icon(
//                                 Iconsax.verify5,
//                                 size: 16.sp,
//                                 color: AppTheme.successColor,
//                               ),
//                             ],
//                           ],
//                         ),
//                         SizedBox(height: 4.h),
//                         Text(
//                           user.email,
//                           style: TextStyle(
//                             fontSize: 13.sp,
//                             color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                           ),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ],
//                     ),
//                   ),
//                   PopupMenuButton(
//                     icon: const Icon(Iconsax.more),
//                     itemBuilder: (context) => [
//                       PopupMenuItem(
//                         child: const Row(
//                           children: [
//                             Icon(Iconsax.edit, size: 18),
//                             SizedBox(width: 12),
//                             Text('Edit'),
//                           ],
//                         ),
//                         onTap: () => Get.toNamed('/users/${user.id}'),
//                       ),
//                       PopupMenuItem(
//                         child: const Row(
//                           children: [
//                             Icon(Iconsax.trash, size: 18, color: AppTheme.dangerColor),
//                             SizedBox(width: 12),
//                             Text('Delete', style: TextStyle(color: AppTheme.dangerColor)),
//                           ],
//                         ),
//                         onTap: () => Future.delayed(
//                           Duration.zero,
//                           () => _showDeleteDialog(context, user, controller),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               SizedBox(height: 16.h),
//               Row(
//                 children: [
//                   _buildRoleBadge(user.role),
//                   SizedBox(width: 8.w),
//                   _buildStatusBadge(user.status),
//                 ],
//               ),
//               SizedBox(height: 12.h),
//               Row(
//                 children: [
//                   Icon(
//                     Iconsax.clock,
//                     size: 14.sp,
//                     color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                   ),
//                   SizedBox(width: 6.w),
//                   Text(
//                     'Last login: ${_formatLastLogin(user.lastLogin)}',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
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

//   Widget _buildRoleBadge(String role) {
//     Color color;
//     switch (role) {
//       case 'Admin':
//         color = AppTheme.dangerColor;
//         break;
//       case 'Moderator':
//         color = AppTheme.warningColor;
//         break;
//       default:
//         color = AppTheme.infoColor;
//     }
    
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(4.r),
//       ),
//       child: Text(
//         role,
//         style: TextStyle(
//           fontSize: 11.sp,
//           fontWeight: FontWeight.w600,
//           color: color,
//         ),
//       ),
//     );
//   }

//   Widget _buildStatusBadge(String status) {
//     Color color;
//     IconData icon;
    
//     switch (status) {
//       case 'Active':
//         color = AppTheme.successColor;
//         icon = Iconsax.tick_circle;
//         break;
//       case 'Inactive':
//         color = AppTheme.warningColor;
//         icon = Iconsax.clock;
//         break;
//       case 'Suspended':
//         color = AppTheme.dangerColor;
//         icon = Iconsax.close_circle;
//         break;
//       default:
//         color = AppTheme.secondaryColor;
//         icon = Iconsax.info_circle;
//     }
    
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(4.r),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 12.sp, color: color),
//           SizedBox(width: 4.w),
//           Text(
//             status,
//             style: TextStyle(
//               fontSize: 11.sp,
//               fontWeight: FontWeight.w600,
//               color: color,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatLastLogin(DateTime? lastLogin) {
//     if (lastLogin == null) return 'Never';
    
//     final diff = DateTime.now().difference(lastLogin);
    
//     if (diff.inMinutes < 60) {
//       return '${diff.inMinutes}m ago';
//     } else if (diff.inHours < 24) {
//       return '${diff.inHours}h ago';
//     } else if (diff.inDays < 30) {
//       return '${diff.inDays}d ago';
//     } else {
//       return '${lastLogin.day}/${lastLogin.month}/${lastLogin.year}';
//     }
//   }

//   void _showDeleteDialog(BuildContext context, UserModel user, UsersController controller) {
//     Get.dialog(
//       AlertDialog(
//         title: const Text('Delete User'),
//         content: Text('Are you sure you want to delete ${user.name}?'),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               controller.deleteUser(user.id);
//               Get.back();
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppTheme.dangerColor,
//             ),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showAddUserDialog(BuildContext context) {
//     Get.dialog(
//       AlertDialog(
//         title: const Text('Add New User'),
//         content: const Text('Add user functionality would go here with a form.'),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () => Get.back(),
//             child: const Text('Add'),
//           ),
//         ],
//       ),
//     );
//   }
// }