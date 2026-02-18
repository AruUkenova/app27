import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data_loader_event.dart';
import 'data_loader_state.dart';

class DataLoaderBloc extends Bloc<DataLoaderEvent, DataLoaderState> {
  DataLoaderBloc() : super(const DataInitial()) {
    on<LoadPressed>((event, emit) async => _load(emit));
    on<RetryPressed>((event, emit) async => _load(emit));
  }

  Future<void> _load(Emitter<DataLoaderState> emit) async {
    emit(const DataLoading());
    await Future.delayed(const Duration(seconds: 1));

    // 30% шанс — қате
    final fail = Random().nextInt(10) < 3;
    if (fail) {
      emit(const DataError('Жүктеу қатесі. Қайта көріңіз.'));
      return;
    }

    // 20% шанс — бос тізім
    final empty = Random().nextInt(10) < 2;
    if (empty) {
      emit(const DataSuccess([]));
      return;
    }

    // Қалыпты деректер (ұзын мәтін edge-case үшін)
    final items = List.generate(
      12,
      (i) => 'Item ${i + 1} — ұзын мәтін, экранда тасып кетпесін деп тексеру үшін.',
    );

    emit(DataSuccess(items));
  }
}
