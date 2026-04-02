part of 'counter_bloc.dart';

@freezed
sealed class CounterState with _$CounterState {
  const factory CounterState({@Default(0) int count, @Default([]) List<Note> notes}) =
   _CounterState;
}


class Note{
  final String title;
  final String description;

  const Note({
    required this.title,
    required this.description,
  })

}