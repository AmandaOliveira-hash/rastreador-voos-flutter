import 'package:mobx/mobx.dart';
import '../models/flight_model.dart';
import '../services/mock_flight_api.dart';

part 'flight_store.g.dart';

class FlightStore = _FlightStoreBase with _$FlightStore;

abstract class _FlightStoreBase with Store {
  final MockFlightApi _api = MockFlightApi();

  @observable
  FlightModel? flightResult;

  @observable
  bool isLoading = false;

  @observable
  String errorMessage = '';

  @action
  Future<void> searchFlight(String flightNumber) async {
    if (flightNumber.trim().isEmpty) {
      errorMessage = 'Por favor, digite um número de voo.';
      return;
    }
    
    isLoading = true;
    errorMessage = '';
    flightResult = null;

    try {
      final result = await _api.searchFlight(flightNumber);
      if (result != null) {
        flightResult = result;
      } else {
        errorMessage = 'Voo não encontrado. Tente GOL1234, LATAM777 ou AZUL987.';
      }
    } catch (e) {
      errorMessage = 'Erro ao buscar o voo.';
    } finally {
      isLoading = false;
    }
  }
}
