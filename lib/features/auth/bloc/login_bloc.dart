import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:findoc_app/core/utils/validators.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<LoginEmailChanged>(_onEmailChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onSubmitted);
  }

  void _onEmailChanged(LoginEmailChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(email: event.email, status: FormStatus.initial));
  }
  
  void _onPasswordChanged(LoginPasswordChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(password: event.password, status: FormStatus.initial));
  }

  // lib/features/auth/bloc/login_bloc.dart

  // lib/features/auth/bloc/login_bloc.dart

void _onSubmitted(LoginSubmitted event, Emitter<LoginState> emit) {
  emit(state.copyWith(status: FormStatus.loading));

  final bool isEmailValid = Validators.isValidEmail(state.email);
  final bool isPasswordValid = Validators.isValidPassword(state.password);

  if (isEmailValid && isPasswordValid) {
    // --- CHANGE IS HERE ---
    // We are now emitting the success state immediately without a timer.
    emit(state.copyWith(status: FormStatus.success));
    // --- END OF CHANGE ---
  } else {
    emit(state.copyWith(
      status: FormStatus.invalid,
      errorMessage: 'Invalid email or password format.',
    ));
  }
}
}