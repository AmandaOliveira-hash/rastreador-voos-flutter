// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flight_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$FlightStore on _FlightStoreBase, Store {
  late final _$flightResultAtom =
      Atom(name: '_FlightStoreBase.flightResult', context: context);

  @override
  FlightModel? get flightResult {
    _$flightResultAtom.reportRead();
    return super.flightResult;
  }

  @override
  set flightResult(FlightModel? value) {
    _$flightResultAtom.reportWrite(value, super.flightResult, () {
      super.flightResult = value;
    });
  }

  late final _$isLoadingAtom =
      Atom(name: '_FlightStoreBase.isLoading', context: context);

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom =
      Atom(name: '_FlightStoreBase.errorMessage', context: context);

  @override
  String get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$searchFlightAsyncAction =
      AsyncAction('_FlightStoreBase.searchFlight', context: context);

  @override
  Future<void> searchFlight(String flightNumber) {
    return _$searchFlightAsyncAction
        .run(() => super.searchFlight(flightNumber));
  }

  @override
  String toString() {
    return '''
flightResult: ${flightResult},
isLoading: ${isLoading},
errorMessage: ${errorMessage}
    ''';
  }
}
