import 'package:bloc/bloc.dart';
import 'package:flutter_way/feature/list_example/data/repository/list_example_repository.dart';
import 'package:flutter_way/feature/list_example/domain/post.dart';
import 'package:flutter_way/feature/list_example/presentation/list_example_state.dart';

class ListExampleCubit extends Cubit<ListExampleState> {
  ListExampleCubit({
    required ListExampleRepository listExampleRepository,
  }) : _listExampleRepository = listExampleRepository,
       super(const ListExampleState()) {
    _fetchPage();
  }

  final ListExampleRepository _listExampleRepository;

  Future<void> onSwipeDownScreen() async {
    _resetPagination();
    await _fetchPage();
  }

  Future<void> onListBottomReached() async {
    await _fetchPage();
  }

  void _resetPagination() {
    emit(state.copyWith(currentPage: 1, totalPages: 1));
  }

  Future<void> _fetchPage() async {
    if (state.isLoading) {
      return;
    }

    if (state.currentPage > state.totalPages) {
      return;
    }

    emit(state.copyWith(isLoading: true));

    await _listExampleRepository.fetchPostList(page: state.currentPage)
      ..onSuccess((data) {
        final List<Post> postList;
        if (state.currentPage == 1) {
          postList = data.items;
        } else {
          postList = state.postList + data.items;
        }

        emit(
          state.copyWith(
            isLoading: false,
            postList: postList,
            currentPage: state.currentPage + 1,
            totalPages: data.totalPages,
          ),
        );
      })
      ..onFailure((failure) {
        emit(
          state.copyWith(
            isLoading: false,
          ),
        );
      });
  }
}
