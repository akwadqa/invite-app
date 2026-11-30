/// Route extra of the "Sending your invitations" page.
class CreateEventSendingArgs {
  const CreateEventSendingArgs({required this.eventId, required this.guests});

  /// The event opened once the wait is over.
  final String eventId;

  /// How many guests the invitations go to.
  final int guests;
}
