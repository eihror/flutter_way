import 'package:flutter_way/feature/list_example/domain/post.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_example_state.freezed.dart';

@freezed
abstract class ListExampleState with _$ListExampleState {
  const factory ListExampleState({
    @Default(false) bool isLoading,
    @Default([]) List<Post> postList,
    @Default(1) int currentPage,
    @Default(1) int totalPages,
    @Default(0) int totalItems,
  }) = _ListExampleState;

  const ListExampleState._();
}