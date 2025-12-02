import 'package:flutter_way/feature/list_example/presentation/list_example_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_way/feature/list_example/data/data_source/list_example_data_source.dart';
import 'package:flutter_way/feature/list_example/data/repository/list_example_repository.dart';

class ListExampleDI {
  static void registerDependencies() {
    GetIt.I.registerFactory(ListExampleDataSource.new);

    GetIt.I.registerFactory(
      () => ListExampleRepository(
        listExampleDatasource: GetIt.I(),
      ),
    );

    GetIt.I.registerFactory(
      () => ListExampleCubit(
        listExampleRepository: GetIt.I(),
      ),
    );
  }
}
