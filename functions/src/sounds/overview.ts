import {
  RemoteConfigParameter,
  RemoteConfigParameterValue,
  RemoteConfigTemplate,
} from "firebase-admin/remote-config";
import { CallableRequest, HttpsError } from "firebase-functions/v2/https";
import { requireAdmin } from "forge_functions";

/** The Remote Config parameter naming the downloaded sound model. */
export const SOUND_MODEL = "sound_model";

/** The kinds the app asks about; `noise` is the answer "none of them". */
export const ASKED_KINDS = ["snoring", "cough", "speech"] as const;
export const LABELS = [...ASKED_KINDS, "noise"] as const;

/** `details.reason` of a reset refused because the template changed. */
export const STALE = "stale";

/**
 * One value of `sound_model`: Apple's built-in model (empty, or the app's
 * own default), a release (`forge_remote_model`'s `{"id","path","sha256"}`)
 * or anything else, which the app cannot read and also falls back from.
 */
export type ModelValue =
  | { kind: "builtin" }
  | { kind: "release"; id: string; path: string; sha256: string }
  | { kind: "invalid"; raw: string };

export interface SoundModel {
  /** The template's version number. */
  version: number;
  default: ModelValue;
  /** Values under conditions, in template order. */
  conditional: { condition: string; value: ModelValue }[];
}

export interface CatalogTheme {
  id: string;
  name: string;
  /** The ring, in catalog order, with each layer's level. */
  layers: { id: string; level: number }[];
  inactive: string[];
}

export interface Catalog {
  version: number;
  main: string;
  themes: CatalogTheme[];
  layers: { id: string; name: string; kind: string }[];
}

export interface StoredModel {
  /** The object's name, `models/<file>`, as a release's `path` names it. */
  path: string;
  bytes: number;
  updatedMillis: number | null;
}

/** A sound event with an answer, as the query reads it. */
export interface LabelledEvent {
  kind: unknown;
  label: unknown;
  model: unknown;
}

/** How a model's guesses of one kind were answered. */
export interface LabelCount {
  /** Null for events kept before the model was recorded. */
  model: string | null;
  kind: string;
  asked: number;
  same: number;
  other: number;
  noise: number;
}

export interface SoundsOverview {
  catalog: Catalog | null;
  soundModel: SoundModel;
  models: StoredModel[];
  labels: LabelCount[];
}

/** What the overview reads, apart from firebase-admin. */
export interface OverviewDeps {
  getTemplate(): Promise<RemoteConfigTemplate>;
  /** `sounds/catalog.json`'s text, or null when there is none. */
  catalog(): Promise<string | null>;
  models(): Promise<StoredModel[]>;
  /** Every sound event whose `label` is one of [LABELS]. */
  labelledEvents(): Promise<LabelledEvent[]>;
}

type Auth = CallableRequest["auth"];

const isObject = (value: unknown): value is Record<string, unknown> =>
  typeof value === "object" && value !== null && !Array.isArray(value);

const text = (value: unknown) => (typeof value === "string" ? value : "");

/** One value of `sound_model`, as the app's `ModelRelease.parse` reads it. */
export function modelValueOf(
  value: RemoteConfigParameterValue | undefined,
): ModelValue {
  if (value === undefined || "useInAppDefault" in value) {
    return { kind: "builtin" };
  }
  if (!("value" in value)) {
    return { kind: "invalid", raw: JSON.stringify(value) };
  }
  const raw = value.value;
  if (raw.trim() === "") return { kind: "builtin" };
  try {
    const json: unknown = JSON.parse(raw);
    if (
      isObject(json) &&
      typeof json.id === "string" &&
      typeof json.path === "string" &&
      typeof json.sha256 === "string"
    ) {
      return {
        kind: "release",
        id: json.id,
        path: json.path,
        sha256: json.sha256.toLowerCase(),
      };
    }
  } catch {
    // Not JSON: invalid, below.
  }
  return { kind: "invalid", raw };
}

/** `sound_model`'s parameter, top-level or in a group; undefined if none. */
export function soundModelParameter(
  template: RemoteConfigTemplate,
): RemoteConfigParameter | undefined {
  if (Object.hasOwn(template.parameters, SOUND_MODEL)) {
    return template.parameters[SOUND_MODEL];
  }
  for (const group of Object.values(template.parameterGroups ?? {})) {
    if (Object.hasOwn(group.parameters, SOUND_MODEL)) {
      return group.parameters[SOUND_MODEL];
    }
  }
  return undefined;
}

export const versionOf = (template: RemoteConfigTemplate) =>
  Number(template.version?.versionNumber ?? 0);

export function soundModelOf(template: RemoteConfigTemplate): SoundModel {
  const parameter = soundModelParameter(template);
  return {
    version: versionOf(template),
    default: modelValueOf(parameter?.defaultValue),
    conditional: Object.entries(parameter?.conditionalValues ?? {}).map(
      ([condition, value]) => ({ condition, value: modelValueOf(value) }),
    ),
  };
}

/**
 * The published `sounds/catalog.json` (`tools/make_sounds.py`'s
 * `assemble`) down to what the page shows; files and scenes left out.
 */
