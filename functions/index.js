// Yatra booking notifications.
//
// Deployed as its own codebase ("notifications", see firebase.json) so a
// deploy from this repo never touches the admin callable functions that live
// elsewhere:  firebase deploy --only functions:notifications
const { onDocumentUpdated } = require("firebase-functions/v2/firestore");
const { initializeApp } = require("firebase-admin/app");
const { getFirestore, FieldValue } = require("firebase-admin/firestore");
const { getMessaging } = require("firebase-admin/messaging");

initializeApp();

const STATUS_MESSAGES = {
  confirmed: "Your booking is confirmed.",
  cancelled: "Your booking was cancelled.",
  completed: "Your trip is marked as completed. We hope you enjoyed it!",
};

/** Builds the notification for a booking change, or null if none is due. */
function messageFor(before, after) {
  const code = after.bookingCode || "your trip";

  if (before.status !== after.status && STATUS_MESSAGES[after.status]) {
    // Travellers cancelling their own booking do not need a push about it.
    if (after.status === "cancelled" && before.status === "pending") return null;
    return { title: `Booking ${code}`, body: STATUS_MESSAGES[after.status] };
  }

  const coordinator = after.assignedCoordinator;
  const prevId = before.assignedCoordinator && before.assignedCoordinator.id;
  if (coordinator && coordinator.id !== prevId) {
    return {
      title: `Booking ${code}`,
      body: `${coordinator.name || "A coordinator"} is your travel coordinator.`,
    };
  }

  return null;
}

exports.notifyBookingUpdate = onDocumentUpdated("bookings/{bookingId}", async (event) => {
  const before = event.data.before.data();
  const after = event.data.after.data();
  const notification = messageFor(before, after);
  if (!notification || !after.userId) return;

  const userRef = getFirestore().collection("users").doc(after.userId);
  const tokens = ((await userRef.get()).get("fcmTokens") || []).filter(Boolean);
  if (tokens.length === 0) return;

  const result = await getMessaging().sendEachForMulticast({
    tokens,
    notification,
    data: { bookingId: event.params.bookingId },
    // High priority + the app's high-importance channel = heads-up popup.
    android: { priority: "high", notification: { channelId: "booking_updates" } },
  });

  // Drop tokens for uninstalled apps or signed-out devices.
  const stale = tokens.filter((_, i) => {
    const code = result.responses[i].error && result.responses[i].error.code;
    return code === "messaging/registration-token-not-registered" ||
      code === "messaging/invalid-registration-token";
  });
  if (stale.length) {
    await userRef.update({ fcmTokens: FieldValue.arrayRemove(...stale) });
  }
});

exports._messageFor = messageFor; // exported for tests
