import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ten_twenty/logic/bloc/navigation/navigation_event.dart';
import 'package:ten_twenty/logic/bloc/navigation/navigation_state.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc() : super(NavigationState(1)) {
    on<ChangeNavigationEvent>((event, emit) {
      emit(NavigationState(event.index));
    });
  }
}