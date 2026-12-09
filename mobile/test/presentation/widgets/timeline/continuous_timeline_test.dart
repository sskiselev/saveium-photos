import 'package:flutter_test/flutter_test.dart';
import 'package:immich_mobile/domain/models/timeline.model.dart';
import 'package:immich_mobile/presentation/widgets/timeline/continuous_date_index.dart';
import 'package:immich_mobile/presentation/widgets/timeline/fixed/segment.model.dart';
import 'package:immich_mobile/presentation/widgets/timeline/fixed/segment_builder.dart';

void main() {
  final buckets = [
    TimeBucket(date: DateTime(2026, 1, 1), assetCount: 3),
    TimeBucket(date: DateTime(2025, 12, 31), assetCount: 2),
    TimeBucket(date: DateTime(2025, 12, 30), assetCount: 5),
  ];

  test('continuous rows span days and years without gaps', () {
    final segments = FixedSegmentBuilder(
      buckets: buckets,
      tileHeight: 100,
      columnCount: 4,
      spacing: 2,
      groupBy: GroupAssetsBy.auto,
      continuous: true,
    ).generate();
    expect(segments, hasLength(1));
    final segment = segments.single as FixedSegment;
    expect(segment.bucket.assetCount, 10);
    expect(segment.gridIndex, 0);
    expect(segment.lastIndex, 2);
    expect(segment.header, HeaderType.none);
    expect(segment.indexToLayoutOffset(0), 0);
    expect(segment.indexToLayoutOffset(1), 102);
    expect(segment.indexToLayoutOffset(2), 204);
    expect(segment.indexToLayoutOffset(3), 304);
    expect(segment.dateAnchors.map((entry) => entry.offset), [0, 0, 102]);
    expect(segment.getMinChildIndexForScrollOffset(102), 1);
    expect(segment.getMaxChildIndexForScrollOffset(304), 2);
  });

  test('date metadata survives mixed rows and month fallback', () {
    final index = ContinuousDateIndex(buckets);
    expect(index.dateAt(2), DateTime(2026, 1, 1));
    expect(index.dateAt(3), DateTime(2025, 12, 31));
    expect(index.dateAt(5), DateTime(2025, 12, 30));
    expect(index.dateAt(9), DateTime(2025, 12, 30));
    expect(index.dateAt(10), isNull);
    expect(index.firstAssetForDate(DateTime(2025, 12, 30)), 5);
    expect(index.firstAssetForDate(DateTime(2025, 12, 1)), 3);
    expect(index.firstAssetForDate(DateTime(2025, 11, 1)), isNull);
  });

  test('empty library and grouped layouts remain supported', () {
    expect(
      const FixedSegmentBuilder(buckets: [], tileHeight: 100, columnCount: 4, continuous: true).generate(),
      isEmpty,
    );
    final segments = FixedSegmentBuilder(buckets: buckets, tileHeight: 100, columnCount: 4).generate();
    expect(segments, hasLength(3));
    expect(segments.first.header, HeaderType.monthAndDay);
    expect(segments.first.gridIndex, 1);
  });
}
