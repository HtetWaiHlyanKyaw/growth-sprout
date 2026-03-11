// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// // connection_cubit.dart
// // import 'package:bloc/bloc.dart';
// // import 'package:connectivity_plus/connectivity_plus.dart';
//
// enum NetworkStatus { connected, disconnected }
//
// class NetworkCubit extends Cubit<NetworkStatus> {
//   final Connectivity _connectivity = Connectivity();
//
//   NetworkCubit() : super(NetworkStatus.connected) {
//     _connectivity.onConnectivityChanged.listen((result) {
//       if (result == ConnectivityResult.none) {
//         emit(NetworkStatus.disconnected);
//       } else {
//         emit(NetworkStatus.connected);
//       }
//     });
//   }
// }
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum ConnectivityStatus { connected, disconnected }

class NetworkStatus {
  final ConnectivityStatus status;
  NetworkStatus(this.status);
}

class NetworkCubit extends Cubit<NetworkStatus> {
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  NetworkCubit() : super(NetworkStatus(ConnectivityStatus.disconnected)) {
    trackConnectivityChange();
    checkConnection();
  }

  void checkConnection() async {
    final results = await _connectivity.checkConnectivity();
    _updateConnectivityStatus(results);
  }

  void _updateConnectivityStatus(List<ConnectivityResult> results) {
    if (results.isEmpty || results.contains(ConnectivityResult.none)) {
      emit(NetworkStatus(ConnectivityStatus.disconnected));
    } else {
      emit(NetworkStatus(ConnectivityStatus.connected));
    }
  }

  void trackConnectivityChange() {
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      _updateConnectivityStatus(results);
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
