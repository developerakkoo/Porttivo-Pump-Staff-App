class ApiConfig {
  // Base URL - Update this to your backend server URL
  static const String baseUrl = 'https://api.port.porttivo.com/api';
  
  // API Endpoints
  static const String sendOTP = '/auth/send-otp';
  static const String refreshToken = '/auth/refresh';
  
  // Pump Staff endpoints
  static const String pumpStaffProfile = '/pump-staff/profile';
  static const String pumpStaffLogin = '/pump-staff/login';
  
  // Fuel Transaction endpoints
  static const String fuelGenerateQR = '/fuel/generate-qr';
  static const String fuelValidateQR = '/fuel/validate-qr';
  static const String fuelScanQR = '/fuel/scan-qr';
  static const String fuelConfirm = '/fuel/confirm';
  static const String fuelCancel = '/fuel/cancel';
  static const String fuelSubmit = '/fuel/submit';
  static const String fuelTransactions = '/fuel/transactions';
  static String fuelTransactionById(String id) => '/fuel/transactions/$id';
  static String fuelTransactionReceipt(String id) => '/fuel/transactions/$id/receipt';
  
  // Timeout settings
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
}
