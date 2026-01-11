// import 'package:adminpanelnew/app/controller/usercontroller.dart';
// import 'package:adminpanelnew/app/modules/user_modul.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:iconsax/iconsax.dart';
// import '../../layout/dashboard_layout.dart';
// import '../../theme/app_theme.dart';

// class UserDetailsPage extends StatefulWidget {
//   const UserDetailsPage({super.key});

//   @override
//   State<UserDetailsPage> createState() => _UserDetailsPageState();
// }

// class _UserDetailsPageState extends State<UserDetailsPage> {
//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _nameController;
//   late TextEditingController _emailController;
//   late TextEditingController _phoneController;
//   late TextEditingController _locationController;
  
//   String selectedRole = 'User';
//   String selectedStatus = 'Active';
//   bool isVerified = false;

//   @override
//   void initState() {
//     super.initState();
//     final usersController = Get.find<UsersController>();
//     final userId = Get.parameters['id'];
//     final user = usersController.getUserById(userId ?? '');
    
//     _nameController = TextEditingController(text: user?.name ?? '');
//     _emailController = TextEditingController(text: user?.email ?? '');
//     _phoneController = TextEditingController(text: user?.phone ?? '');
//     _locationController = TextEditingController(text: user?.location ?? '');
    
//     if (user != null) {
//       selectedRole = user.role;
//       selectedStatus = user.status;
//       isVerified = user.isVerified;
//     }
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _locationController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final usersController = Get.find<UsersController>();
//     final userId = Get.parameters['id'];
//     final user = usersController.getUserById(userId ?? '');
    
//     if (user == null) {
//       return DashboardLayout(
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 Iconsax.user_search,
//                 size: 64.sp,
//                 color: AppTheme.lightTextSecondary,
//               ),
//               SizedBox(height: 16.h),
//               Text(
//                 'User not found',
//                 style: TextStyle(
//                   fontSize: 18.sp,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               SizedBox(height: 24.h),
//               ElevatedButton(
//                 onPressed: () => Get.back(),
//                 child: const Text('Go Back'),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return DashboardLayout(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Breadcrumb and actions
//           Row(
//             children: [
//               InkWell(
//                 onTap: () => Get.back(),
//                 child: Row(
//                   children: [
//                     Icon(
//                       Iconsax.arrow_left,
//                       size: 20.sp,
//                       color: AppTheme.primaryColor,
//                     ),
//                     SizedBox(width: 8.w),
//                     Text(
//                       'Back to Users',
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: AppTheme.primaryColor,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const Spacer(),
//               OutlinedButton.icon(
//                 onPressed: () => _showDeleteDialog(context, user, usersController),
//                 icon: const Icon(Iconsax.trash, size: 18),
//                 label: const Text('Delete User'),
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: AppTheme.dangerColor,
//                   side: const BorderSide(color: AppTheme.dangerColor),
//                 ),
//               ),
//             ],
//           ),
          
//           SizedBox(height: 24.h),
          
//           // Page header
//           Text(
//             'User Details',
//             style: TextStyle(
//               fontSize: 28.sp,
//               fontWeight: FontWeight.bold,
//               color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//             ),
//           ),
//           SizedBox(height: 8.h),
//           Text(
//             'View and manage user information',
//             style: TextStyle(
//               fontSize: 14.sp,
//               color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//             ),
//           ),
          
//           SizedBox(height: 32.h),
          
//           // Main content
//           LayoutBuilder(
//             builder: (context, constraints) {
//               final isMobile = constraints.maxWidth < 768;
              
