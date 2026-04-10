import 'dart:io';

import 'package:api_project/data/services/api_service.dart';

class ErrorHandler {
  static String getMessage(dynamic error) {
    // 🌐 Network errors
    if (error is SocketException) {
      return "🌐 No celestial connection\nCheck your internet";
    }
    if (error is HttpException) {
      return "🌐 Server unreachable\nTry again later";
    }
    
    // 💎 Custom API errors
    if (error is ApiException) {
      return error.message;
    }
    
    // 📱 Generic fallback
    return "🌌 Celestial disturbance\nTap to retry";
  }
}