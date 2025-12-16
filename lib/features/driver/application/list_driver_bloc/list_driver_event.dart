
part of 'list_driver_bloc.dart';


sealed class ListDriverEvent extends Equatable {
  const ListDriverEvent();

  @override
  List<Object> get props => [];
}

class LoadDriverList extends ListDriverEvent {}