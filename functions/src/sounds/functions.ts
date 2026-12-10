import { getFirestore } from "firebase-admin/firestore";
import { getRemoteConfig } from "firebase-admin/remote-config";
import { getStorage } from "firebase-admin/storage";
import { logger } from "firebase-functions/v2";
import { onCall } from "firebase-functions/v2/https";

import {
  LABELS,
  OverviewDeps,
  loadOverview,
  resetSoundModel,
} from "./overview";

const CATALOG = "sounds/catalog.json";
const MODELS = "models/";

/** The overview's reads on the project's default bucket and Firestore. */
const overviewDeps = (): OverviewDeps => {
  const bucket = getStorage().bucket();
  return {
    getTemplate: () => getRemoteConfig().getTemplate(),
    async catalog() {
      const file = bucket.file(CATALOG);
      const [exists] = await file.exists();
      if (!exists) return null;
      const [contents] = await file.download();
      return contents.toString("utf8");
    },
    async models() {
      const [files] = await bucket.getFiles({ prefix: MODELS });
      return files
        .filter((file) => !file.name.endsWith("/"))
        .map((file) => {
          const updated = Date.parse(file.metadata.updated ?? "");
          return {
            path: file.name,
            bytes: Number(file.metadata.size ?? 0),
            updatedMillis: Number.isNaN(updated) ? null : updated,
          };
        });
    },
    async labelledEvents() {
      // The collection-group index on `label` is in firestore.indexes.json.
      const snapshot = await getFirestore()
        .collectionGroup("sounds")
        .where("label", "in", [...LABELS])
        .select("kind", "label", "model")
        .get();
      return snapshot.docs.map((doc) => ({
        kind: doc.get("kind"),
        label: doc.get("label"),
        model: doc.get("model"),
      }));
    },
  };
};

/**
 * The Sounds and model page: the published catalog, Remote Config's
 * `sound_model`, the models in Storage and the users' label answers.
 * Admins only.
 */
export const soundsOverviewFunction = (region: string) =>
  onCall({ region }, (request) => loadOverview(request.auth, overviewDeps()));

/** Takes every app back to Apple's built-in sound model. Admins only. */
export const soundModelResetFunction = (region: string) =>
  onCall({ region }, async (request) => {
    const result = await resetSoundModel(
      request.auth,
      request.data,
      getRemoteConfig(),
    );
    logger.info("sound model reset", { ...result, by: request.auth?.uid });
    return result;
  });
