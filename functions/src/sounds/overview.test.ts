import assert from "node:assert/strict";
import { describe, test } from "node:test";

import { RemoteConfigTemplate } from "firebase-admin/remote-config";
import { HttpsError } from "firebase-functions/v2/https";

import {
  OverviewDeps,
  ResetDeps,
  STALE,
  catalogOf,
  countLabels,
  loadOverview,
  modelValueOf,
  resetSoundModel,
} from "./overview";

type Auth = Parameters<typeof loadOverview>[0];

const admin = {
  uid: "admin-uid",
  token: { admin: true, email: "admin@example.com" },
  rawToken: "",
} as unknown as Auth;
const user = {
  uid: "user-uid",
  token: { email: "user@example.com" },
  rawToken: "",
} as unknown as Auth;

const SHA = "a".repeat(64);
const release = (id: string) =>
  JSON.stringify({ id, path: `models/${id}.mlmodel`, sha256: SHA });

/** A template as `tools/ship_sound_model.sh` leaves it: a release for iOS. */
const shipped = (version = 7): RemoteConfigTemplate => ({
  etag: `etag-${version}`,
  conditions: [{ name: "ios", expression: "device.os == 'ios'" }],
  parameters: {
    sound_model: {
      defaultValue: { value: "" },
      conditionalValues: { ios: { value: release("gn-sound-3") } },
      valueType: "STRING",
    },
    other: { defaultValue: { value: "x" }, valueType: "STRING" },
  },
  parameterGroups: {},
  version: { versionNumber: `${version}` },
});

/** The published catalog's shape (`tools/make_sounds.py`'s `assemble`). */
const CATALOG = JSON.stringify({
  version: 5,
  main: "night_garden",
  layers: [
    {
      id: "garden_pad",
      name: "Garden pad",
      kind: "loop",
      files: [{ path: "sounds/garden_pad_1.ogg", bytes: 1, sha256: SHA }],
    },
    {
      id: "crickets",
      name: "Crickets",
      kind: "scatter",
      files: [],
      minGapSeconds: 4,
      maxGapSeconds: 12,
    },
  ],
  themes: [
    {
      id: "night_garden",
      name: "Night garden",
      layers: { garden_pad: 0.8, crickets: 0.4 },
      inactive: ["pond_frogs"],
      scene: { path: "sounds/scenes/night_garden.png", bytes: 1, sha256: SHA },
    },
  ],
});

const deps = (over: Partial<OverviewDeps> = {}): OverviewDeps => ({
  getTemplate: async () => shipped(),
  catalog: async () => CATALOG,
  models: async () => [
    { path: "models/gn-sound-3.mlmodel", bytes: 900, updatedMillis: 2 },
    { path: "models/gn-sound-2.mlmodel", bytes: 800, updatedMillis: 1 },
  ],
  labelledEvents: async () => [
    { kind: "snoring", label: "snoring", model: "gn-sound-3" },
  ],
  ...over,
});

describe("modelValueOf", () => {
  test("reads empty and the app's default as Apple's built-in model", () => {
    assert.deepEqual(modelValueOf(undefined), { kind: "builtin" });
    assert.deepEqual(modelValueOf({ value: "" }), { kind: "builtin" });
    assert.deepEqual(modelValueOf({ value: "  " }), { kind: "builtin" });
    assert.deepEqual(modelValueOf({ useInAppDefault: true }), {
      kind: "builtin",
    });
  });

  test("reads a release, its SHA-256 lowercased", () => {
    assert.deepEqual(
      modelValueOf({
        value: JSON.stringify({
          id: "m",
          path: "models/m.mlmodel",
          sha256: "AB",
        }),
      }),
      { kind: "release", id: "m", path: "models/m.mlmodel", sha256: "ab" },
    );
  });

  test("keeps anything else as invalid, with its text", () => {
    assert.deepEqual(modelValueOf({ value: "{" }), {
      kind: "invalid",
      raw: "{",
    });
    assert.deepEqual(modelValueOf({ value: '{"id":"m"}' }), {
      kind: "invalid",
      raw: '{"id":"m"}',
    });
  });
});

