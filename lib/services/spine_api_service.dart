import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../config.dart';


class SpineApiService {
  
  static const String _baseUrl = AppConfig.baseUrl;
  
 
  Future<Map<String, dynamic>> uploadSpineImage(File imageFile) async {
    try {
      final uri = Uri.parse('$_baseUrl/predict');
      
      
      var request = http.MultipartRequest('POST', uri);
      
    
      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          imageFile.path,
        ),
      );
      
     
      final streamedResponse = await request.send();
      
      
      final response = await http.Response.fromStream(streamedResponse);
      
      
      if (response.statusCode == 200) {
        
        debugPrint('🔵 API Raw Response: ${response.body}');
        final Map<String, dynamic> result = json.decode(response.body);
        
        
        if (!result.containsKey('class') || 
            !result.containsKey('confidence') || 
            !result.containsKey('report')) {
          throw Exception('استجابة غير صحيحة من الخادم: حقول ناقصة');
        }
        
        return result;
      } else {
        throw Exception('فشل التحليل: ${response.statusCode} - ${response.body}');
      }
    } on SocketException catch (e) {
      throw Exception('خطأ في الاتصال بالإنترنت: ${e.message}');
    } on FormatException catch (e) {
      throw Exception('خطأ في تنسيق البيانات: ${e.message}');
    } catch (e) {
      throw Exception('خطأ في الاتصال بالخادم: ${e.toString()}');
    }
  }
}
