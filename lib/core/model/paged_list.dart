import 'package:freezed_annotation/freezed_annotation.dart';

part 'paged_list.freezed.dart';

part 'paged_list.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class PagedList<T> with _$PagedList<T> {
  const factory PagedList({
    required int currentPage,
    required int totalPages,
    required int totalItems,
    required List<T> items,
  }) = _PagedList;

  factory PagedList.fromJson(
    Map<String, Object?> json,
    T Function(Object? json) fromJsonT,
  ) => _$PagedListFromJson(json, fromJsonT);
}
