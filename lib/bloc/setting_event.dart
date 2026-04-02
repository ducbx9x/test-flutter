part of 'setting_bloc.dart';

@freezed
sealed class SettingEvent with _$SettingEvent {
    const factory SettingEvent.initSetting() = _InitSetting;
  const factory SettingEvent.setDarkMode() = _SetDarkMode;
    const factory SettingEvent.setIsEnglish() = _SetIsEnglish;
}
