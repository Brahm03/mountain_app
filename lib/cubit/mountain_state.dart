import 'package:test_api_cubit/models/mountain_model.dart';

abstract class MountainState {} // * super state

class MounTainLoadingState extends MountainState {}

class MountainErrorState extends MountainState {
  final String errorText;
  MountainErrorState({
    required this.errorText,
  });
}

class MountainLoadedState extends MountainState {
  final List<MountainModel> data;
  final int index;
  MountainLoadedState({
    required this.data,
    this.index = -1
  });
}
