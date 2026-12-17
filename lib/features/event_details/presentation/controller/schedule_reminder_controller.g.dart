// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_reminder_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The "Schedule a reminder" form: who gets it and when. Edits [editing]
/// when given, else schedules a new reminder.

@ProviderFor(ScheduleReminderController)
final scheduleReminderControllerProvider = ScheduleReminderControllerFamily._();

/// The "Schedule a reminder" form: who gets it and when. Edits [editing]
/// when given, else schedules a new reminder.
final class ScheduleReminderControllerProvider
    extends
        $NotifierProvider<ScheduleReminderController, ScheduleReminderState> {
  /// The "Schedule a reminder" form: who gets it and when. Edits [editing]
  /// when given, else schedules a new reminder.
  ScheduleReminderControllerProvider._({
    required ScheduleReminderControllerFamily super.from,
    required (String, ScheduledReminderModel?) super.argument,
  }) : super(
         retry: null,
         name: r'scheduleReminderControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$scheduleReminderControllerHash();

  @override
  String toString() {
    return r'scheduleReminderControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ScheduleReminderController create() => ScheduleReminderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScheduleReminderState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScheduleReminderState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ScheduleReminderControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$scheduleReminderControllerHash() =>
    r'ad04bfbdb74e8ba512709d23b3ccff5aba498ccd';

/// The "Schedule a reminder" form: who gets it and when. Edits [editing]
/// when given, else schedules a new reminder.

final class ScheduleReminderControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ScheduleReminderController,
          ScheduleReminderState,
          ScheduleReminderState,
          ScheduleReminderState,
          (String, ScheduledReminderModel?)
        > {
  ScheduleReminderControllerFamily._()
    : super(
        retry: null,
        name: r'scheduleReminderControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The "Schedule a reminder" form: who gets it and when. Edits [editing]
  /// when given, else schedules a new reminder.

  ScheduleReminderControllerProvider call(
    String occasionId,
    ScheduledReminderModel? editing,
  ) => ScheduleReminderControllerProvider._(
    argument: (occasionId, editing),
    from: this,
  );

  @override
  String toString() => r'scheduleReminderControllerProvider';
}

/// The "Schedule a reminder" form: who gets it and when. Edits [editing]
/// when given, else schedules a new reminder.

abstract class _$ScheduleReminderController
    extends $Notifier<ScheduleReminderState> {
  late final _$args = ref.$arg as (String, ScheduledReminderModel?);
  String get occasionId => _$args.$1;
  ScheduledReminderModel? get editing => _$args.$2;

  ScheduleReminderState build(
    String occasionId,
    ScheduledReminderModel? editing,
  );
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ScheduleReminderState, ScheduleReminderState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ScheduleReminderState, ScheduleReminderState>,
              ScheduleReminderState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}
