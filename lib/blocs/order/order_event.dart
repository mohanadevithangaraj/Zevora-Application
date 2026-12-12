
part of 'order_bloc.dart';

abstract class OrderEvent {}



//ADD ORDER EVENT
class AddOrderEvent extends OrderEvent {
  final OrderModels order;

  AddOrderEvent({
    required this.order,
  });
}


class GetOrderEvent extends OrderEvent {}