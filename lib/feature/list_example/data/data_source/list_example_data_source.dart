import 'package:flutter_way/core/model/paged_list.dart';
import 'package:flutter_way/feature/list_example/domain/post.dart';
import 'package:result_dart/result_dart.dart';

class ListExampleDataSource {
  final List<Post> _postList = List.generate(100, (index) {
    return Post(
      id: '${index + 1}',
    );
  });

  AsyncResult<PagedList<Post>> fetchPostList({
    required int page,
    int perPage = 20,
  }) async {
    try {
      await Future<void>.delayed(const Duration(seconds: 2));

      final currentPage = page;
      final totalItems = _postList.length;
      final totalPages = (totalItems / perPage).ceil();
      final startIndex = (page - 1) * perPage;
      final endIndex = startIndex + perPage;
      final items = _postList.sublist(
        startIndex,
        endIndex >= totalItems ? totalItems : endIndex,
      );

      final pagedList = PagedList(
        currentPage: currentPage,
        totalPages: totalPages,
        totalItems: totalItems,
        items: items,
      );

      return pagedList.toSuccess();
    } on Exception catch (e) {
      return e.toFailure();
    }
  }
}
