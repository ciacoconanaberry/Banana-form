import 'package:contracts/contracts.dart';

abstract class FormRepository {
  Future<SubmitResponse> submitForm(FormSubmission submission);
  Future<void> saveToOfflineQueue(OfflineSubmission submission);
  Future<List<OfflineSubmission>> getOfflineQueue();
}
