import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invit/features/event/domain/model/event_model/event_model.dart';
import 'package:invit/features/event_details/domain/exceptions/not_enough_messages_exception.dart';
import 'package:invit/features/guest/data/datasource/guest_remote_data_source.dart';
import 'package:invit/features/guest/domain/model/update_guest_list_response/update_guest_list_response.dart';
import 'package:invit/src/infrastructure/api/endpoint/api_endpoints.dart';
import 'package:invit/src/infrastructure/network/exception/dio_exceptions.dart';
import 'package:invit/src/infrastructure/network/services/network_service.dart';

/// Records the last POST and answers it with [reply] (or throws [error]).
class _FakeNetworkService implements NetworkService<Response> {
  _FakeNetworkService({this.reply, this.error});

  final Map<String, dynamic>? reply;
  final Object? error;
  String? lastUrl;
  FormData? lastData;

  @override
  Future<Response> post(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    lastUrl = url;
    lastData = data as FormData?;
    if (error != null) throw error!;
    return Response(
      requestOptions: RequestOptions(path: url),
      data: reply,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

String? _field(FormData? data, String key) =>
    data?.fields.where((f) => f.key == key).firstOrNull?.value;

void main() {
  // Response example sent by the backend for `send=1`.
  final sentJson = <String, dynamic>{
    'status_code': 200,
    'message': 'Guest list updated. Invitations sent to 1 new guest(s)',
    'data': {
      'occasion_id': 'OCC-2026-042',
      'added_count': 1,
      'skipped_count': 0,
      'added_invitees': [
        {'invitee_id': 'OINV-0801', 'full_name': 'Sara Mohammed'},
      ],
      'messages_used': 1,
      'messages_left': 45,
    },
  };
  const guests = [
    GuestModel(fullName: 'Sara Mohammed', whatsappNumber: '97455555555'),
  ];

  group('UpdateGuestListResponse', () {
    test('parses messages_used and messages_left', () {
      final result = UpdateGuestListResponse.fromJson(
        sentJson['data'] as Map<String, dynamic>,
      );
      expect(result.occasionId, 'OCC-2026-042');
      expect(result.addedCount, 1);
      expect(result.addedInvitees.single.inviteeId, 'OINV-0801');
      expect(result.messagesUsed, 1);
      expect(result.messagesLeft, 45);
    });

    test('defaults when the new keys or invitees are missing', () {
      final result = UpdateGuestListResponse.fromJson({
        'occasion_id': 'OCC-1',
        'added_count': 0,
        'skipped_count': 0,
      });
      expect(result.addedInvitees, isEmpty);
      expect(result.messagesUsed, 0);
      expect(result.messagesLeft, isNull);
    });
  });

  group('GuestRemoteDataSource.updateGuestList', () {
    test('sends send=1 for a confirmed event and parses the result', () async {
      final network = _FakeNetworkService(reply: sentJson);
      final response = await GuestRemoteDataSource(
        network,
      ).updateGuestList(occasionId: 'OCC-2026-042', guests: guests, send: true);

      expect(network.lastUrl, ApiEndPoints.updateGuestList);
      expect(_field(network.lastData, 'occasion_id'), 'OCC-2026-042');
      expect(_field(network.lastData, 'send'), '1');
      expect(_field(network.lastData, 'guest_list'), contains('97455555555'));
      expect(response.hasSucceeded, isTrue);
      expect(response.data?.messagesLeft, 45);
    });

    test('leaves send out for a draft', () async {
      final network = _FakeNetworkService(reply: sentJson);
      await GuestRemoteDataSource(
        network,
      ).updateGuestList(occasionId: 'OCC-1', guests: guests);

      expect(_field(network.lastData, 'send'), isNull);
    });

    test('throws NotEnoughMessagesException on 402', () async {
      final network = _FakeNetworkService(
        error: PaymentRequiredException(
          RequestOptions(),
          'Not enough messages',
          data: {
            'data': {'needed': 3, 'available': 1, 'missing': 2},
          },
        ),
      );

      await expectLater(
        GuestRemoteDataSource(
          network,
        ).updateGuestList(occasionId: 'OCC-1', guests: guests, send: true),
        throwsA(
          isA<NotEnoughMessagesException>()
              .having((e) => e.details.needed, 'needed', 3)
              .having((e) => e.details.available, 'available', 1),
        ),
      );
    });

    test('turns other failures into an error response', () async {
      final network = _FakeNetworkService(error: Exception('offline'));
      final response = await GuestRemoteDataSource(
        network,
      ).updateGuestList(occasionId: 'OCC-1', guests: guests, send: true);

      expect(response.hasSucceeded, isFalse);
      expect(response.message, contains('offline'));
    });
  });
}
