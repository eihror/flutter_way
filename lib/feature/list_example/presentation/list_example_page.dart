import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_way/core/mixin/text_localization_mixin.dart';
import 'package:flutter_way/feature/list_example/presentation/list_example_cubit.dart';
import 'package:flutter_way/feature/list_example/presentation/list_example_state.dart';
import 'package:get_it/get_it.dart';

class ListExamplePage extends StatelessWidget {
  const ListExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<ListExampleCubit>(),
      child: const ListExampleView(),
    );
  }
}

class ListExampleView extends StatefulWidget {
  const ListExampleView({super.key});

  @override
  State<ListExampleView> createState() => _ListExampleViewState();
}

class _ListExampleViewState extends State<ListExampleView>
    with AutomaticKeepAliveClientMixin<ListExampleView>, TextLocalizationMixin {
  late final ScrollController _scrollController;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(() async {
      final isNearBottomThreshold =
          _scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 300;

      if (isNearBottomThreshold) {
        await context.read<ListExampleCubit>().onListBottomReached();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocConsumer<ListExampleCubit, ListExampleState>(
      listener: (context, state) {},
      listenWhen: (previous, current) => current != previous,
      builder: (context, state) {
        final cubit = context.read<ListExampleCubit>();

        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                if (state.postList.isEmpty && !state.isLoading)
                  Center(
                    child: Text(textLocalization.postListEmpty),
                  )
                else
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: cubit.onSwipeDownScreen,
                      child: ListView.separated(
                        controller: _scrollController,
                        itemBuilder: (context, index) {
                          return index >= state.postList.length
                              ? const Padding(
                                  padding: .all(8),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              : Card(
                                  child: Padding(
                                    padding: const .all(16),
                                    child: Text(
                                      state.postList[index].id,
                                    ),
                                  ),
                                );
                        },
                        separatorBuilder: (_, _) => const SizedBox(height: 16),
                        itemCount: state.isLoading
                            ? state.postList.length + 1
                            : state.postList.length,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
