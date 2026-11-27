/// Lifecycle of an asynchronous screen load.
enum ViewStatus {
  initial,
  loading,
  success,
  failure;

  bool get isLoading => this == ViewStatus.loading;
  bool get isSuccess => this == ViewStatus.success;
  bool get isFailure => this == ViewStatus.failure;
}
