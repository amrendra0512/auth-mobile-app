
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/failure.dart';
import '../../../../core/utils/logger.dart';
import '../../data/dashboard_repository.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this._repository) : super(const DashboardState.initial()) {
    on<DashboardStarted>(_onStarted);
  }

  final DashboardRepository _repository;

  Future<void> _onStarted(
    DashboardStarted event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardState.loading());
    try {
      await _repositoryCall();
      emit(const DashboardState.success());
    } catch (e, st) {
      AppLogger.error('DashboardBloc error', e, st);
      emit(DashboardState.failure(Failure(e.toString())));
    }
  }

  Future<void> _repositoryCall() async {
    // TODO: call appropriate repo method
  }
}