//               return isMobile
//                   ? Column(
//                       children: [
//                         _buildUserOverviewCard(context, user),
//                         SizedBox(height: 24.h),
//                         _buildUserDetailsForm(context, user, usersController),
//                         SizedBox(height: 24.h),
//                         _buildActivityCard(context, user),
//                       ],
//                     )
//                   : Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           flex: 1,
//                           child: Column(
//                             children: [
//                               _buildUserOverviewCard(context, user),
//                               SizedBox(height: 24.h),
//                               _buildActivityCard(context, user),
//                             ],
//                           ),
//                         ),
//                         SizedBox(width: 24.w),
//                         Expanded(
//                           flex: 2,
//                           child: _buildUserDetailsForm(context, user, usersController),
//                         ),
//                       ],
//                     );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildUserOverviewCard(BuildContext context, UserModel user) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return Card(
//       child: Padding(
//         padding: EdgeInsets.all(24.w),
//         child: Column(
//           children: [
//             CircleAvatar(
//               radius: 50.r,
//               backgroundColor: AppTheme.primaryColor,
//               child: Text(
//                 user.avatar,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 36.sp,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             SizedBox(height: 16.h),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   user.name,
//                   style: TextStyle(
//                     fontSize: 20.sp,
//                     fontWeight: FontWeight.bold,
//                     color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                   ),
//                 ),
//                 if (user.isVerified) ...[
//                   SizedBox(width: 8.w),
//                   Icon(
//                     Iconsax.verify5,
//                     size: 20.sp,
//                     color: AppTheme.successColor,
//                   ),
//                 ],
//               ],
//             ),
//             SizedBox(height: 4.h),
//             Text(
//               user.email,
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//               ),
//             ),
//             SizedBox(height: 20.h),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _buildRoleBadge(user.role),
//                 SizedBox(width: 12.w),
//                 _buildStatusBadge(user.status),
//               ],
//             ),
//             SizedBox(height: 24.h),
//             Divider(color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder),
//             SizedBox(height: 16.h),
//             _buildInfoRow(context, Iconsax.call, user.phone),
//             SizedBox(height: 12.h),
//             _buildInfoRow(context, Iconsax.location, user.location ?? 'Not specified'),
//             SizedBox(height: 12.h),
//             _buildInfoRow(
//               context,
//               Iconsax.calendar,
//               'Joined ${_formatDate(user.createdAt)}',
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoRow(BuildContext context, IconData icon, String text) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return Row(
//       children: [
//         Icon(
//           icon,
//           size: 18.sp,
//           color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//         ),
//         SizedBox(width: 12.w),
//         Expanded(
//           child: Text(
//             text,
//             style: TextStyle(
//               fontSize: 14.sp,
//               color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildUserDetailsForm(BuildContext context, UserModel user, UsersController controller) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return Card(
//       child: Padding(
//         padding: EdgeInsets.all(24.w),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Personal Information',
//                 style: TextStyle(
//                   fontSize: 18.sp,
//                   fontWeight: FontWeight.w600,
//                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                 ),
//               ),
//               SizedBox(height: 24.h),
              
//               // Name field
//               Text(
//                 'Full Name',
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w500,
//                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                 ),
//               ),
//               SizedBox(height: 8.h),
//               TextFormField(
//                 controller: _nameController,
//                 decoration: const InputDecoration(
//                   hintText: 'Enter full name',
//                   prefixIcon: Icon(Iconsax.user),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter a name';
//                   }
//                   return null;
//                 },
//               ),
              
//               SizedBox(height: 20.h),
              
//               // Email field
//               Text(
//                 'Email Address',
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w500,
//                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                 ),
//               ),
//               SizedBox(height: 8.h),
//               TextFormField(
//                 controller: _emailController,
//                 decoration: const InputDecoration(
//                   hintText: 'Enter email',
//                   prefixIcon: Icon(Iconsax.sms),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter an email';
//                   }
//                   if (!GetUtils.isEmail(value)) {
//                     return 'Please enter a valid email';
//                   }
//                   return null;
//                 },
//               ),
              
//               SizedBox(height: 20.h),
              
//               // Phone field
//               Text(
//                 'Phone Number',
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w500,
//                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                 ),
//               ),
//               SizedBox(height: 8.h),
//               TextFormField(
//                 controller: _phoneController,
//                 decoration: const InputDecoration(
//                   hintText: 'Enter phone number',
//                   prefixIcon: Icon(Iconsax.call),
//                 ),
//               ),
              
//               SizedBox(height: 20.h),
              
//               // Location field
//               Text(
//                 'Location',
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w500,
//                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                 ),
//               ),
//               SizedBox(height: 8.h),
//               TextFormField(
//                 controller: _locationController,
//                 decoration: const InputDecoration(
//                   hintText: 'Enter location',
//                   prefixIcon: Icon(Iconsax.location),
//                 ),
//               ),
              
//               SizedBox(height: 24.h),
//               Divider(color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder),
//               SizedBox(height: 24.h),
              
//               // Role and Status
//               Text(
//                 'Account Settings',
//                 style: TextStyle(
//                   fontSize: 18.sp,
//                   fontWeight: FontWeight.w600,
//                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                 ),
//               ),
//               SizedBox(height: 24.h),
              
//               Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Role',
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w500,
//                             color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                           ),
//                         ),
//                         SizedBox(height: 8.h),
//                         DropdownButtonFormField<String>(
//                           value: selectedRole,
//                           decoration: const InputDecoration(
//                             prefixIcon: Icon(Iconsax.user_tag),
//                           ),
//                           items: ['Admin', 'Moderator', 'User']
//                               .map((role) => DropdownMenuItem(
//                                     value: role,
//                                     child: Text(role),
//                                   ))
//                               .toList(),
//                           onChanged: (value) {
//                             setState(() {
//                               selectedRole = value ?? 'User';
//                             });
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(width: 16.w),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Status',
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w500,
//                             color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                           ),
//                         ),
//                         SizedBox(height: 8.h),
//                         DropdownButtonFormField<String>(
//                           value: selectedStatus,
//                           decoration: const InputDecoration(
//                             prefixIcon: Icon(Iconsax.status),
//                           ),
//                           items: ['Active', 'Inactive', 'Suspended']
//                               .map((status) => DropdownMenuItem(
//                                     value: status,
//                                     child: Text(status),
//                                   ))
//                               .toList(),
//                           onChanged: (value) {
//                             setState(() {
//                               selectedStatus = value ?? 'Active';
//                             });
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
              
//               SizedBox(height: 20.h),
              
//               // Verified checkbox
//               CheckboxListTile(
//                 value: isVerified,
//                 onChanged: (value) {
//                   setState(() {
//                     isVerified = value ?? false;
//                   });
//                 },
//                 title: Text(
//                   'Verified Account',
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                   ),
//                 ),
//                 subtitle: Text(
//                   'Mark this account as verified',
//                   style: TextStyle(
//                     fontSize: 12.sp,
//                     color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                   ),
//                 ),
//                 activeColor: AppTheme.successColor,
//                 contentPadding: EdgeInsets.zero,
//               ),
              
