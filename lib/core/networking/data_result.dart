sealed class DataResult<T> {
  const DataResult();
  factory DataResult.success(T data) = Success<T>;
  factory DataResult.error(String message) = Failure<T>;
}
class Success<T> extends DataResult<T> { final T posts; Success(this.posts); }
class Failure<T> extends DataResult<T> { final String message; Failure(this.message); }