import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'highlights_event.dart';
part 'highlights_state.dart';

class HighlightsBloc extends Bloc<HighlightsEvent, HighlightsState> {
  HighlightsBloc() : super(HighlightsLoading()) {}
}
