// // <?php
// // require_once __DIR__ . '/../config/database.php';
// // require_once __DIR__ . '/../helpers/response.php';
// // require_once __DIR__ . '/../helpers/validator.php';
// // require_once __DIR__ . '/../middleware/auth.php';

// class UsersController {
//     private $db;

//     public function __construct() {
//         $database = new Database();
//         $this->db = $database->getConnection();
        
//         if ($this->db === null) {
//             Response::serverError('Database connection failed');
//         }
//     }

//     public function getAll() {
//         $auth = new AuthMiddleware();
//         $auth->authenticate();

//         // Get query parameters
//         $search = $_GET['search'] ?? '';
//         $role = $_GET['role'] ?? '';
//         $status = $_GET['status'] ?? '';
//         $page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
//         $limit = isset($_GET['limit']) ? (int)$_GET['limit'] : 10;
//         $offset = ($page - 1) * $limit;

//         try {
//             // Build query
//             $conditions = [];
//             $params = [];

//             if (!empty($search)) {
//                 $conditions[] = "(name LIKE :search OR email LIKE :search)";
//                 $params[':search'] = "%$search%";
//             }

//             if (!empty($role) && $role !== 'All') {
//                 $conditions[] = "role = :role";
//                 $params[':role'] = $role;
//             }

//             if (!empty($status) && $status !== 'All') {
//                 $conditions[] = "status = :status";
//                 $params[':status'] = $status;
//             }

//             $whereClause = !empty($conditions) ? 'WHERE ' . implode(' AND ', $conditions) : '';

//             // Get total count
//             $countQuery = "SELECT COUNT(*) as total FROM users $whereClause";
//             $stmt = $this->db->prepare($countQuery);
//             foreach ($params as $key => $value) {
//                 $stmt->bindValue($key, $value);
//             }
//             $stmt->execute();
//             $total = $stmt->fetch()['total'];

//             // Get users
//             $query = "SELECT id, name, email, phone, role, status, avatar, location, 
//                              is_verified, last_login, created_at, updated_at 
//                       FROM users $whereClause 
//                       ORDER BY created_at DESC 
//                       LIMIT :limit OFFSET :offset";
            
//             $stmt = $this->db->prepare($query);
//             foreach ($params as $key => $value) {
//                 $stmt->bindValue($key, $value);
//             }
//             $stmt->bindValue(':limit', $limit, PDO::PARAM_INT);
//             $stmt->bindValue(':offset', $offset, PDO::PARAM_INT);
//             $stmt->execute();

//             $users = $stmt->fetchAll();

//             // Format users
//             foreach ($users as &$user) {
//                 $user['is_verified'] = (bool)$user['is_verified'];
//                 $user['id'] = (string)$user['id'];
//             }

//             Response::success('Users retrieved successfully', [
//                 'users' => $users,
//                 'pagination' => [
//                     'total' => (int)$total,
//                     'page' => $page,
//                     'limit' => $limit,
//                     'total_pages' => ceil($total / $limit)
//                 ]
//             ]);

//         } catch (PDOException $e) {
//             error_log("Get users error: " . $e->getMessage());
//             Response::serverError('Failed to retrieve users');
//         }
//     }

//     public function getById($id) {
//         $auth = new AuthMiddleware();
//         $auth->authenticate();

//         if (!is_numeric($id)) {
//             Response::error('Invalid user ID', ['id' => 'User ID must be a number']);
//         }

//         try {
//             $query = "SELECT id, name, email, phone, role, status, avatar, location, 
//                              is_verified, last_login, created_at, updated_at 
//                       FROM users WHERE id = :id LIMIT 1";
            
//             $stmt = $this->db->prepare($query);
//             $stmt->bindParam(':id', $id, PDO::PARAM_INT);
//             $stmt->execute();

//             if ($stmt->rowCount() === 0) {
//                 Response::notFound('User not found');
//             }

//             $user = $stmt->fetch();
//             $user['is_verified'] = (bool)$user['is_verified'];
//             $user['id'] = (string)$user['id'];

//             Response::success('User retrieved successfully', ['user' => $user]);

//         } catch (PDOException $e) {
//             error_log("Get user error: " . $e->getMessage());
//             Response::serverError('Failed to retrieve user');
//         }
//     }

//     public function create() {
//         $auth = new AuthMiddleware();
//         $admin = $auth->authenticate();

