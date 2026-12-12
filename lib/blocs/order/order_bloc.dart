
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fresh_track/models/order_models.dart';
import 'package:fresh_track/services/order_services.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {

  final OrderDataBase orderDataBase = OrderDataBase();

  OrderBloc() : super(OrderInitial()) {

    on<AddOrderEvent>(_addOrder);

    on<GetOrderEvent>(getOrders);
  }

  // ADD ORDER
  Future<void> _addOrder(
      AddOrderEvent event,
      Emitter<OrderState> emit,
      ) async {

    emit(OrderLoading());

    try {
      final bool isAdded =
      await orderDataBase.OrderInsertData(event.order);

      if (isAdded) {
        emit(OrderSuccess());

        // Refresh orders after adding
        final orders =
        await orderDataBase.OrderGetdata();

        emit(OrderLoaded(orders: orders));

      } else {
        emit(OrderError(error: 'Failed to place order'));
      }

    } catch (error) {
      emit(OrderError(error: error.toString()));
    }
  }

  // GET ORDERS
  Future<void> getOrders(
      GetOrderEvent event,
      Emitter<OrderState> emit,
      ) async {

    emit(OrderLoading());

    try {
      final List<OrderModels> orders =
      await orderDataBase.OrderGetdata();

      emit(OrderLoaded(orders: orders));

    } catch (error) {
      emit(OrderError(error: error.toString()));
    }
  }
}
