import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mexpense/core/theme/theme_bloc/theme_event.dart';
import 'package:mexpense/core/theme/theme_bloc/theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(ThemeState(false)) {
    on<ToggleThemeEvent>((event, emit) {
      emit(ThemeState(!state.isDark));
    });
  }
}
