import 'package:bloc/bloc.dart';
import 'package:test_api_cubit/cubit/mountain_state.dart';
import 'package:test_api_cubit/service/api_service.dart';

class MountainCubit extends Cubit<MountainState> {
  MountainCubit() : super(MounTainLoadingState()) {
    callApiService();
  }
  Future<void> callApiService() async {
    try {
      final result = await ApiService.getMountains();
      emit(MountainLoadedState(data: result));
    } catch (e) {
      emit(MountainErrorState(errorText: e.toString()));
    }
  }

  void pickMountain(int index) async {
    emit(MountainLoadedState(
        data: (state as MountainLoadedState).data, index: index));
  }
}
