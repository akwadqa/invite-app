import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invit/features/event/domain/model/event_model/event_model.dart';
import 'package:invit/features/event_details/presentation/controller/event_details_controller.dart';
import 'package:invit/features/scan/data/repository/scan_respository.dart';
import 'package:invit/features/scan/presentation/controller/find_guest_state.dart';
import 'package:invit/src/logger/failure/exceptions/app_exception.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'find_guest_controller.g.dart';

/// Search text of the "find a guest" screen of one event, and the manual
/// check-in of a guest who came without their QR code.
@riverpod
class FindGuestController extends _$FindGuestController {
  @override
  FindGuestState build(String occasionId) => const FindGuestState();

  void search(String query) => state = state.copyWith(query: query);

  /// Records [seats] of the guest's party as arrived, then reloads the event
  /// so the guest list and the "arrived" counter update.
  Future<void> checkIn({required String inviteeId, required int seats}) async {
    if (state.checkIn.isLoading) return;
    final repository = ref.read(scanRepositoryProvider);
    state = state.copyWith(checkIn: const AsyncLoading());
    try {
      final response = await repository.checkInGuest(
        occasionId: occasionId,
        inviteeId: inviteeId,
        seats: seats,
      );
      if (!ref.mounted) return;
      final data = response.data;
      if (response.hasFailed || data == null) {
        throw AppException(message: response.message);
      }
      state = state.copyWith(checkIn: AsyncData(data));
      ref
          .read(eventDetailsControllerProvider(ocassionId: occasionId).notifier)
          .refresh();
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(checkIn: AsyncError(error, stackTrace));
    }
  }
}

/// The event's guests whose name or number match the current search.
@riverpod
List<GuestModel> findGuestMatches(Ref ref, String occasionId) {
  final guests = ref.watch(
    eventDetailsControllerProvider(
      ocassionId: occasionId,
    ).select((event) => event.value?.guestList ?? const <GuestModel>[]),
  );
  final query = ref.watch(
    findGuestControllerProvider(occasionId).select((state) => state.query),
  );
  final name = _stripSpaces(query.trim());
  if (name.isEmpty) return guests;
  final digits = query.replaceAll(RegExp(r'\D'), '');

  return guests.where((guest) {
    final guestName = _stripSpaces(guest.fullName ?? '');
    final number = guest.whatsappNumber ?? '';
    return guestName.contains(name) ||
        (digits.isNotEmpty && number.contains(digits));
  }).toList();
}

String _stripSpaces(String text) =>
    text.toLowerCase().replaceAll(RegExp(r'\s'), '');