//         $data = json_decode(file_get_contents("php://input"), true);

//         // Validate input
//         $validator = new Validator();
//         $validator
//             ->required('name', $data['name'] ?? '', 'Name')
//             ->maxLength('name', $data['name'] ?? '', 100, 'Name')
//             ->required('email', $data['email'] ?? '', 'Email')
//             ->email('email', $data['email'] ?? '')
//             ->maxLength('email', $data['email'] ?? '', 100, 'Email')
//             ->required('password', $data['password'] ?? '', 'Password')
//             ->minLength('password', $data['password'] ?? '', 6, 'Password')
//             ->phone('phone', $data['phone'] ?? '')
//             ->inArray('role', $data['role'] ?? '', ['Admin', 'Moderator', 'User'], 'Role')
//             ->inArray('status', $data['status'] ?? '', ['Active', 'Inactive', 'Suspended'], 'Status');

//         if ($validator->hasErrors()) {
//             Response::validationError($validator->getErrors());
//         }

//         try {
//             // Check if email already exists
//             $checkQuery = "SELECT id FROM users WHERE email = :email LIMIT 1";
//             $stmt = $this->db->prepare($checkQuery);
//             $stmt->bindParam(':email', $data['email']);
//             $stmt->execute();

//             if ($stmt->rowCount() > 0) {
//                 Response::error('Email already exists', ['email' => 'This email is already registered'], 409);
//             }

//             // Hash password
//             $hashedPassword = password_hash($data['password'], PASSWORD_DEFAULT);

//             // Generate avatar
//             $nameParts = explode(' ', $data['name']);
//             $avatar = strtoupper(substr($nameParts[0], 0, 1));
//             if (isset($nameParts[1])) {
//                 $avatar .= strtoupper(substr($nameParts[1], 0, 1));
//             }

//             // Insert user
//             $query = "INSERT INTO users (name, email, password, phone, role, status, avatar, location, is_verified) 
//                       VALUES (:name, :email, :password, :phone, :role, :status, :avatar, :location, :is_verified)";
            
//             $stmt = $this->db->prepare($query);
//             $stmt->bindParam(':name', $data['name']);
//             $stmt->bindParam(':email', $data['email']);
//             $stmt->bindParam(':password', $hashedPassword);
//             $stmt->bindParam(':phone', $data['phone']);
//             $stmt->bindParam(':role', $data['role']);
//             $stmt->bindParam(':status', $data['status']);
//             $stmt->bindParam(':avatar', $avatar);
//             $stmt->bindParam(':location', $data['location']);
//             $isVerified = isset($data['is_verified']) ? (int)$data['is_verified'] : 0;
//             $stmt->bindParam(':is_verified', $isVerified, PDO::PARAM_INT);
//             $stmt->execute();

//             $userId = $this->db->lastInsertId();

//             // Log activity
//             $this->logActivity($admin['id'], 'create_user', "Created user: {$data['email']}");

//             Response::success('User created successfully', ['user_id' => $userId], 201);

//         } catch (PDOException $e) {
//             error_log("Create user error: " . $e->getMessage());
//             Response::serverError('Failed to create user');
//         }
//     }

//     public function update($id) {
//         $auth = new AuthMiddleware();
//         $admin = $auth->authenticate();

//         if (!is_numeric($id)) {
//             Response::error('Invalid user ID', ['id' => 'User ID must be a number']);
//         }

//         $data = json_decode(file_get_contents("php://input"), true);

//         // Validate input
//         $validator = new Validator();
//         $validator
//             ->maxLength('name', $data['name'] ?? '', 100, 'Name')
//             ->email('email', $data['email'] ?? '')
//             ->maxLength('email', $data['email'] ?? '', 100, 'Email')
//             ->phone('phone', $data['phone'] ?? '')
//             ->inArray('role', $data['role'] ?? '', ['Admin', 'Moderator', 'User'], 'Role')
//             ->inArray('status', $data['status'] ?? '', ['Active', 'Inactive', 'Suspended'], 'Status');

//         if ($validator->hasErrors()) {
//             Response::validationError($validator->getErrors());
//         }

//         try {
//             // Check if user exists
//             $checkQuery = "SELECT id, email FROM users WHERE id = :id LIMIT 1";
//             $stmt = $this->db->prepare($checkQuery);
//             $stmt->bindParam(':id', $id, PDO::PARAM_INT);
//             $stmt->execute();

