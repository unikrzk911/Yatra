// Run: node functions/index.test.js   (no dependencies needed)
const assert = require("node:assert");
const Module = require("node:module");

// Stub firebase modules so messageFor can be tested without installing them.
const stubs = {
  "firebase-functions/v2/firestore": { onDocumentUpdated: () => () => {} },
  "firebase-admin/app": { initializeApp: () => {} },
  "firebase-admin/firestore": { getFirestore: () => ({}), FieldValue: {} },
  "firebase-admin/messaging": { getMessaging: () => ({}) },
};
const load = Module._load;
Module._load = (req, ...rest) => stubs[req] || load(req, ...rest);
const { _messageFor: messageFor } = require("./index.js");

const base = { bookingCode: "YT-1", status: "pending", assignedCoordinator: null };

assert.match(messageFor(base, { ...base, status: "confirmed" }).body, /confirmed/);
assert.strictEqual(messageFor(base, { ...base, status: "cancelled" }), null, "own cancel");
assert.match(
  messageFor({ ...base, status: "confirmed" }, { ...base, status: "cancelled" }).body,
  /cancelled/,
);
assert.match(
  messageFor(base, { ...base, assignedCoordinator: { id: "c1", name: "Sita" } }).body,
  /Sita/,
);
assert.strictEqual(
  messageFor(
    { ...base, assignedCoordinator: { id: "c1" } },
    { ...base, assignedCoordinator: { id: "c1" } },
  ),
  null,
  "same coordinator",
);
assert.strictEqual(messageFor(base, { ...base }), null, "no change");
console.log("functions: all tests passed");