export function catalogOf(json: string): Catalog {
  const data: unknown = JSON.parse(json);
  if (!isObject(data)) throw new Error("the catalog is not an object");
  const list = (value: unknown) => (Array.isArray(value) ? value : []);
  return {
    version: typeof data.version === "number" ? data.version : 0,
    main: text(data.main),
    themes: list(data.themes)
      .filter(isObject)
      .map((theme) => ({
        id: text(theme.id),
        name: text(theme.name),
        layers: Object.entries(isObject(theme.layers) ? theme.layers : {}).map(
          ([id, level]) => ({
            id,
            level: typeof level === "number" ? level : 0,
          }),
        ),
        inactive: list(theme.inactive).map(text),
      })),
    layers: list(data.layers)
      .filter(isObject)
      .map((layer) => ({
        id: text(layer.id),
        name: text(layer.name),
        kind: text(layer.kind),
      })),
  };
}

/**
 * The answers per model and asked kind: the same kind, another asked
 * kind, or `noise`. Sorted by model (unrecorded last), then kind in
 * [ASKED_KINDS] order. Events of a kind never asked are left out.
 */
export function countLabels(events: Iterable<LabelledEvent>): LabelCount[] {
  const counts = new Map<string, LabelCount>();
  for (const { kind, label, model } of events) {
    if (!(ASKED_KINDS as readonly unknown[]).includes(kind)) continue;
    if (!(LABELS as readonly unknown[]).includes(label)) continue;
    const modelId = typeof model === "string" ? model : null;
    const key = JSON.stringify([modelId, kind]);
    let count = counts.get(key);
    if (!count) {
      count = {
        model: modelId,
        kind: kind as string,
        asked: 0,
        same: 0,
        other: 0,
        noise: 0,
      };
      counts.set(key, count);
    }
    count.asked++;
    if (label === kind) count.same++;
    else if (label === "noise") count.noise++;
    else count.other++;
  }
  const kindOrder = (kind: string) =>
    (ASKED_KINDS as readonly string[]).indexOf(kind);
  return [...counts.values()].sort((a, b) => {
    if (a.model !== b.model) {
      if (a.model === null) return 1;
      if (b.model === null) return -1;
      return a.model < b.model ? -1 : 1;
    }
    return kindOrder(a.kind) - kindOrder(b.kind);
  });
}

/** Everything the Sounds and model page shows. Admins only. */
export async function loadOverview(
  auth: Auth,
  deps: OverviewDeps,
): Promise<SoundsOverview> {
  requireAdmin(auth);
  const [template, catalog, models, events] = await Promise.all([
    deps.getTemplate(),
    deps.catalog(),
    deps.models(),
    deps.labelledEvents(),
  ]);
  return {
    catalog: catalog === null ? null : catalogOf(catalog),
    soundModel: soundModelOf(template),
    models: [...models].sort((a, b) => (a.path < b.path ? -1 : 1)),
    labels: countLabels(events),
  };
}

/** The Admin SDK's `RemoteConfig`, as the reset uses it. */
export interface ResetDeps {
  getTemplate(): Promise<RemoteConfigTemplate>;
  publishTemplate(
    template: RemoteConfigTemplate,
  ): Promise<RemoteConfigTemplate>;
}

const stale = () =>
  new HttpsError(
    "failed-precondition",
    "Remote Config changed since this page loaded.",
    { reason: STALE },
  );

const isConflict = (error: unknown) => {
  const code = (error as { code?: unknown } | null)?.code;
  return (
    code === "remote-config/failed-precondition" ||
    code === "remote-config/aborted"
  );
};

const isEmpty = (value: RemoteConfigParameterValue | undefined) =>
  value === undefined ||
  "useInAppDefault" in value ||
  ("value" in value && value.value === "");

/**
 * Empties `sound_model`'s default and every conditional value, so every
 * app goes back to Apple's built-in model, publishing a new version onto
 * the one the page loaded ([data.version]); a template changed since is
 * refused as `stale`. Every other parameter and the conditions stay as
 * they are. The new version's number; the loaded one when there was
 * nothing to empty.
 */
export async function resetSoundModel(
  auth: Auth,
  data: unknown,
  deps: ResetDeps,
): Promise<{ version: number }> {
  requireAdmin(auth);
  const loaded = isObject(data) ? data.version : undefined;
  if (!Number.isInteger(loaded) || (loaded as number) <= 0) {
    throw new HttpsError(
      "invalid-argument",
      "version must be a version number.",
    );
  }
  const template = await deps.getTemplate();
  if (versionOf(template) !== loaded) throw stale();
  const parameter = soundModelParameter(template);
  const values = [
    parameter?.defaultValue,
    ...Object.values(parameter?.conditionalValues ?? {}),
  ];
  if (!parameter || values.every(isEmpty)) return { version: loaded as number };
  parameter.defaultValue = { value: "" };
  const conditional = parameter.conditionalValues ?? {};
  for (const condition of Object.keys(conditional)) {
    conditional[condition] = { value: "" };
  }
  template.version = {
    description: `Admin panel · ${auth?.token.email ?? auth?.uid}`,
  };
  let published: RemoteConfigTemplate;
  try {
    // The template's etag makes Remote Config refuse it if anything was
    // published since it was read.
    published = await deps.publishTemplate(template);
  } catch (error) {
    if (isConflict(error)) throw stale();
    throw error;
  }
  return { version: versionOf(published) };
}
