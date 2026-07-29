import {initializeApp} from "firebase-admin/app";
import {getFirestore} from "firebase-admin/firestore";
import {getMessaging} from "firebase-admin/messaging";
import {onSchedule} from "firebase-functions/v2/scheduler";

initializeApp();

export const sendDailySummaries = onSchedule(
  {schedule: "every day 08:00", timeZone: "Etc/UTC"},
  async () => {
    const users = await getFirestore()
      .collection("users")
      .where("settings.dailySummary", "==", true)
      .get();

    const messages = users.docs.flatMap((document) => {
      const token = document.get("fcmToken") as string | undefined;
      if (!token) return [];
      return [{
        token,
        notification: {
          title: "Your Smart Life summary",
          body: "Open your dashboard to see today’s priorities.",
        },
        data: {route: "/dashboard"},
      }];
    });

    if (messages.length > 0) {
      await getMessaging().sendEach(messages);
    }
  },
);

