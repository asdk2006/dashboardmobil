// <?php
// require_once __DIR__ . '/../config/database.php';
// require_once __DIR__ . '/../helpers/response.php';
// require_once __DIR__ . '/../helpers/validator.php';
// require_once __DIR__ . '/../middleware/auth.php';

// class AuthController {
//     private $db;

//     public function __construct() {
//         $database = new Database();
//         $this->db = $database->getConnection();
        
//         if ($this->db === null) {
//             Response::serverError('Database connection failed');
//         }
//     }

//     public function login() {
//         $data = json_decode(file_get_contents("php://input"), true);

//         // Validate input
//         $validator = new Validator();
//         $validator
//             ->required('email', $data['email'] ?? '', 'Email')
//             ->email('email', $data['email'] ?? '')
//             ->required('password', $data['password'] ?? '', 'Password')
//             ->minLength('password', $data['password'] ?? '', 6, 'Password');

//         if ($validator->hasErrors()) {
//             Response::validationError($validator->getErrors());
//         }

//         try {
//             // Check if user exists
//             $query = "SELECT * FROM admin_users WHERE email = :email LIMIT 1";
//             $stmt = $this->db->prepare($query);
//             $stmt->bindParam(':email', $data['email']);
//             $stmt->execute();

//             if ($stmt->rowCount() === 0) {
//                 Response::error('Invalid email or password', null, 401);
//             }

//             $user = $stmt->fetch();

//             // Verify password
//             if (!password_verify($data['password'], $user['password'])) {
//                 Response::error('Invalid email or password', null, 401);
//             }

//             // Generate token
//             $token = AuthMiddleware::generateToken();
//             $expiresAt = date('Y-m-d H:i:s', strtotime('+7 days'));

//             // Create session
//             $query = "INSERT INTO sessions (admin_id, token, expires_at) VALUES (:admin_id, :token, :expires_at)";
//             $stmt = $this->db->prepare($query);
//             $stmt->bindParam(':admin_id', $user['id']);
//             $stmt->bindParam(':token', $token);
//             $stmt->bindParam(':expires_at', $expiresAt);
//             $stmt->execute();

//             // Log activity
//             $this->logActivity($user['id'], 'login', 'Admin logged in');

//             Response::success('Login successful', [
//                 'token' => $token,
//                 'user' => [
//                     'id' => $user['id'],
//                     'email' => $user['email'],
//                     'name' => $user['name']
//                 ],
//                 'expires_at' => $expiresAt
//             ]);

//         } catch (PDOException $e) {
//             error_log("Login error: " . $e->getMessage());
//             Response::serverError('Login failed. Please try again');
//         }
//     }

//     public function logout() {
//         $auth = new AuthMiddleware();
//         $admin = $auth->authenticate();

//         $headers = getallheaders();
//         preg_match('/Bearer\s+(.*)$/i', $headers['Authorization'], $matches);
//         $token = $matches[1];

//         try {
//             // Delete session
//             $query = "DELETE FROM sessions WHERE token = :token";
//             $stmt = $this->db->prepare($query);
//             $stmt->bindParam(':token', $token);
//             $stmt->execute();

//             // Log activity
//             $this->logActivity($admin['id'], 'logout', 'Admin logged out');

//             Response::success('Logout successful');

//         } catch (PDOException $e) {
//             error_log("Logout error: " . $e->getMessage());
//             Response::serverError('Logout failed');
//         }
//     }

//     private function logActivity($adminId, $action, $description) {
//         try {
//             $ipAddress = $_SERVER['REMOTE_ADDR'] ?? 'Unknown';
//             $userAgent = $_SERVER['HTTP_USER_AGENT'] ?? 'Unknown';

//             $query = "INSERT INTO activity_logs (admin_id, action, description, ip_address, user_agent) 
//                       VALUES (:admin_id, :action, :description, :ip_address, :user_agent)";
//             $stmt = $this->db->prepare($query);
//             $stmt->bindParam(':admin_id', $adminId);
//             $stmt->bindParam(':action', $action);
//             $stmt->bindParam(':description', $description);
//             $stmt->bindParam(':ip_address', $ipAddress);
//             $stmt->bindParam(':user_agent', $userAgent);
//             $stmt->execute();
//         } catch (PDOException $e) {
//             error_log("Activity log error: " . $e->getMessage());
//         }
//     }
// }
// ?>


import 'package:adminpanelnew/app/route/app_route.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final RxBool isAuthenticated = false.obs;
  final RxBool isLoading = false.obs;
  final Rx<String?> userEmail = Rx<String?>(null);
  final Rx<String?> userName = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    checkAuthStatus();
  }

  void checkAuthStatus() {
    // Check if user is already logged in
    // This would typically check local storage or secure storage
    isAuthenticated.value = false;
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock login validation
      if (email.isNotEmpty && password.isNotEmpty) {
        isAuthenticated.value = true;
        userEmail.value = email;
        userName.value = email.split('@')[0];
        
        Get.offAllNamed(AppRoutes.dashboard);
        Get.snackbar(
          'Success',
          'Welcome back!',
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 2),
        );
      } else {
        Get.snackbar(
          'Error',
          'Invalid credentials',
          snackPosition: SnackPosition.TOP,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Login failed: ${e.toString()}',
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    isAuthenticated.value = false;
    userEmail.value = null;
    userName.value = null;
    Get.offAllNamed(AppRoutes.login);
  }
}