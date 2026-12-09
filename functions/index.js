
const {setGlobalOptions} = require("firebase-functions");
const {onDocumentCreated} = require("firebase-functions/v2/firestore");

const {initializeApp} = require("firebase-admin/app");
const {getFirestore} = require("firebase-admin/firestore");
const {getMessaging} = require("firebase-admin/messaging");

initializeApp();

const db = getFirestore();

setGlobalOptions({
  maxInstances: 5,
});

exports.sendUserNotification = onDocumentCreated(
    {
      document: "users/{userId}/notifications/{notificationId}",
      region: "asia-south1",
    },
    async (event) => {
      try {
        const snapshot = event.data;

        if (!snapshot) {
          console.log("Notification document not found");
          return;
        }

        const notification = snapshot.data();
        const userId = event.params.userId;

        const title = notification.title || "Rush Attire";
        const message = notification.message || "";
        const type = notification.type || "general";

        if (!message) {
          console.log("Notification message is empty");
          return;
        }

        // Get user's device tokens
        const tokenSnapshot = await db
            .collection("users")
            .doc(userId)
            .collection("fcmTokens")
            .get();

        if (tokenSnapshot.empty) {
          console.log("No FCM tokens found:", userId);
          return;
        }

        const validTokenDocs = tokenSnapshot.docs.filter((doc) => {
          const token = doc.data().token || doc.id;
          return typeof token === "string" && token.length > 0;
        });

        if (validTokenDocs.length === 0) {
          console.log("No valid FCM tokens found");
          return;
        }

        // FCM multicast supports up to 500 tokens per request
        const tokenDocs = validTokenDocs.slice(0, 500);

        const tokens = tokenDocs.map((doc) => {
          return doc.data().token || doc.id;
        });

        // Send push notification
        const response = await getMessaging().sendEachForMulticast({
          tokens: tokens,

          notification: {
            title: title,
            body: message,
          },

          data: {
            title: title,
            message: message,
            type: String(type),
            notificationId: event.params.notificationId,
          },

          android: {
            priority: "high",
            notification: {
              channelId: "rush_attire_channel",
            },
          },
        });

        console.log(
            "Successful notifications:",
            response.successCount,
        );

        console.log(
            "Failed notifications:",
            response.failureCount,
        );

        // Delete invalid FCM tokens
        const batch = db.batch();
        let deleteCount = 0;

        response.responses.forEach((result, index) => {
          if (
            !result.success &&
          result.error &&
          (
            result.error.code ===
              "messaging/invalid-registration-token" ||
            result.error.code ===
              "messaging/registration-token-not-registered"
          )
          ) {
            batch.delete(tokenDocs[index].ref);
            deleteCount++;
          }
        });

        if (deleteCount > 0) {
          await batch.commit();

          console.log(
              "Invalid tokens deleted:",
              deleteCount,
          );
        }
      } catch (error) {
        console.error("Notification sending failed:", error);
      }
    },
);
