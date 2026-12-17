import 'package:invit/features/event/data/repository/event_repository.dart';
import 'package:invit/features/event_details/data/repositories/event_details_repository.dart';
import 'package:invit/features/event_details/presentation/controller/event_details_actions_state.dart';
import 'package:invit/features/event_details/presentation/controller/event_details_controller.dart';
import 'package:invit/features/guest/data/repository/guest_repository.dart';
import 'package:invit/features/home/presentation/controller/home_controller.dart';
import 'package:invit/src/logger/failure/exceptions/app_exception.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'event_details_actions_controller.g.dart';

/// One-off actions on an event: send a draft, resend failed invitations,
/// resend one guest's invitation, remove a guest and cancel a scheduled
/// reminder. Each one reloads the event when it succeeds and settles only
/// after that, so the success toast shows with the updated data.
@riverpod
class EventDetailsActionsController extends _$EventDetailsActionsController {
  @override
  EventDetailsActionsState build(String occasionId) =>
      const EventDetailsActionsState();

  Future<void> sendInvitations() async {
    if (state.sendInvitations.isLoading) return;
    final repository = ref.read(eventRepositoryProvider);
    state = state.copyWith(sendInvitations: const AsyncLoading());
    try {
      final response = await repository.confirmEvent(occasionId);
      if (!ref.mounted) return;
      if (!response.hasSucceeded) {
        throw AppException(message: response.message);
      }
      ref.read(homeControllerProvider.notifier).refresh();
      await _reloadEvent();
      if (!ref.mounted) return;
      state = state.copyWith(sendInvitations: const AsyncData(true));
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(sendInvitations: AsyncError(error, stackTrace));
    }
  }

  Future<void> resendFailed() async {
    if (state.resendFailed.isLoading) return;
    final repository = ref.read(eventRepositoryProvider);
    state = state.copyWith(resendFailed: const AsyncLoading());
    try {
      final response = await repository.resendFailedInvites(occasionId);
      if (!ref.mounted) return;
      final data = response.data;
      if (data == null) throw AppException(message: response.message);
      ref.read(homeControllerProvider.notifier).refresh();
      await _reloadEvent();
      if (!ref.mounted) return;
      state = state.copyWith(resendFailed: AsyncData(data));
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(resendFailed: AsyncError(error, stackTrace));
    }
  }

  /// A low balance settles as an error holding a `NotEnoughMessagesException`.
  Future<void> resendInvitation(String inviteeId) async {
    if (state.resendInvitation.isLoading) return;
    final repository = ref.read(eventDetailsRepositoryProvider);
    state = state.copyWith(resendInvitation: const AsyncLoading());
    try {
      final result = await repository.resendInvitation(inviteeId);
      if (!ref.mounted) return;
      ref.read(homeControllerProvider.notifier).refresh();
      await _reloadEvent();
      if (!ref.mounted) return;
      state = state.copyWith(resendInvitation: AsyncData(result));
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(resendInvitation: AsyncError(error, stackTrace));
    }
  }

  Future<void> removeGuest(String inviteeId) async {
    if (state.removeGuest.isLoading) return;
    final repository = ref.read(guestRepositoryProvider);
    state = state.copyWith(removeGuest: const AsyncLoading());
    try {
      final response = await repository.deleteGuest([inviteeId]);
      if (!ref.mounted) return;
      if (!response.hasSucceeded) {
        throw AppException(message: response.message);
      }
      await _reloadEvent();
      if (!ref.mounted) return;
      state = state.copyWith(removeGuest: AsyncData(inviteeId));
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(removeGuest: AsyncError(error, stackTrace));
    }
  }

  /// Cancels a reminder that has not been sent; nothing was charged for it.
  Future<void> cancelScheduledReminder(String reminderId) async {
    if (state.cancelReminder.isLoading) return;
    final repository = ref.read(eventDetailsRepositoryProvider);
    state = state.copyWith(cancelReminder: const AsyncLoading());
    try {
      await repository.cancelScheduledReminder(reminderId);
      if (!ref.mounted) return;
      // The list comes from the event: settle only once it is reloaded, so
      // the reminder is already gone when the success toast shows.
      await _reloadEvent();
      if (!ref.mounted) return;
      state = state.copyWith(cancelReminder: AsyncData(reminderId));
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(cancelReminder: AsyncError(error, stackTrace));
    }
  }

  /// Reloads the event. Never throws: a failed reload keeps the shown data.
  Future<void> _reloadEvent() async {
    if (!ref.mounted) return;
    await ref
        .read(eventDetailsControllerProvider(ocassionId: occasionId).notifier)
        .refresh();
  }
}
