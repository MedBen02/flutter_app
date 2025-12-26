import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:my_flutter_app/bloc/auth/auth_bloc.dart';
import 'package:my_flutter_app/bloc/posts/posts_bloc.dart';
import 'package:my_flutter_app/extensions/extensions.dart';
import 'package:my_flutter_app/i18n/strings.g.dart';
import 'package:my_flutter_app/locator/di.dart';
import 'package:my_flutter_app/routes/router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _postsBloc = getIt<PostsBloc>();
  final _authBloc = getIt<AuthBloc>();

  @override
  void initState() {
    super.initState();
    // Set userId and load posts when authenticated
    final authState = _authBloc.state;
    if (authState is Authenticated) {
      _postsBloc.setUserId(authState.userId);
      _postsBloc.add(const LoadPosts(syncWithApi: false));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = TranslationProvider.of(context).translations;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.home),
      ),
      body: BlocBuilder<PostsBloc, PostsState>(
        bloc: _postsBloc,
        builder: (context, state) {
          if (state is PostsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PostsError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('${t.error}: ${state.message}'),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => _postsBloc.add(const LoadPosts(syncWithApi: false)),
                    child: Text(t.retry),
                  ),
                ],
              ),
            );
          }

          if (state is PostsLoaded) {
            if (state.isEmpty) {
              return Center(
                child: Text(
                  t.no_posts,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              );
            }

            // Sort by notification date
            final sortedPosts = List.from(state.posts);
            sortedPosts.sort(
              (a, b) => a.whenNotify.compareTo(b.whenNotify),
            );

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ListView.separated(
                itemCount: sortedPosts.length,
                separatorBuilder: (context, index) => 30.ph,
                itemBuilder: (_, i) {
                  final post = sortedPosts[i];
                  final remainingDays =
                      post.whenPay.difference(DateTime.now()).inDays;
                  String remainingText = '';
                  if (remainingDays >= 0) {
                    switch (remainingDays) {
                      case 0:
                        remainingText = 'Today';
                      case 1:
                        remainingText = 'Tomorrow';
                      case 2:
                        remainingText = 'In 2 days';
                      default:
                        remainingText = 'In $remainingDays days';
                    }
                  } else {
                    remainingText = 'Expired';
                  }
                  return InkWell(
                    onTap: () {
                      router.push('/post/${post.id}');
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: SizedBox(
                        height: 110,
                        child: Stack(
                          alignment: Alignment.centerLeft,
                          clipBehavior: Clip.antiAlias,
                          children: [
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors.grey[800]
                                      : Colors.grey[200],
                                ),
                              ),
                            ),
                            Positioned(
                              right: -25,
                              child: (post.imageUrl != null &&
                                      post.imageUrl!.contains('.svg'))
                                  ? SvgPicture.asset(
                                      post.imageUrl!,
                                      width: 150,
                                    )
                                  : (post.imageUrl != null)
                                      ? Image.file(
                                          File(post.imageUrl!),
                                          width: 150,
                                        )
                                      : const SizedBox(),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    post.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall!
                                        .copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    'Pay on ${DateFormat.yMMMd('en').format(post.whenPay)}',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                  if (post.notes != null && post.notes!.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        post.notes!,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall!
                                            .copyWith(
                                              color: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .color!
                                                  .withValues(alpha: 0.7),
                                            ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  Expanded(child: 1.ph),
                                  Text(
                                    remainingText,
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          router.push('/add-post');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