describe("catalogOf", () => {
  test("keeps what the page shows, in catalog order", () => {
    assert.deepEqual(catalogOf(CATALOG), {
      version: 5,
      main: "night_garden",
      themes: [
        {
          id: "night_garden",
          name: "Night garden",
          layers: [
            { id: "garden_pad", level: 0.8 },
            { id: "crickets", level: 0.4 },
          ],
          inactive: ["pond_frogs"],
        },
      ],
      layers: [
        { id: "garden_pad", name: "Garden pad", kind: "loop" },
        { id: "crickets", name: "Crickets", kind: "scatter" },
      ],
    });
  });

  test("refuses a catalog that is not an object", () => {
    assert.throws(() => catalogOf("[]"));
  });
});

describe("countLabels", () => {
  test("counts each model's kinds as the same, another kind or noise", () => {
    assert.deepEqual(
      countLabels([
        { kind: "snoring", label: "snoring", model: "gn-sound-3" },
        { kind: "snoring", label: "snoring", model: "gn-sound-3" },
        { kind: "snoring", label: "cough", model: "gn-sound-3" },
        { kind: "snoring", label: "noise", model: "gn-sound-3" },
        { kind: "speech", label: "speech", model: "apple-sound-v1" },
        { kind: "cough", label: "noise", model: "apple-sound-v1" },
        { kind: "cough", label: "cough", model: undefined },
        // Never asked, or not an answer: left out.
        { kind: "noise", label: "noise", model: "apple-sound-v1" },
        { kind: "cough", label: "maybe", model: "apple-sound-v1" },
      ]),
      [
        {
          model: "apple-sound-v1",
          kind: "cough",
          asked: 1,
          same: 0,
          other: 0,
          noise: 1,
        },
        {
          model: "apple-sound-v1",
          kind: "speech",
          asked: 1,
          same: 1,
          other: 0,
          noise: 0,
        },
        {
          model: "gn-sound-3",
          kind: "snoring",
          asked: 4,
          same: 2,
          other: 1,
          noise: 1,
        },
        { model: null, kind: "cough", asked: 1, same: 1, other: 0, noise: 0 },
      ],
    );
  });
});

describe("loadOverview", () => {
  test("refuses a caller without the admin claim", async () => {
    await assert.rejects(
      loadOverview(user, deps()),
      (e: HttpsError) => e.code === "permission-denied",
    );
    await assert.rejects(
      loadOverview(undefined, deps()),
      (e: HttpsError) => e.code === "unauthenticated",
    );
  });

  test("puts the catalog, the live model, the files and the answers together", async () => {
    const overview = await loadOverview(admin, deps());
    assert.equal(overview.catalog?.version, 5);
    assert.deepEqual(overview.soundModel, {
      version: 7,
      default: { kind: "builtin" },
      conditional: [
        {
          condition: "ios",
          value: {
            kind: "release",
            id: "gn-sound-3",
            path: "models/gn-sound-3.mlmodel",
            sha256: SHA,
          },
        },
      ],
    });
    assert.deepEqual(
      overview.models.map((m) => m.path),
      ["models/gn-sound-2.mlmodel", "models/gn-sound-3.mlmodel"],
    );
    assert.equal(overview.labels.length, 1);
  });

  test("reads no catalog as null and no parameter as the built-in model", async () => {
    const template = shipped();
    delete template.parameters.sound_model;
    const overview = await loadOverview(
      admin,
      deps({ catalog: async () => null, getTemplate: async () => template }),
    );
    assert.equal(overview.catalog, null);
    assert.deepEqual(overview.soundModel, {
      version: 7,
      default: { kind: "builtin" },
      conditional: [],
    });
  });

  test("finds the parameter in a group", async () => {
    const template = shipped();
    template.parameterGroups = {
      Sounds: { parameters: { sound_model: template.parameters.sound_model } },
    };
    delete template.parameters.sound_model;
    const overview = await loadOverview(
      admin,
      deps({ getTemplate: async () => template }),
    );
    assert.equal(overview.soundModel.conditional[0].value.kind, "release");
  });
});

