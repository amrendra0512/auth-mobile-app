
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/failure.dart';
import '../../../../core/utils/logger.dart';
import '../../data/home_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._repository) : super(const HomeState.initial()) {
    on<HomeStarted>(_onStarted);
  }

  final HomeRepository _repository;

  Future<void> _onStarted(
    HomeStarted event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeState.loading());
    try {
      await _repositoryCall();
      emit(const HomeState.success());
    } catch (e, st) {
      AppLogger.error('HomeBloc error', e, st);
      emit(HomeState.failure(Failure(e.toString())));
    }
  }

  Future<void> _repositoryCall() async {
    // TODO: call appropriate repo method
  }
}
