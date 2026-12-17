import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:invit/features/event/domain/model/event_template/event_template_model.dart';
import 'package:invit/features/event_details/domain/model/guest_report_model.dart';
import 'package:invit/features/event_details/domain/model/guest_stats_model.dart';
import 'package:invit/features/event_details/domain/model/scheduled_reminder_model.dart';
import 'package:invit/features/event/domain/model/event_model/invite_template_converter.dart';
import 'package:invit/features/event/domain/model/event_model/template_name_converter.dart';
import 'package:invit/features/event/domain/model/template%20model/template_model.dart';

part 'event_model.g.dart';
part 'event_model.freezed.dart';

String? _templateName(Object? value) => switch (value) {
  final String name => name,
  final Map<String, dynamic> map => map['name'] as String?,
  _ => null,
};

Object? _readTemplateObject(Map<dynamic, dynamic> json, String key) {
  final value = json[key];
  return value is Map<String, dynamic> ? value : null;
}

@freezed
abstract class EventModel with _$EventModel {
  const factory EventModel({
    @JsonKey(name: 'event_id') String? eventId,
    @JsonKey(name: 'date_time') String? dateTime,
    String? title,
    @JsonKey(name: 'hosted_by') String? hostedBy,
    String? type,
    String? language,
    String? role,
    @JsonKey(name: 'longitude') String? mapLongitude,
    @JsonKey(name: 'latitude') String? mapLatitude,
    @JsonKey(name: 'map_link') String? mapLink,
    @JsonKey(name: 'location_name') String? locationName,
    @JsonKey(name: 'show_qr') int? showQr,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(includeFromJson: false) File? image,
    @InviteTemplateConverter()
    @JsonKey(name: 'invite_template')
    TemplateModel? inviteTemplate,
    @TemplateNameConverter()
    @JsonKey(name: 'confirmed_template')
    String? confirmedTemplate,
    @TemplateNameConverter()
    @JsonKey(name: 'declined_template')
    String? declinedTemplate,
    @JsonKey(name: 'workflow_state') String? workflowState,
    @JsonKey(name: 'is_featured') int? isFeatured,
    String? status,
    // @JsonKey(name: 'guest_report') GuestReportModel? guestReport,
    @JsonKey(name: 'guest_list') List<GuestModel>? guestList,

    @JsonKey(name: 'guest_report') GuestReportModel? guestReport,
    @JsonKey(name: 'checkin_stats') GuestReportModel? checkinStats,
    @JsonKey(name: 'guest_stats') GuestStatsModel? guestStats,
    @TemplateNameConverter()
    @JsonKey(name: 'reminder_template')
    String? reminderTemplate,
    @JsonKey(name: 'is_upcoming') bool? isUpcoming,
    @JsonKey(name: 'checkin_status') String? checkinStatus,

    /// Every reminder of the event that is not cancelled, by time.
    @JsonKey(name: 'scheduled_reminders')
    List<ScheduledReminderModel>? scheduledReminders,
    // @JsonKey(name: 'operators') List<HandlerModel>? operators,
    // @JsonKey(name: 'handlers') List<HandlerModel>? handlers,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);
  factory EventModel.placeholder() => EventModel(
    eventId: "occasionId",
    title: "title",
    type: "type",
    dateTime: DateTime.now().toString(),
    mapLink: "mapLink",
    imageUrl: "/files/event_image_20251221172218_test.jpg",
    workflowState: "workflowState",
    isFeatured: 0,
    status: "status",
    role: "role",
  );
}

@freezed
abstract class GuestModel with _$GuestModel {
  const factory GuestModel({
    @JsonKey(name: 'invitee_id') String? inviteeId,
    @JsonKey(name: 'full_name') String? fullName,
    @JsonKey(name: 'first_name') String? firstName,
    @JsonKey(name: 'last_name') String? lastName,
    @JsonKey(name: 'whatsapp_number') String? whatsappNumber,
    @JsonKey(name: 'party_size') int? partySize,
    @JsonKey(name: 'rsvp_status') String? rsvpStatus,
    @JsonKey(name: 'replied') int? replied,
    // Read only: seats already checked in at the door. Never sent back.
    @JsonKey(name: 'checkin_count', includeToJson: false) int? checkinCount,
  }) = _GuestModel;

  factory GuestModel.fromJson(Map<String, dynamic> json) =>
      _$GuestModelFromJson(json);
}
