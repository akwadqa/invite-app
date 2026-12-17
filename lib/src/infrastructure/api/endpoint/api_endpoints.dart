class ApiEndPoints {
  final domain = "invite.api.";

  //? --- Home ---
  static const String homeServices = 'invite.api.api.get_home_page_data';
  //? --- Event ---
  static const String createEvent = 'invite.api.api.create_event';
  static const String getTemplates = 'invite.api.api.templates';
  static const String confirmEvent = 'invite.api.api.confirm_event';
  static const String updateEvent = 'invite.api.api.update_event';
  static String resendFailed = 'invite.api.api.resend_failed_invites';

  //? --- Guest ---
  static const String addGuest = 'invite.api.api.add_guest';
  static const String deleteGuest = 'invite.api.api.delete_guest';
  static const String updateGuestList = 'invite.api.api.update_guest_list';

  //? --- AUTH ---
  static const String signIn = 'invite.api.auth.send_otp';
  static const String signUp = 'invite.api.auth.register';
  static const String verifyOtp = 'invite.api.auth.verify_otp';

  //? --- Notification ---
  static const String appNotification = 'invite.api.api.get_notification_logs';

  //? --- Settings ---
  static const String deleteAccountApi = 'invite.api.auth.delete_user';
  static const String logoutApi = 'invite.api.auth.logout';
  //? --- Payment (MyFatoorah) ---
  static const String getPaymentLink = 'invite.api.payment.get_payment_url';
  static const String getPaymentStatus =
      'invite.api.myfatoorah.get_payment_status';

  /// The page the checkout web view lands on once the payment is over.
  static const String paymentRedirect = 'invite.api.myfatoorah.payment_redirect';

  //? --- Balance ---
  static const String getBalance = 'invite.api.balance.get_message_balance';

  //? --- EventsCollection ---
  static const String getUserEvents = 'invite.api.api.get_user_events';
  static const String getEventDetails = 'invite.api.api.event_details';

  //? --- Reminders & resending ---
  static const String sendReminder = 'invite.api.api.send_reminder';
  static const String resendInvitation = 'invite.api.api.resend_invitation';
  static const String scheduleReminder =
      'invite.api.reminder.schedule_reminder';
  static const String updateScheduledReminder =
      'invite.api.reminder.update_scheduled_reminder';
  static const String cancelScheduledReminder =
      'invite.api.reminder.cancel_scheduled_reminder';

  //? --- QR SCAN ---
  static String scanQr = 'invite.api.api.check_in';
  static String getScaned = 'invite.api.api.get_scan_events';
  static const String getActiveGates = 'invite.api.api.get_active_gates';

  static const String sendFcmToken = 'fcm_frappe.api.device_token';
}
