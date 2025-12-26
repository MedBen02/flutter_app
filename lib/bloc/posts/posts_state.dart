part of 'posts_bloc.dart';

abstract class PostsState extends Equatable {
  const PostsState();

  @override
  List<Object> get props => [];
}

class PostsInitial extends PostsState {}

class PostsLoading extends PostsState {}

class PostsLoaded extends PostsState {
  final List<PostModel> posts;

  const PostsLoaded(this.posts);

  @override
  List<Object> get props => [posts];
  
  bool get isEmpty => posts.isEmpty;
}

class PostCreated extends PostsState {
  final PostModel post;

  const PostCreated(this.post);

  @override
  List<Object> get props => [post];
}

class PostLoaded extends PostsState {
  final PostModel post;

  const PostLoaded(this.post);

  @override
  List<Object> get props => [post];
}

class PostsError extends PostsState {
  final String message;

  const PostsError(this.message);

  @override
  List<Object> get props => [message];
}

