part of 'highlights_bloc.dart';

abstract class HighlightsState extends Equatable {
  const HighlightsState();

  @override
  List<Object> get props => [];
}

class HighlightsLoading extends HighlightsState {}

class HighlightsLoaded extends HighlightsState {
  // final List<Highlights> reels;
  // HighlightsLoaded(this.reels);
}

class HighlightsEmpty extends HighlightsState {}

class HighlightsError extends HighlightsState {}
