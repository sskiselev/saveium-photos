import 'package:immich_mobile/domain/models/timeline.model.dart';

/// Date metadata is independent of row boundaries. A row can span several days.
class ContinuousDateIndex {
  final List<({DateTime date, int firstAssetIndex, int count})> entries;
  final int assetCount;

  factory ContinuousDateIndex(Iterable<TimeBucket> buckets) {
    var count = 0;
    final entries = <({DateTime date, int firstAssetIndex, int count})>[];
    for (final bucket in buckets) {
      if (bucket.assetCount <= 0) {
        continue;
      }
      entries.add((date: bucket.date, firstAssetIndex: count, count: bucket.assetCount));
      count += bucket.assetCount;
    }
    return ContinuousDateIndex._(List.unmodifiable(entries), count);
  }

  const ContinuousDateIndex._(this.entries, this.assetCount);

  DateTime? dateAt(int assetIndex) {
    if (assetIndex < 0 || assetIndex >= assetCount) {
      return null;
    }
    var low = 0;
    var high = entries.length;
    while (low < high) {
      final middle = (low + high) ~/ 2;
      if (entries[middle].firstAssetIndex <= assetIndex) {
        low = middle + 1;
      } else {
        high = middle;
      }
    }
    return entries[low - 1].date;
  }

  int? firstAssetForDate(DateTime date) {
    int? monthFallback;
    for (final entry in entries) {
      if (entry.date.year != date.year || entry.date.month != date.month) {
        continue;
      }
      monthFallback ??= entry.firstAssetIndex;
      if (entry.date.day == date.day) {
        return entry.firstAssetIndex;
      }
    }
    return monthFallback;
  }
}
