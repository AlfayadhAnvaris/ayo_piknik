import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meta/meta.dart';

import 'package:ayo_piknik/data/datasources/auth_remote_datasource.dart';
import 'package:ayo_piknik/data/models/request/login_request_model.dart';
import 'package:ayo_piknik/data/models/response/login_response_model.dart';

part 'login_bloc.freezed.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRemoteDatasource authRemoteDatasource;
  LoginBloc(this.authRemoteDatasource) : super(_Initial()) {
    on<_Login>((event, emit) async {
      emit(_Loading());

      final result = await authRemoteDatasource.login(event.request);
      result.fold((l) => emit(_Error(l)), (r) => emit(_Success(r)));
    });
  }
}
