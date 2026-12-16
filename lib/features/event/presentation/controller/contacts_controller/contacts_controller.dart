import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:invit/features/event/domain/model/event_model/event_model.dart';
import 'package:invit/features/event/presentation/controller/contacts_controller/contacts_state.dart';
import 'package:invit/features/event/presentation/controller/update_event/update_event_controller.dart';
import 'package:invit/features/event/presentation/utils/create_event_flow_constants.dart';
import 'package:invit/features/event/presentation/utils/event_status.dart';
import 'package:invit/features/event/presentation/utils/guest_phone_number.dart';
import 'package:invit/features/event_details/presentation/controller/event_details_controller.dart';
import 'package:invit/features/guest/data/repository/guest_repository.dart';
import 'package:invit/features/guest/domain/model/update_guest_list_response/update_guest_list_response.dart';
import 'package:invit/features/home/presentation/controller/home_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'contacts_controller.g.dart';

@riverpod
class ContactsController extends _$ContactsController {
  @override
  FutureOr<ContactsState> build(String? occasionId) {
    if (occasionId != null) {
      state = AsyncData(ContactsState.init());
      final event = ref
          .watch(eventDetailsControllerProvider(ocassionId: occasionId))
          .value;
      final isConfirmed = event?.isConfirmed ?? false;
      // A confirmed event sends its whole list back so the invited guests are
      // kept; a draft only edits the guests who were never sent.
      final list = event?.guestList
          ?.where(
            (guest) => isConfirmed || guest.rsvpStatus == notSentRsvpStatus,
          )
          .toList();

      if (list != null && list.isNotEmpty) {
        final selected = convertGuestModelsToSelectedContacts(
          list,
          isInvited: isConfirmed,
        );

        return ContactsState.init().copyWith(selectedContacts: selected);
      } else {
        return ContactsState.init();
      }
    }
    return ContactsState.init();
  }

