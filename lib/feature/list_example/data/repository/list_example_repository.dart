import 'package:flutter_way/core/model/paged_list.dart';
import 'package:flutter_way/feature/list_example/data/data_source/list_example_data_source.dart';
import 'package:flutter_way/feature/list_example/domain/post.dart';
import 'package:result_dart/result_dart.dart';

class ListExampleRepository {
  ListExampleRepository({
    required ListExampleDataSource listExampleDatasource,
  }) : _listExampleDataSource = listExampleDatasource;

  final ListExampleDataSource _listExampleDataSource;

  AsyncResult<PagedList<Post>> fetchPostList({
    required int page,
    int perPage = 20,
  }) => _listExampleDataSource.fetchPostList(
    page: page,
    perPage: 20,
  );
}
