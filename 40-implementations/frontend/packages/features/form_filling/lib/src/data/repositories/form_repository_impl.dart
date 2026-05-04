import 'package:dio/dio.dart';
import 'package:form_filling/src/domain/repositories/form_repository.dart';
import 'package:contracts/contracts.dart';

class FormRepositoryImpl implements FormRepository {
  final Dio _dio;

  FormRepositoryImpl(this._dio);

  @override
  Future<SubmitResponse> submitForm(FormSubmission submission) async {
    try {
      final response = await _dio.post(
        '/forms/submit',
        data: submission.toJson(),
      );
      return SubmitResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> saveToOfflineQueue(OfflineSubmission submission) async {
    // For MVP, we'll just log this. In a real app, use Hive or SQFlite
    print('Saving to offline queue: ${submission.id}');
  }

  @override
  Future<List<OfflineSubmission>> getOfflineQueue() async {
    return [];
  }
}
