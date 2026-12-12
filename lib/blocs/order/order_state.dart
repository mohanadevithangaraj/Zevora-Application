
part of 'order_bloc.dart';

abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}



class OrderSuccess extends OrderState {

}



class OrderLoaded extends OrderState {
  final List<OrderModels> orders;
  OrderLoaded({
    required this.orders,
  });
}


//ORDER ERROR
class OrderError extends OrderState {
  final String error;

  OrderError({
    required this.error,
  });
}
