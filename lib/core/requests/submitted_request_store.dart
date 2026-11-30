import 'package:equatable/equatable.dart';

/// Shared in-memory request journal for demo adapters. No banking API or disk I/O.
class SubmittedRequest extends Equatable {
  SubmittedRequest({
    required this.trackingId,
    required this.serviceId,
    required this.referenceNumber,
    required this.createdAt,
    this.isCancelled = false,
    this.effectiveAt,
    List<String> itemIds = const [],
  }) : itemIds = List.unmodifiable(itemIds);
  final String trackingId;
  final String serviceId;
  final String referenceNumber;
  final DateTime createdAt;
  final bool isCancelled;
  final DateTime? effectiveAt;
  final List<String> itemIds;
  @override
  List<Object?> get props => [
    trackingId,
    serviceId,
    referenceNumber,
    createdAt,
    isCancelled,
    effectiveAt,
    itemIds,
  ];
}

class SubmittedRequestStore {
  final Map<String, SubmittedRequest> _requests = {};
  List<SubmittedRequest> get records => List.unmodifiable(_requests.values);

  void record(SubmittedRequest request) {
    _requests.putIfAbsent(request.trackingId, () => request);
  }

  void cancel(String trackingId) {
    final request = _requests[trackingId];
    if (request == null) return;
    _requests[trackingId] = SubmittedRequest(
      trackingId: request.trackingId,
      serviceId: request.serviceId,
      referenceNumber: request.referenceNumber,
      createdAt: request.createdAt,
      isCancelled: true,
      effectiveAt: request.effectiveAt,
      itemIds: request.itemIds,
    );
  }
}
