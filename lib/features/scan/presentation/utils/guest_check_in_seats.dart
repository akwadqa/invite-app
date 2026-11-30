import 'package:invit/features/event/domain/model/event_model/event_model.dart';

/// Seats of a guest's party at the door.
abstract class GuestCheckInSeats {
  /// The fewest seats a manual check-in can record.
  static const int min = 1;

  /// The guest's party; a guest without one comes alone.
  static int partyOf(GuestModel guest) {
    final party = guest.partySize ?? min;
    return party < min ? min : party;
  }

  /// Seats already checked in.
  static int arrivedOf(GuestModel guest) {
    final arrived = guest.checkinCount ?? 0;
    return arrived < 0 ? 0 : arrived;
  }

  /// Seats of the party that have not arrived yet (0 when all are in).
  static int remainingOf(GuestModel guest) {
    final remaining = partyOf(guest) - arrivedOf(guest);
    return remaining < 0 ? 0 : remaining;
  }
}