/** Remote Config's current template, refusing a publish of another etag. */
class FakeRemoteConfig implements ResetDeps {
  published: RemoteConfigTemplate[] = [];

  constructor(public current: RemoteConfigTemplate) {}

  async getTemplate() {
    return structuredClone(this.current);
  }

  async publishTemplate(template: RemoteConfigTemplate) {
    if (template.etag !== this.current.etag) {
      throw Object.assign(new Error("etag mismatch"), {
        code: "remote-config/failed-precondition",
      });
    }
    const next = Number(this.current.version?.versionNumber) + 1;
    this.current = {
      ...structuredClone(template),
      etag: `etag-${next}`,
      version: { ...template.version, versionNumber: `${next}` },
    };
    this.published.push(this.current);
    return structuredClone(this.current);
  }
}

const reasonOf = (error: unknown) =>
  ((error as HttpsError).details as { reason?: string } | undefined)?.reason;

describe("resetSoundModel", () => {
  test("refuses a caller without the admin claim, publishing nothing", async () => {
    const fake = new FakeRemoteConfig(shipped());
    await assert.rejects(
      resetSoundModel(user, { version: 7 }, fake),
      (e: HttpsError) => e.code === "permission-denied",
    );
    assert.equal(fake.published.length, 0);
  });

  test("refuses input without a version number", async () => {
    const fake = new FakeRemoteConfig(shipped());
    for (const data of [null, {}, { version: "7" }, { version: 0 }]) {
      await assert.rejects(
        resetSoundModel(admin, data, fake),
        (e: HttpsError) => e.code === "invalid-argument",
      );
    }
  });

  test("empties every value and keeps everything else", async () => {
    const fake = new FakeRemoteConfig(shipped());
    const result = await resetSoundModel(admin, { version: 7 }, fake);
    assert.deepEqual(result, { version: 8 });
    const after = fake.current;
    assert.deepEqual(after.parameters.sound_model, {
      defaultValue: { value: "" },
      conditionalValues: { ios: { value: "" } },
      valueType: "STRING",
    });
    assert.deepEqual(after.parameters.other, shipped().parameters.other);
    assert.deepEqual(after.conditions, shipped().conditions);
    assert.equal(after.version?.description, "Admin panel · admin@example.com");
  });

  test("refuses a template changed since the page loaded as stale", async () => {
    const fake = new FakeRemoteConfig(shipped(8));
    await assert.rejects(
      resetSoundModel(admin, { version: 7 }, fake),
      (e: HttpsError) =>
        e.code === "failed-precondition" && reasonOf(e) === STALE,
    );
    assert.equal(fake.published.length, 0);
  });

  test("refuses as stale a publish raced by another", async () => {
    const fake = new FakeRemoteConfig(shipped());
    const racing: ResetDeps = {
      getTemplate: () => fake.getTemplate(),
      async publishTemplate(template) {
        fake.current = { ...fake.current, etag: "etag-other" };
        return fake.publishTemplate(template);
      },
    };
    await assert.rejects(
      resetSoundModel(admin, { version: 7 }, racing),
      (e) => reasonOf(e) === STALE,
    );
  });

  test("publishes nothing when every value is already empty", async () => {
    const template = shipped();
    template.parameters.sound_model.conditionalValues = {
      ios: { value: "" },
    };
    const fake = new FakeRemoteConfig(template);
    assert.deepEqual(await resetSoundModel(admin, { version: 7 }, fake), {
      version: 7,
    });
    assert.equal(fake.published.length, 0);
  });
});
