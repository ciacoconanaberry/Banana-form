import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_filling/src/domain/repositories/form_repository.dart';
import 'package:contracts/contracts.dart';
import 'package:uuid/uuid.dart';

class FormController extends StateNotifier<AsyncValue<void>> {
  final FormRepository _repository;
  final String _formCode;

  FormController(this._repository, this._formCode) : super(const AsyncValue.data(null));

  Future<void> submit(Map<String, String> formData) async {
    state = const AsyncValue.loading();
    try {
      final submission = FormSubmission(
        formCode: _formCode,
        formData: formData,
      );
      await _repository.submitForm(submission);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      // If submission fails, save to offline queue
      final offline = OfflineSubmission(
        id: const Uuid().v4(),
        formCode: _formCode,
        formData: formData,
        timestamp: DateTime.now().toIso8601String(),
        status: 'pending',
      );
      await _repository.saveToOfflineQueue(offline);
      state = AsyncValue.error(e, st);
    }
  }
}
