sealed class DataLoaderEvent {
  const DataLoaderEvent();
}

class LoadPressed extends DataLoaderEvent {
  const LoadPressed();
}

class RetryPressed extends DataLoaderEvent {
  const RetryPressed();
}
