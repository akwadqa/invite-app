import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invit/features/scan/data/model/scan_qr_response/scan_qr_response.dart';

part 'find_guest_state.freezed.dart';

@freezed
abstract class FindGuestState with _$FindGuestState {
  const factory FindGuestState({
    /// Text typed in the search field; empty lists every guest.
    @Default('') String query,

    /// Checks one guest in by hand. `AsyncData(null)` is idle.
    @Default(AsyncData(null)) AsyncValue<ScanQrResponse?> checkIn,
  }) = _FindGuestState;
}
