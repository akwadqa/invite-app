import 'package:invit/features/event/domain/model/event_model/event_model.dart';

/// Status of an event whose invitations were sent, as sent by the backend.
const String confirmedEventStatus = 'Confirmed';

/// RSVP status of a guest who was never sent an invitation.
const String notSentRsvpStatus = 'Not Sent';

extension EventStatusX on EventModel {
  /// Whether the invitations of this event were sent.
  bool get isConfirmed => status == confirmedEventStatus;
}
