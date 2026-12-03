import 'base_api_service.dart';

class ChatApiService extends BaseApiService {
  Future<String> ask(String provinceId, String crop, String question) => request(
        (dio) => dio.post('/chat', data: {'province_id': provinceId, 'crop': crop, 'question': question}),
        (data) => (data as Map<String, dynamic>)['answer'] as String,
      );
}
