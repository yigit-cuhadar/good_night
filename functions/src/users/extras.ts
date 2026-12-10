import { Timestamp, getFirestore } from "firebase-admin/firestore";
import { UserExtras } from "forge_functions";

const timestampMillis = (value: unknown): number | null =>
  value instanceof Timestamp ? value.toMillis() : null;

/**
 * The Users pages' night fields, from the nights' cloud backup
 * (`users/{uid}/nights/{day}`, tombstones left out): each row's
 * `lastNightMillis`, and a user's `activity` (nights kept, the last one
 * and its source).
 */
export const nightExtras = (): UserExtras => {
  const db = getFirestore();
  const kept = (uid: string) =>
    db.collection(`users/${uid}/nights`).where("deleted", "==", false);
  const lastNight = async (uid: string) => {
    const latest = await kept(uid).orderBy("start", "desc").limit(1).get();
    return latest.docs[0] ?? null;
  };
  return {
    async rows(uids) {
      const last = await Promise.all(uids.map(lastNight));
      return new Map(
        uids.map((uid, i) => [
          uid,
          { lastNightMillis: timestampMillis(last[i]?.get("start")) },
        ]),
      );
    },
    async detail(uid) {
      const [count, last] = await Promise.all([
        kept(uid).count().get(),
        lastNight(uid),
      ]);
      return {
        activity: {
          nights: count.data().count,
          lastNightMillis: timestampMillis(last?.get("start")),
          lastNightSource: last?.get("source") ?? null,
        },
      };
    },
  };
};
