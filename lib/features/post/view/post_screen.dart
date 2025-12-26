import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:my_flutter_app/bloc/auth/auth_bloc.dart';
import 'package:my_flutter_app/bloc/posts/posts_bloc.dart';
import 'package:my_flutter_app/constants/data_constants.dart';
import 'package:my_flutter_app/extensions/extensions.dart';
import 'package:my_flutter_app/i18n/strings.g.dart';
import 'package:my_flutter_app/locator/di.dart';
import 'package:my_flutter_app/routes/router.dart';

class PostScreen extends StatefulWidget {
  final String postId;

  const PostScreen({super.key, required this.postId});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final _postsBloc = getIt<PostsBloc>();
  bool _isEditingMode = false;
  bool readOnly = true;

  String? imageUrl;
  int? notifyBeforeDays;
  DateTime? whenPay;

  final nameController = TextEditingController();
  final notesController = TextEditingController();
  final _notificationController = TextEditingController();
  final _dateController = TextEditingController();

  @override
  void initState() {
    _postsBloc.add(LoadPost(widget.postId));
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    notesController.dispose();
    _notificationController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = TranslationProvider.of(context).translations;

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: BlocBuilder<PostsBloc, PostsState>(
        bloc: _postsBloc,
        builder: (context, state) {
          if (state is PostLoaded) {
            if (_isEditingMode) {
              readOnly = false;
            } else {
              readOnly = true;
            }
            final post = state.post;

            // Initialize fields only once when post is loaded
            if (nameController.text != post.name || _dateController.text.isEmpty) {
              nameController.text = post.name;
              notesController.text = post.notes ?? '';
              imageUrl = post.imageUrl;
              whenPay = post.whenPay;
              // Format date
              _dateController.text = DateFormat.yMMMd('en').format(post.whenPay);
              
              // Calculate and set notification text
              final daysDiff = post.whenPay.difference(post.whenNotify).inDays.abs();
              final matchingChoice = DataConstants.reminderChoices.firstWhere(
                (choice) => choice['days'] == daysDiff,
                orElse: () => {'text': '$daysDiff days before', 'days': daysDiff},
              );
              _notificationController.text = matchingChoice['text'] as String;
              notifyBeforeDays = daysDiff;
            }

            return PopScope(
              onPopInvokedWithResult: (didPop, result) {
                if (didPop) {
                  // Reload posts list when leaving this screen
                  _postsBloc.add(const LoadPosts(syncWithApi: false));
                }
              },
              child: Scaffold(
                appBar: AppBar(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      (post.imageUrl != null &&
                              post.imageUrl!.contains('.svg'))
                          ? SvgPicture.asset(
                              post.imageUrl!,
                              width: 40,
                            )
                          : (post.imageUrl != null)
                              ? Image.file(
                                  File(post.imageUrl!),
                                  width: 40,
                                  height: 40,
                                )
                              : const SizedBox(),
                      const SizedBox(width: 10),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, animation) =>
                            SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(1.0, 0.0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                        child: Text(
                          key: ValueKey<bool>(_isEditingMode),
                          _isEditingMode ? t.editing_mode : post.name,
                        ),
                      )
                    ],
                  ),
                  leading: IconButton(
                    onPressed: () {
                      if (_isEditingMode &&
                          (nameController.text != post.name ||
                              notesController.text != post.notes ||
                              whenPay != post.whenPay ||
                              notifyBeforeDays != post.whenPay.difference(post.whenNotify).inDays.abs())) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(t.changes_alert),
                            content: Text(t.save_changes_question),
                            actions: [
                              TextButton(
                                  onPressed: () {
                                    router.pop();
                                  },
                                  child: Text(t.cancel)),
                              TextButton(
                                  onPressed: () {
                                    _savePost(post);
                                    router.pop();
                                    router.pop();
                                    // Reload posts list when navigating back
                                    _postsBloc.add(const LoadPosts(syncWithApi: false));
                                  },
                                  child: Text(t.save)),
                            ],
                          ),
                        );
                      } else {
                        router.pop();
                        // Reload posts list when navigating back
                        _postsBloc.add(const LoadPosts(syncWithApi: false));
                      }
                    },
                    icon: const Icon(Icons.arrow_back),
                  ),
                ),
                body: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              const SizedBox(height: 10),
                              TextField(
                                controller: nameController,
                                decoration: InputDecoration(
                                  labelText: t.name,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                readOnly: readOnly,
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                controller: _dateController,
                                decoration: InputDecoration(
                                  labelText: t.pay_date,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                readOnly: true,
                                onTap: readOnly
                                    ? null
                                    : () async {
                                        final t = TranslationProvider.of(context)
                                            .translations;
                                        DateTime? dateTime =
                                            await showDatePicker(
                                          context: context,
                                          firstDate: DateTime.now(),
                                          lastDate: DateTime(2099),
                                          locale: Locale(t.lang, t.cc),
                                        );
                                        whenPay = dateTime;
                                        if (dateTime != null) {
                                          // Format date using extension
                                          final formatted =
                                              DateFormat.yMMMd('en').format(dateTime);
                                          setState(() {
                                            _dateController.text = formatted;
                                          });
                                        }
                                      },
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                controller: _notificationController,
                                decoration: InputDecoration(
                                  labelText: t.reminder,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                readOnly: true,
                                onTap: readOnly
                                    ? null
                                    : () {
                                        showNotificationChoices(context, t);
                                      },
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                controller: notesController,
                                decoration: InputDecoration(
                                  labelText: t.notes,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  alignLabelWithHint: true,
                                ),
                                maxLines: 6,
                                readOnly: readOnly,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            _isEditingMode = !_isEditingMode;
                            if (!_isEditingMode) {
                              _savePost(post);
                            }
                            setState(() {});
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(_isEditingMode ? t.save : t.edit),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            _deletePost(context, t);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Theme.of(context).colorScheme.error,
                            foregroundColor:
                                Theme.of(context).colorScheme.onError,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(t.delete),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }

  void _savePost(post) {
    whenPay ??= post.whenPay;
    notifyBeforeDays ??= post.whenPay.difference(post.whenNotify).inDays.abs();

    // Get current user ID from AuthBloc
    final authState = getIt<AuthBloc>().state;
    if (authState is! Authenticated) {
      return;
    }

    DateTime whenNotify = whenPay!.subtract(
      Duration(days: notifyBeforeDays!),
    );

    _postsBloc.add(
      EditPost(
        id: post.id,
        name: nameController.text,
        whenPay: whenPay!,
        whenNotify: whenNotify,
        userId: authState.userId,
        imageUrl: imageUrl,
        notes: notesController.text.isEmpty ? null : notesController.text,
      ),
    );
  }

  void _deletePost(BuildContext context, Translations t) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.delete_post),
        content: Text(t.delete_post_confirmation),
        actions: [
          TextButton(
            onPressed: () => router.pop(),
            child: Text(t.cancel),
          ),
          TextButton(
            onPressed: () {
              _postsBloc.add(DeletePost(widget.postId));
              router.pop();
              router.pop();
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(t.delete),
          ),
        ],
      ),
    );
  }

  Future<dynamic> showNotificationChoices(
      BuildContext context, Translations t) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          color: Theme.of(context).brightness == Brightness.light
              ? Colors.white
              : Colors.black,
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              20.ph,
              Text(
                t.reminder,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: DataConstants.reminderChoices.length,
                shrinkWrap: true,
                itemBuilder: (context, i) {
                  final choice = DataConstants.reminderChoices[i];
                  return ListTile(
                    onTap: () {
                      notifyBeforeDays = choice['days'];
                      _notificationController.text = choice['text'];
                      router.pop();
                      setState(() {});
                    },
                    title: Text(choice['text']),
                  );
                },
              )
            ],
          ),
        );
      },
    );
  }
}
