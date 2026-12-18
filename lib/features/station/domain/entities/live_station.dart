import 'package:home_assistance/core/error/failures.dart';

import 'station_state.dart';

/// Latest known station readings and the result of the last poll.
class LiveStation {
  const LiveStation({this.state, this.updatedAt, this.error});

  /// Last successfully received readings.
  final StationState? state;

  /// When [state] was received.
  final DateTime? updatedAt;

  /// Failure of the last poll; `null` when it succeeded.
  final Failure? error;

  bool get isOnline => state != null && error == null;

  /// Keeps the previous readings and records [failure].
  LiveStation failed(Failure failure) =>
      LiveStation(state: state, updatedAt: updatedAt, error: failure);
}
