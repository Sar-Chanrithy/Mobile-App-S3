import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/student_model.dart';
import '../services/student_service.dart';

final _studentServiceProvider = Provider<StudentService>((ref) {
  return StudentService();
});

class StudentNotifier extends AsyncNotifier<List<StudentModel>> {
  @override
  Future<List<StudentModel>> build() async {
    final service = ref.watch(_studentServiceProvider);
    return service.fetch();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(_studentServiceProvider);
      return service.fetch();
    });
  }
}

final studentProvider =
    AsyncNotifierProvider<StudentNotifier, List<StudentModel>>(
  StudentNotifier.new,
);
