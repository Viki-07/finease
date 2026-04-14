import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/itr_request_repository.dart';
import 'itr_request_state.dart';

class ItrRequestCubit extends Cubit<ItrRequestState> {
  final ItrRequestRepository repository;
  ItrRequestCubit(this.repository) : super(ItrRequestState.initial());

  Future<void> load() async {
    emit(state.copyWith(loading: true));
    final data = await repository.getChecklist(state.userType);
    emit(state.copyWith(loading: false, sections: data));
  }

  Future<void> setUserType(String type) async {
    emit(state.copyWith(userType: type, loading: true));
    final data = await repository.getChecklist(type);
    emit(state.copyWith(loading: false, sections: data));
  }
}
