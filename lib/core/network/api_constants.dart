// TODO: Define API Constants
const String baseUrl = 'https://ecommerce.routemisr.com/api/v1/';


class AuthEndPoint {
  static const String signup = 'auth/signup';
  static const String signin = 'auth/signin';
  static const String forgotPassword = 'auth/forgotPasswords';
  static const String verifyResetCode = 'auth/verifyResetCode';
  static const String updatePassword = 'auth/update-password'; // Update logged user password
  static const String resetPassword = 'auth/resetPassword';
  static const String updateUserData = 'auth/update-user-data'; // Update logged user data
  static const String getAllUsers = 'auth/users';
  static const String verifyToken = 'auth/verifyToken';
}