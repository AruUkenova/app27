sealed class DataLoaderState {
  const DataLoaderState();
}

class DataInitial extends DataLoaderState {
  const DataInitial();
}

class DataLoading extends DataLoaderState {
  const DataLoading();
}

class DataSuccess extends DataLoaderState {
  final List<String> items;
  const DataSuccess(this.items);
}

class DataError extends DataLoaderState {
  final String message;
  const DataError(this.message);
}
