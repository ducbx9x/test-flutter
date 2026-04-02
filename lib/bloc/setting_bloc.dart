import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:test/local/shared_preferences_local.dart';

part 'setting_event.dart';
part 'setting_state.dart';
part 'setting_bloc.freezed.dart';

@singleton
class SettingBloc extends Bloc<SettingEvent, SettingState> {
  SettingBloc() : super(SettingState()) {
    on<SettingEvent>((event, emit) async {
      event.when(
        initSetting: () => initSetting(event, emit),
        setDarkMode: () => onSetDarkMode(event, emit),
        setIsEnglish: () => onSetEnglish(event, emit),
      );
    });
  }

  Future<void> onSetDarkMode(
    SettingEvent event,
    Emitter<SettingState> emit,
  ) async {
    emit(state.copyWith(isDarkMode: !state.isDarkMode));
    SharedPrefs().setTheme(state.isDarkMode);
    print(state.isDarkMode.toString());
  }

  Future<void> initSetting(
    SettingEvent event,
    Emitter<SettingState> emit,
  ) async {
    final isDark = SharedPrefs().getTheme();
    print(isDark.toString());
    emit(state.copyWith(isDarkMode: isDark ?? false));
  }

  Future<void> onSetEnglish(
    SettingEvent event,
    Emitter<SettingState> emit,
  ) async {
    if (state.isEnglish == 'en') {
      emit(state.copyWith(isEnglish: 'vi'));
    } else {
      emit(state.copyWith(isEnglish: 'en'));
    }

    print(state.isEnglish.toString());
  }
}