//             if ($stmt->rowCount() === 0) {
//                 Response::notFound('User not found');
//             }

//             $currentUser = $stmt->fetch();

//             // Check if email is being changed and if it already exists
//             if (isset($data['email']) && $data['email'] !== $currentUser['email']) {
//                 $emailCheckQuery = "SELECT id FROM users WHERE email = :email AND id != :id LIMIT 1";
//                 $stmt = $this->db->prepare($emailCheckQuery);
//                 $stmt->bindParam(':email', $data['email']);
//                 $stmt->bindParam(':id', $id, PDO::PARAM_INT);
//                 $stmt->execute();

//                 if ($stmt->rowCount() > 0) {
//                     Response::error('Email already exists', ['email' => 'This email is already registered'], 409);
//                 }
//             }

//             // Build update query dynamically
//             $updateFields = [];
//             $params = [':id' => $id];

//             $allowedFields = ['name', 'email', 'phone', 'role', 'status', 'location'];
//             foreach ($allowedFields as $field) {
//                 if (isset($data[$field])) {
//                     $updateFields[] = "$field = :$field";
//                     $params[":$field"] = $data[$field];
//                 }
//             }

//             if (isset($data['is_verified'])) {
//                 $updateFields[] = "is_verified = :is_verified";
//                 $params[':is_verified'] = (int)$data['is_verified'];
//             }

//             if (empty($updateFields)) {
//                 Response::error('No fields to update', null, 400);
//             }

//             $query = "UPDATE users SET " . implode(', ', $updateFields) . " WHERE id = :id";
//             $stmt = $this->db->prepare($query);
            
//             foreach ($params as $key => $value) {
//                 $stmt->bindValue($key, $value);
//             }
            
//             $stmt->execute();

//             // Log activity
//             $this->logActivity($admin['id'], 'update_user', "Updated user ID: $id");

//             Response::success('User updated successfully');

//         } catch (PDOException $e) {
//             error_log("Update user error: " . $e->getMessage());
//             Response::serverError('Failed to update user');
//         }
//     }

//     public function delete($id) {
//         $auth = new AuthMiddleware();
//         $admin = $auth->authenticate();

//         if (!is_numeric($id)) {
//             Response::error('Invalid user ID', ['id' => 'User ID must be a number']);
//         }

//         try {
//             // Check if user exists
//             $checkQuery = "SELECT email FROM users WHERE id = :id LIMIT 1";
//             $stmt = $this->db->prepare($checkQuery);
//             $stmt->bindParam(':id', $id, PDO::PARAM_INT);
//             $stmt->execute();

//             if ($stmt->rowCount() === 0) {
//                 Response::notFound('User not found');
//             }

//             $user = $stmt->fetch();

//             // Delete user
//             $query = "DELETE FROM users WHERE id = :id";
//             $stmt = $this->db->prepare($query);
//             $stmt->bindParam(':id', $id, PDO::PARAM_INT);
//             $stmt->execute();

//             // Log activity
//             $this->logActivity($admin['id'], 'delete_user', "Deleted user: {$user['email']}");

//             Response::success('User deleted successfully');

//         } catch (PDOException $e) {
//             error_log("Delete user error: " . $e->getMessage());
//             Response::serverError('Failed to delete user');
//         }
//     }

//     public function getStats() {
//         $auth = new AuthMiddleware();
//         $auth->authenticate();

//         try {
//             $query = "SELECT 
//                         COUNT(*) as total_users,
//                         SUM(CASE WHEN status = 'Active' THEN 1 ELSE 0 END) as active_users,
//                         SUM(CASE WHEN status = 'Inactive' THEN 1 ELSE 0 END) as inactive_users,
//                         SUM(CASE WHEN status = 'Suspended' THEN 1 ELSE 0 END) as suspended_users,
//                         SUM(CASE WHEN is_verified = 1 THEN 1 ELSE 0 END) as verified_users
//                       FROM users";
            
//             $stmt = $this->db->prepare($query);
//             $stmt->execute();
//             $stats = $stmt->fetch();

//             Response::success('Statistics retrieved successfully', ['stats' => $stats]);

//         } catch (PDOException $e) {
//             error_log("Get stats error: " . $e->getMessage());
//             Response::serverError('Failed to retrieve statistics');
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