  Future<void> addNewContact({
    required String firstName,
    required String lastName,
    required String phoneNumber,
    // required String code,
    required String? occasionId,
  }) async {
    try {
      final id = Uuid().v4();

      final newContact = Contact(
        id: id,
        name: Name(first: firstName, last: lastName),
        phones: [Phone(phoneNumber)],
        displayName: "$firstName $lastName",
      );

      final currentSelected = state.value!.selectedContacts;

      final updatedSelected = [
        ...?currentSelected,
        SelectedContact(contact: newContact, id: id, code: ''),
      ];

      state = AsyncData(
        state.value!.copyWith(selectedContacts: updatedSelected),
      );
      if (occasionId != null) {
        ref
            .read(
              updateEventControllerProvider(ocassionId: occasionId).notifier,
            )
            .updateDataForEvent(EventModel());
      }
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  void incrementCount(SelectedContact contact, String? occasionId) {
    final currentState = state.value!;
    final updatedList = currentState.selectedContacts?.map((sc) {
      if (sc.id == contact.id) {
        return sc.copyWith(count: sc.count + 1);
      }
      return sc;
    }).toList();

    state = AsyncData(currentState.copyWith(selectedContacts: updatedList));

    if (occasionId != null) {
      ref
          .read(updateEventControllerProvider(ocassionId: occasionId).notifier)
          .updateDataForEvent(EventModel());
    }
  }

  void decrementCount(SelectedContact contact, String? occasionId) {
    final currentState = state.value!;
    final updatedList = currentState.selectedContacts?.map((sc) {
      if (sc.id == contact.id && sc.count > 0) {
        return sc.copyWith(count: sc.count - 1);
      }
      return sc;
    }).toList();

    state = AsyncData(currentState.copyWith(selectedContacts: updatedList));
    if (occasionId != null) {
      ref
          .read(updateEventControllerProvider(ocassionId: occasionId).notifier)
          .updateDataForEvent(EventModel());
    }
  }

  void deleteSelectedContact(Contact contact) {
    final currentState = state.value!;

    final updatedList = currentState.selectedContacts!
        .where((sc) => sc.contact.id != contact.id)
        .toList();

    state = AsyncData(currentState.copyWith(selectedContacts: updatedList));
  }

  static final RegExp _whitespace = RegExp(r'\s+');

  /// Adds a guest typed in the add form, with a Qatari [nationalNumber].
  AddGuestResult addGuest({
    required String name,
    required String nationalNumber,
    required int seats,
  }) {
    final current = state.value;
    if (current == null) return AddGuestResult.missingName;
    final trimmedName = name.trim().replaceAll(_whitespace, ' ');
    if (trimmedName.isEmpty) return AddGuestResult.missingName;
    final phone = GuestPhoneNumber.fromQatarNumber(nationalNumber);
    if (phone == null) return AddGuestResult.invalidPhone;
    final exists = current.selectedContacts.any(
      (guest) => _whatsappNumberOf(guest) == phone.whatsappNumber,
    );
    if (exists) return AddGuestResult.duplicate;

    final id = const Uuid().v4();
    final parts = trimmedName.split(' ');
    final guest = SelectedContact(
      id: id,
      code: phone.dialCode,
      count: seats,
      contact: Contact(
        id: id,
        displayName: trimmedName,
        name: Name(first: parts.first, last: parts.skip(1).join(' ')),
        phones: [Phone(phone.number)],
      ),
    );
    state = AsyncData(
      current.copyWith(selectedContacts: [...current.selectedContacts, guest]),
    );
    return AddGuestResult.added;
  }

  /// Changes the seats of the guest [id], never below one.
  void setSeats(String id, int seats) {
    final current = state.value;
    if (current == null || seats < CreateEventFlowConstants.defaultSeats) {
      return;
    }
    state = AsyncData(
      current.copyWith(
        selectedContacts: [
          for (final guest in current.selectedContacts)
            guest.id == id ? guest.copyWith(count: seats) : guest,
        ],
      ),
    );
  }

  /// Removes a guest who was not invited yet.
  void removeGuest(String id) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        selectedContacts: current.selectedContacts
            .where((guest) => guest.id != id || guest.isInvited)
            .toList(),
      ),
    );
  }

  /// The `whatsapp_number` sent for [guest] (dial code and number).
  String? _whatsappNumberOf(SelectedContact guest) {
    final number = guest.contact.phones.firstOrNull?.number.replaceAll(' ', '');
    if (number == null) return null;
    return number.length > 11 ? number : '${guest.code ?? ''}$number';
  }

  Future<void> getContacts(String? search) async {
    state = AsyncLoading();

    final granted = await FlutterContacts.requestPermission(readonly: true);
    if (!granted) {
      state = AsyncError('The permission has denied', StackTrace.current);
      return;
    }

    final contacts = await FlutterContacts.getContacts(withProperties: true);
    final cleanContacts = contacts.where((c) => c.phones.isNotEmpty).toList();

    state = AsyncData(
      state.value!.copyWith(
        contacts: search == null
            ? cleanContacts
            : cleanContacts
                  .where(
                    (c) =>
                        c.displayName.toLowerCase().contains(
                          search.toLowerCase(),
                        ) ||
                        c.phones.any((p) => p.number.contains(search)),
                  )
                  .toList(),
      ),
    );
  }

  bool get hasDeviceContactsSelected {
    final currentState = state.value;
    if (currentState == null || currentState.selectedContacts.isEmpty)
      return false;

    final deviceContactIds = currentState.contacts.map((c) => c.id).toSet();

    return currentState.selectedContacts.any(
      (selected) => deviceContactIds.contains(selected.contact.id),
    );
  }

  /// Guests already invited to a confirmed event: they are never unselected.
  List<SelectedContact> get _invitedContacts =>
      state.value?.selectedContacts.where((c) => c.isInvited).toList() ??
      const [];

  void unselectAll() {
    final currentState = state.value!;
    state = AsyncData(
      currentState.copyWith(selectedContacts: _invitedContacts),
    );
  }

  void selectAll() {
    final currentState = state.value!;
    final contacts = currentState.contacts;

    final selectedList = [
      ..._invitedContacts,
      ...contacts.map((contact) {
        final code =
            contact.phones.first.number.startsWith('+') ||
                contact.phones.first.number.replaceAll(' ', '').length > 11
            ? contact.phones.first.number.replaceAll(' ', '').substring(1, 4)
            : '974';

        final number =
            contact.phones.first.number.startsWith('+') ||
                contact.phones.first.number.replaceAll(' ', '').length > 11
            ? contact.phones.first.number.replaceAll(' ', '').substring(4)
            : contact.phones.first.number.startsWith('0')
            ? contact.phones.first.number.replaceAll(' ', '').substring(1)
            : contact.phones.first.number;

        final newContact = Contact(
          id: contact.id,
          displayName: contact.displayName,
          name: contact.name,
          phones: [Phone(number)],
          emails: contact.emails
              .map((e) => Email(e.address, label: e.label))
              .toList(),
        );

        return SelectedContact(
          contact: newContact,
          count: 0,
          id: const Uuid().v4(),
          code: code,
        );
      }),
    ];

    state = AsyncData(currentState.copyWith(selectedContacts: selectedList));
  }

  void selectContact(Contact contact, String? occasionId) {
    final currentState = state.value!;
    List<SelectedContact> selectedList = currentState.selectedContacts!;
    final exists = selectedList.any((c) => c.contact.id == contact.id);

    if (exists) {
      selectedList = selectedList
          .where((c) => c.contact.id != contact.id)
          .toList();
    } else {
      final code =
          contact.phones.first.number.startsWith('+') ||
              contact.phones.first.number.replaceAll(' ', '').length > 11
          ? contact.phones.first.number.replaceAll(' ', '').substring(1, 4)
          : '974';

      final number =
          contact.phones.first.number.startsWith('+') ||
              contact.phones.first.number.replaceAll(' ', '').length > 11
          ? contact.phones.first.number.replaceAll(' ', '').substring(4)
          : contact.phones.first.number.startsWith('0')
          ? contact.phones.first.number.replaceAll(' ', '').substring(1)
          : contact.phones.first.number;

      final newContact = Contact(
        id: contact.id,
        displayName: contact.displayName,
        name: contact.name,
        phones: [Phone(number)],
        emails: contact.emails
            .map((e) => Email(e.address, label: e.label))
            .toList(),
      );

      selectedList = [
        ...selectedList,
        SelectedContact(
          contact: newContact,
          count: 0,
          id: const Uuid().v4(),
          code: code,
        ),
      ];
    }
    if (occasionId != null) {
      ref
          .read(updateEventControllerProvider(ocassionId: occasionId).notifier)
          .updateDataForEvent(EventModel());
    }

    state = AsyncData(currentState.copyWith(selectedContacts: selectedList));
  }

  List<GuestModel>? setGuestListFromContacts() {
    final selectedContacts = state.value!.selectedContacts;
    return selectedContacts?.map((s) {
      final nameParts = (s.contact.displayName).split(' ');
      final firstName = nameParts.isNotEmpty ? nameParts.first : null;
      final lastName = nameParts.length > 1
          ? nameParts.sublist(1).join(' ')
          : null;

      final number = _whatsappNumberOf(s);

      return GuestModel(
        firstName: firstName,
        lastName: lastName,
        fullName: s.contact.displayName,
        whatsappNumber: number,
        partySize: s.count,
      );
    }).toList();
  }

  /// Phone codes in the guest list are 3 digits (e.g. `974`).
  static const int _phoneCodeLength = 3;

  List<SelectedContact> convertGuestModelsToSelectedContacts(
    List<GuestModel> guests, {
    bool isInvited = false,
  }) {
    final newList = guests
        .where((g) => (g.whatsappNumber?.length ?? 0) > _phoneCodeLength)
        .map((g) {
          String? first = g.firstName;
          String? last = g.lastName;

          if ((first == null || first.isEmpty) &&
              (last == null || last.isEmpty) &&
              g.fullName != null) {
            final parts = g.fullName!.trim().split(" ");
            first = parts.isNotEmpty ? parts.first : "";
            last = parts.length > 1 ? parts.sublist(1).join(" ") : "";
          }

          final number = g.whatsappNumber ?? "";

          final contact = Contact(
            id: const Uuid().v4(),
            name: Name(first: first ?? "", last: last ?? ""),
            phones: [Phone(number.substring(_phoneCodeLength))],
            displayName: "${first ?? ''} ${last ?? ''}".trim(),
          );

          return SelectedContact(
            contact: contact,
            count: g.partySize ?? 0,
            id: contact.id,
            code: number.substring(0, _phoneCodeLength),
            isInvited: isInvited,
          );
        })
        .toList();

    state = AsyncData(state.value!.copyWith(selectedContacts: newList));

    return newList;
  }

  void setSelectedContactsFromGuests(List<GuestModel> guests) {
    final newGusts = guests.map((g) {
      final fullName = g.fullName ?? '';
      final parts = fullName.split(' ');
      final first = parts.isNotEmpty ? parts.first : '';
      final last = parts.length > 1 ? parts.sublist(1).join(' ') : '';

      final contact = Contact()
        ..displayName = fullName
        ..name = Name(first: first, last: last)
        ..phones = [Phone(g.whatsappNumber!.substring(4))];

      return SelectedContact(
        id: const Uuid().v4(),
        contact: contact,
        count: g.partySize ?? 0,
        code: '9',
      );
    }).toList();

    state = AsyncData(state.value!.copyWith(selectedContacts: newGusts));
  }

  /// Saves the guest list. On a confirmed event the new guests are invited
  /// right away (one message each); a low balance settles as an error holding
  /// a `NotEnoughMessagesException`.
  Future<UpdateGuestListResponse?> updateGuestList({
    required String occasionId,
  }) async {
    final current = state.value;
    if (current == null || current.updateGuestListRespone is AsyncLoading) {
      return null;
    }
    final repo = ref.read(guestRepositoryProvider);
    final send =
        ref
            .read(eventDetailsControllerProvider(ocassionId: occasionId))
            .value
            ?.isConfirmed ??
        false;
    state = AsyncData(
      current.copyWith(updateGuestListRespone: const AsyncLoading()),
    );
    try {
      final response = await repo.updateGuestList(
        occasionId: occasionId,
        guests: setGuestListFromContacts() ?? const [],
        send: send,
      );
      if (!ref.mounted) return null;

      final data = response.data;
      if (response.hasFailed || data == null) {
        _emitUpdateResult(
          AsyncError(
            response.message ?? '',
            StackTrace.fromString(response.message ?? ''),
          ),
        );
        return null;
      }

      _emitUpdateResult(AsyncData(data));
      // The balance changed by the messages sent to the new guests.
      if (data.messagesUsed > 0) {
        ref.read(homeControllerProvider.notifier).refresh();
      }
      return data;
    } catch (e, st) {
      if (!ref.mounted) return null;
      _emitUpdateResult(AsyncError(e, st));
      return null;
    }
  }

  void _emitUpdateResult(AsyncValue<UpdateGuestListResponse> result) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(current.copyWith(updateGuestListRespone: result));
  }
}
