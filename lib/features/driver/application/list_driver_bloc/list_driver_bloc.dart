import 'package:bloc/bloc.dart';
import 'package:clean_architecture/features/driver/application/list_driver_bloc/list_driver_state.dart';
import 'package:clean_architecture/features/driver/domain/usecase/get_list_driver_usecase.dart';
import 'package:clean_architecture/service/network/api_result.dart';
import 'package:equatable/equatable.dart';

part 'list_driver_event.dart';

class ListDriverBloc extends Bloc<ListDriverEvent, ListDriverState> {
  final GetListDriverUsecase listDriverUsecase;
  ListDriverBloc(this.listDriverUsecase) : super(ListDriverInitial()) {
    on<LoadDriverList>((event, emit) async {
      emit(ListDriverLoading());
      try {
        final result = await listDriverUsecase();
        result.when(
          success: (data) {
            emit(ListDriverState.loaded(data: data));
          },
          failure: (err) => emit(ListDriverState.error(err.toString())),
        );
      } catch (e) {
        emit(ListDriverState.error(e.toString()));
      }
    });
  }
}
