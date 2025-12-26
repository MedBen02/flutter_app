import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:my_flutter_app/bloc/auth/auth_bloc.dart';
import 'package:my_flutter_app/bloc/posts/posts_bloc.dart';
import 'package:my_flutter_app/constants/data_constants.dart';
import 'package:my_flutter_app/extensions/extensions.dart';
import 'package:my_flutter_app/i18n/strings.g.dart';
import 'package:my_flutter_app/locator/di.dart';
import 'package:my_flutter_app/routes/router.dart';
import 'package:uuid/uuid.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  final notificationChoices = DataConstants.reminderChoices;
  final icons = DataConstants.subIcons;
  final iconLabels = DataConstants.subIconLabels;

  String? imageUrl;
  int? notifyBeforeDays;
  DateTime? whenPay;

  final _postsBloc = getIt<PostsBloc>();
  final _nameController = TextEditingController();
  final _notificationController = TextEditingController();
  final _notesController = TextEditingController();
  final _dateController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _notificationController.dispose();
    _notesController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = TranslationProvider.of(context).translations;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: PopScope(
        onPopInvokedWithResult: (didPop, result) =>
            _postsBloc.add(const LoadPosts(syncWithApi: false)),
        child: Scaffold(
          appBar: AppBar(
            title: Text(t.new_post),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                showIconChoices(context, t);
                              },
                              borderRadius: BorderRadius.circular(15),
                              child: Container(
                                height: 130,
                                width: 130,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors.grey[800]
                                      : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: (imageUrl != null &&
                                        imageUrl!.contains('.svg'))
                                    ? SvgPicture.asset(imageUrl!)
                                    : (imageUrl != null)
                                        ? Image.file(
                                            File(imageUrl!),
                                            fit: BoxFit.fill,
                                          )
                                        : const Icon(Icons.add_circle_outline,
                                            size: 40),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    t.icon_title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall,
                                  ),
                                  Text(
                                    t.icon_description,
                                    style:
                                        Theme.of(context).textTheme.labelSmall,
                                    maxLines: 4,
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: t.name,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            counterText: '',
                          ),
                          maxLength: 16,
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
                          onTap: () async {
                            final t = TranslationProvider.of(context)
                                .translations;
                            DateTime? dateTime = await showDatePicker(
                              context: context,
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2099),
                              locale: Locale(t.lang, t.cc),
                            );
                            whenPay = dateTime;
                            if (dateTime != null) {
                              // Format date using extension
                              final formatted = DateFormat.yMMMd('en').format(dateTime);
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
                          onTap: () => showNotificationChoices(context, t),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _notesController,
                          decoration: InputDecoration(
                            labelText: t.notes,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignLabelWithHint: true,
                          ),
                          maxLength: 185,
                          maxLines: 5,
                        ),
                        20.ph,
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_nameController.text.isEmpty) return;
                      if (_dateController.text.isEmpty) return;
                      if (_notificationController.text.isEmpty) return;
                      if (notifyBeforeDays == null) return;

                      // Get current user ID from AuthBloc
                      final authState = getIt<AuthBloc>().state;
                      if (authState is! Authenticated) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please login first')),
                        );
                        return;
                      }

                      DateTime whenNotify = whenPay!.subtract(
                        Duration(days: notifyBeforeDays!),
                      );

                      _postsBloc.add(
                        CreatePost(
                          id: const Uuid().v4(),
                          name: _nameController.text,
                          whenNotify: whenNotify,
                          whenPay: whenPay!,
                          userId: authState.userId,
                          imageUrl: imageUrl,
                          notes: _notesController.text.isEmpty
                              ? null
                              : _notesController.text,
                        ),
                      );

                      router.pop();
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(t.save),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<dynamic> showIconChoices(BuildContext context, Translations t) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          color: Theme.of(context).brightness == Brightness.light
              ? Colors.white
              : Colors.black,
          width: double.infinity,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                20.ph,
                Text(
                  t.icons,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                  ),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: icons.length,
                  itemBuilder: (context, i) {
                    if (i == 0) {
                      return InkWell(
                        onTap: () {
                          _pickGalleryImage();
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 10),
                            Icon(
                              Icons.add_circle_outline,
                              size: 40,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              t.upload,
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      );
                    }
                    return InkWell(
                      onTap: () {
                        imageUrl = 'assets/images/services/${icons[i]}';
                        router.pop();
                        setState(() {});
                      },
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 10),
                          SvgPicture.asset(
                            'assets/images/services/${icons[i]}',
                            width: 40,
                            height: 60,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            iconLabels[i],
                            style: Theme.of(context).textTheme.labelLarge,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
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
                itemCount: notificationChoices.length,
                shrinkWrap: true,
                itemBuilder: (context, i) {
                  final choice = notificationChoices[i];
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

  Future _pickGalleryImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null) return null;
    imageUrl = image.path;

    router.pop();
    setState(() {});
  }
}
