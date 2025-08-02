const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

exports.deleteYesterdaysAppointments = functions.pubsub.schedule('every day 02:00').onRun(async (context) => {
  const db = admin.firestore();

  const now = new Date();
  const startOfYesterday = new Date(now.getFullYear(), now.getMonth(), now.getDate() - 1);
  const endOfYesterday = new Date(now.getFullYear(), now.getMonth(), now.getDate());

  const snapshot = await db.collection('appointments')
    .where('timestamp', '>=', admin.firestore.Timestamp.fromDate(startOfYesterday))
    .where('timestamp', '<', admin.firestore.Timestamp.fromDate(endOfYesterday))
    .get();

  const batch = db.batch();
  snapshot.forEach(doc => {
    batch.delete(doc.ref);
  });

  await batch.commit();
  console.log(`✅ Deleted ${snapshot.size} appointments from yesterday`);
  return null;
});
