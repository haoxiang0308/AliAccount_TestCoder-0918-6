// Thrift service definition example
namespace py thrift_service
namespace java thrift_service

// Define a simple struct for user data
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: bool active = true
}

// Define an exception
exception UserNotFound {
  1: string message
}

// Define the main service with RPC methods
service UserService {
  // Create a new user
  User create_user(1: User user),

  // Get user by ID
  User get_user(1: i32 user_id) throws (1: UserNotFound e),

  // Update user information
  User update_user(1: User user) throws (1: UserNotFound e),

  // Delete user by ID
  bool delete_user(1: i32 user_id) throws (1: UserNotFound e),

  // Get all active users
  list<User> get_all_users(),

  // Check if service is alive
  bool ping(),

  // Get server timestamp
  i64 get_server_time()
}