import 'package:elementary/elementary.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:home_assistance/di/station_providers.dart';
import 'package:home_assistance/features/station/domain/entities/history_range.dart';
import 'package:home_assistance/features/station/domain/entities/station_history.dart';
import 'package:home_assistance/features/station/domain/repositories/station_repository.dart';

/// History source for the charts screen.
class ChartsModel extends ElementaryModel {
  ChartsModel(ProviderContainer container)
    : _repository = container.read(stationRepositoryProvider);

  final StationRepository _repository;

  Future<StationHistory> loadHistory(HistoryRange range) =>
      _repository.fetchHistory(range);
}
