part of 'posts_bloc.dart';

abstract class PostsEvent extends Equatable {
  const PostsEvent();

  @override
  List<Object> get props => [];
}

class LoadPosts extends PostsEvent {
  final bool syncWithApi;

  const LoadPosts({this.syncWithApi = false});

  @override
  List<Object> get props => [syncWithApi];
}

class SyncPosts extends PostsEvent {}

class LoadPost extends PostsEvent {
  final String id;

  const LoadPost(this.id);

  @override
  List<Object> get props => [id];
}

class CreatePost extends PostsEvent {
  final String id;
  final String name;
  final DateTime whenPay;
  final DateTime whenNotify;
  final String userId;
  final String? imageUrl;
  final String? notes;

  const CreatePost({
    required this.id,
    required this.name,
    required this.whenPay,
    required this.whenNotify,
    required this.userId,
    this.imageUrl,
    this.notes,
  });

  @override
  List<Object> get props => [id, name, whenPay, whenNotify, userId];
}

class EditPost extends PostsEvent {
  final String id;
  final String name;
  final DateTime whenPay;
  final DateTime whenNotify;
  final String userId;
  final String? imageUrl;
  final String? notes;

  const EditPost({
    required this.id,
    required this.name,
    required this.whenPay,
    required this.whenNotify,
    required this.userId,
    this.imageUrl,
    this.notes,
  });

  @override
  List<Object> get props => [id, name, whenPay, whenNotify, userId];
}

class DeletePost extends PostsEvent {
  final String id;

  const DeletePost(this.id);

  @override
  List<Object> get props => [id];
}

