part of 'highlights_bloc.dart';

abstract class HighlightsEvent extends Equatable {
  const HighlightsEvent();

  @override
  List<Object> get props => [];
}

class FetchHighlights extends HighlightsEvent {}
