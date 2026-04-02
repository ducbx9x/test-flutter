part of 'setting_bloc.dart';

@freezed
sealed class SettingState with _$SettingState {
  const factory SettingState({@Default(false) bool isDarkMode,
  @Default('en') String isEnglish}) = _SettingState;
}