//               SizedBox(height: 32.h),
              
//               // Save button
//               SizedBox(
//                 width: double.infinity,
//                 height: 48.h,
//                 child: ElevatedButton.icon(
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       // Update user logic here
//                       Get.snackbar(
//                         'Success',
//                         'User updated successfully',
//                         snackPosition: SnackPosition.TOP,
//                       );
//                     }
//                   },
//                   icon: const Icon(Iconsax.tick_circle),
//                   label: const Text('Save Changes'),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildActivityCard(BuildContext context, UserModel user) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return Card(
//       child: Padding(
//         padding: EdgeInsets.all(24.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Activity',
//               style: TextStyle(
//                 fontSize: 18.sp,
//                 fontWeight: FontWeight.w600,
//                 color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//               ),
//             ),
//             SizedBox(height: 20.h),
//             _buildActivityItem(
//               context,
//               Iconsax.login,
//               'Last Login',
//               user.lastLogin != null 
//                   ? _formatDateTime(user.lastLogin!)
//                   : 'Never',
//               AppTheme.successColor,
//             ),
//             SizedBox(height: 16.h),
//             _buildActivityItem(
//               context,
//               Iconsax.calendar_add,
//               'Account Created',
//               _formatDateTime(user.createdAt),
//               AppTheme.primaryColor,
//             ),
//             SizedBox(height: 16.h),
//             _buildActivityItem(
//               context,
//               Iconsax.document_text,
//               'Total Posts',
//               '0',
//               AppTheme.infoColor,
//             ),
//             SizedBox(height: 16.h),
//             _buildActivityItem(
//               context,
//               Iconsax.message,
//               'Total Messages',
//               '0',
//               AppTheme.warningColor,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildActivityItem(
//     BuildContext context,
//     IconData icon,
//     String label,
//     String value,
//     Color color,
//   ) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return Row(
//       children: [
//         Container(
//           width: 40.w,
//           height: 40.w,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.12),
//             borderRadius: BorderRadius.circular(8.r),
//           ),
//           child: Icon(icon, color: color, size: 20.sp),
//         ),
//         SizedBox(width: 12.w),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 13.sp,
//                   color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
//                 ),
//               ),
//               Text(
//                 value,
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w600,
//                   color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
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
//       padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(6.r),
//       ),
//       child: Text(
//         role,
//         style: TextStyle(
//           fontSize: 12.sp,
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
//       padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(6.r),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 14.sp, color: color),
//           SizedBox(width: 6.w),
//           Text(
//             status,
//             style: TextStyle(
//               fontSize: 12.sp,
//               fontWeight: FontWeight.w600,
//               color: color,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year}';
//   }

//   String _formatDateTime(DateTime date) {
//     final now = DateTime.now();
//     final diff = now.difference(date);
    
//     if (diff.inMinutes < 60) {
//       return '${diff.inMinutes} minutes ago';
//     } else if (diff.inHours < 24) {
//       return '${diff.inHours} hours ago';
//     } else if (diff.inDays < 7) {
//       return '${diff.inDays} days ago';
//     } else {
//       return '${date.day}/${date.month}/${date.year}';
//     }
//   }

//   void _showDeleteDialog(BuildContext context, UserModel user, UsersController controller) {
//     Get.dialog(
//       AlertDialog(
//         title: const Text('Delete User'),
//         content: Text('Are you sure you want to delete ${user.name}? This action cannot be undone.'),
//         actions: [
//           TextButton(
//             onPressed: () => Get.back(),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               controller.deleteUser(user.id);
//               Get.back();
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
// }