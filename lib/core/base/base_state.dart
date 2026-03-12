sealed class BaseState<T> {}

class InitialState<T> extends BaseState<T> {}

class LoadingState<T> extends BaseState<T> {}

class SuccessState<T> extends BaseState<T> {
  final T posts;
  SuccessState(this.posts);
}

class FailureState<T> extends BaseState<T> {
  final String message;
  FailureState(this.message);
}

class FilterState<T> extends BaseState<T>
{
  final T filteredPosts;
  FilterState(this.filteredPosts);
}