// One test per row of the "Expected results" tables in ../firestore.rules.
import { after, before, beforeEach, describe, test } from 'node:test';
import { assertFails, assertSucceeds } from '@firebase/rules-unit-testing';
import {
  collectionGroup,
  deleteField,
  doc,
  getDocs,
  serverTimestamp,
  Timestamp,
  updateDoc,
} from 'firebase/firestore';
import { clients, del, get, initEnv, list, seed, set, without } from './helpers.js';

let env;
let db;

before(async () => {
  env = await initEnv('firestore');
  db = clients(env, 'firestore');
});
beforeEach(() => env.clearFirestore());
after(() => env.cleanup());

const update = (client, path, data) => updateDoc(doc(client, path), data);
const at = (iso) => Timestamp.fromDate(new Date(iso));

describe('users/{uid}', () => {
  const path = 'users/alice';
  const user = { settings: { analyticsConsent: true } };

  test('read own document: allow', async () => {
    await seed(env, { [path]: user });
    await assertSucceeds(get(db.alice, path));
  });

  test('create/update: settings a map holding only analyticsConsent, a boolean: allow', async () => {
    await assertSucceeds(set(db.alice, path, user));
    await assertSucceeds(update(db.alice, path, { settings: { analyticsConsent: false } }));
    await assertSucceeds(set(db.guest, 'users/guest', user));
  });

  const healthConsent = () => ({ version: 1, at: serverTimestamp() });
  const profile = {
    sleepGoalMinutes: 480,
    bedMinute: 1380,
    wakeMinute: 420,
    reasons: ['fallingAsleep', 'snoring'],
    factors: ['stress', 'partner', 'caffeine'],
    wearable: false,
    sex: 'female',
    birthYear: 1990,
  };

  test('... plus healthConsent: version an int of 1 or more, at the server time; or, once stored, kept as it is: allow', async () => {
    await assertSucceeds(set(db.alice, path, { ...user, healthConsent: healthConsent() }));
    await assertSucceeds(update(db.alice, path, { healthConsent: { version: 2, at: serverTimestamp() } }));
    await seed(env, { 'users/guest': { ...user, healthConsent: { version: 1, at: at('2026-12-01T12:00:00Z') } } });
    await assertSucceeds(update(db.guest, 'users/guest', { 'settings.analyticsConsent': false }));
    await assertSucceeds(update(db.guest, 'users/guest', { profile }));
  });

  test('... plus profile, beside healthConsent: ranges, lists of their names, wearable a boolean; sex and birthYear optional: allow', async () => {
    await assertSucceeds(set(db.alice, path, { ...user, healthConsent: healthConsent(), profile }));
    await assertSucceeds(
      update(db.alice, path, {
        profile: { ...without(profile, 'sex', 'birthYear'), reasons: [], factors: [] },
      }),
    );
    await assertSucceeds(
      update(db.alice, path, {
        profile: { ...profile, sleepGoalMinutes: 1440, bedMinute: 0, wakeMinute: 1439, sex: 'male', birthYear: 1900 },
      }),
    );
    await assertSucceeds(
      update(db.alice, path, { profile: { ...profile, birthYear: new Date().getUTCFullYear() } }),
    );
  });

  test('settings missing; any other field, or analyticsConsent not a boolean: deny', async () => {
    for (const bad of [
      { ...user, backup: true },
      { settings: { analyticsConsent: true, theme: 'dark' } },
      { settings: { analyticsConsent: 'true' } },
      { settings: true },
      { healthConsent: healthConsent() },
      { profile },
    ]) {
      await assertFails(set(db.alice, path, bad));
    }
  });

  test('healthConsent: a field missing or another field, version not an int or under 1, at not the server time, or a stored one changed: deny', async () => {
    for (const bad of [
      { version: 1 },
      { at: serverTimestamp() },
      { ...healthConsent(), scope: 'all' },
      { version: '1', at: serverTimestamp() },
      { version: 1.5, at: serverTimestamp() },
      { version: 0, at: serverTimestamp() },
      { version: 1, at: Timestamp.now() },
      true,
    ]) {
      await assertFails(set(db.alice, path, { ...user, healthConsent: bad }));
    }
    const stored = { version: 1, at: at('2026-12-01T12:00:00Z') };
    await seed(env, { [path]: { ...user, healthConsent: stored } });
    await assertFails(update(db.alice, path, { healthConsent: { ...stored, version: 2 } }));
    await assertFails(update(db.alice, path, { healthConsent: { ...stored, at: at('2026-12-02T12:00:00Z') } }));
  });

  test('healthConsent, once stored, removed: deny', async () => {
    await seed(env, { [path]: { ...user, healthConsent: { version: 1, at: at('2026-12-01T12:00:00Z') } } });
    await assertFails(update(db.alice, path, { healthConsent: deleteField() }));
    await assertFails(set(db.alice, path, user));
  });

  test('profile without healthConsent: deny', async () => {
    await assertFails(set(db.alice, path, { ...user, profile }));
    await seed(env, { [path]: user });
    await assertFails(update(db.alice, path, { profile }));
  });

  test('profile: a field missing or another field, a value out of range or of another type, a reason or factor not in its list: deny', async () => {
    const bad = [
      ...['sleepGoalMinutes', 'bedMinute', 'wakeMinute', 'reasons', 'factors', 'wearable'].map((key) =>
        without(profile, key),
      ),
      { ...profile, goal: 'rested' },
      { ...profile, sleepGoalMinutes: 0 },
      { ...profile, sleepGoalMinutes: 1441 },
      { ...profile, sleepGoalMinutes: 480.5 },
      { ...profile, bedMinute: -1 },
      { ...profile, bedMinute: 1440 },
      { ...profile, wakeMinute: 1440 },
      { ...profile, wakeMinute: '07:00' },
      { ...profile, reasons: ['sleepingMore'] },
      { ...profile, reasons: 'snoring' },
      { ...profile, reasons: Array(6).fill('snoring') },
      { ...profile, factors: ['coffee'] },
      { ...profile, factors: Array(14).fill('stress') },
      { ...profile, wearable: 'yes' },
      { ...profile, sex: 'other' },
      { ...profile, sex: null },
      { ...profile, birthYear: 1899 },
      { ...profile, birthYear: new Date().getUTCFullYear() + 1 },
      { ...profile, birthYear: '1990' },
      'profile',
    ];
    for (const value of bad) {
      await assertFails(set(db.alice, path, { ...user, healthConsent: healthConsent(), profile: value }));
    }
  });

  test('delete (only the deleteAccount function, through the Admin SDK): deny', async () => {
    await seed(env, { [path]: user });
    await assertFails(del(db.alice, path));
  });

  test("any request for another user's document, or signed out: deny", async () => {
    await seed(env, { [path]: user });
    for (const client of [db.bob, db.guest, db.signedOut]) {
      await assertFails(get(client, path));
      await assertFails(set(client, path, user));
      await assertFails(del(client, path));
    }
  });
});

describe('users/{uid}/feedback/{id}', () => {
  const path = 'users/alice/feedback/f1';
  const feedback = () => ({
    uid: 'alice',
    message: 'The alarm rang late.',
    source: 'settings',
    appVersion: '1.0.0 (1)',
    platform: 'ios',
    osVersion: '27.0',
    deviceModel: 'iPhone17,1',
    locale: 'en_US',
    status: 'open',
    createdAt: serverTimestamp(),
  });

  test('create: uid equal to the path\'s, message 1-2000, source settings or rating, details at most 100, status "open", createdAt the server time: allow', async () => {
    await assertSucceeds(set(db.alice, path, feedback()));
    await assertSucceeds(
      set(db.alice, 'users/alice/feedback/f2', {
        ...feedback(),
        message: 'x'.repeat(2000),
        locale: 'x'.repeat(100),
      }),
    );
    await assertSucceeds(set(db.alice, 'users/alice/feedback/f3', { ...feedback(), message: 'x' }));
    await assertSucceeds(set(db.alice, 'users/alice/feedback/f4', { ...feedback(), source: 'rating' }));
    await assertSucceeds(set(db.guest, 'users/guest/feedback/f1', { ...feedback(), uid: 'guest' }));
  });

  test('... plus email string of 3-254 characters: allow', async () => {
    await assertSucceeds(set(db.alice, path, { ...feedback(), email: 'a@b' }));
    await assertSucceeds(
      set(db.alice, 'users/alice/feedback/f2', { ...feedback(), email: `${'x'.repeat(242)}@example.com` }),
    );
  });

  test('a field missing (email excepted) or any other field: deny', async () => {
    for (const key of Object.keys(feedback())) {
      await assertFails(set(db.alice, path, without(feedback(), key)));
    }
    await assertFails(set(db.alice, path, { ...feedback(), rating: 5 }));
    for (const email of ['ab', 'x'.repeat(255), 42]) {
      await assertFails(set(db.alice, path, { ...feedback(), email }));
    }
  });

  test('uid of another user; message empty, too long or not a string: deny', async () => {
    await assertFails(set(db.alice, path, { ...feedback(), uid: 'bob' }));
    for (const message of ['', 'x'.repeat(2001), 42]) {
      await assertFails(set(db.alice, path, { ...feedback(), message }));
    }
    await assertFails(set(db.bob, path, { ...feedback(), uid: 'bob' }));
    await assertFails(set(db.signedOut, path, feedback()));
  });

  test('another source; a detail too long or not a string: deny', async () => {
    await assertFails(set(db.alice, path, { ...feedback(), source: 'profile' }));
    for (const key of ['appVersion', 'platform', 'osVersion', 'deviceModel', 'locale']) {
      await assertFails(set(db.alice, path, { ...feedback(), [key]: 'x'.repeat(101) }));
      await assertFails(set(db.alice, path, { ...feedback(), [key]: 19 }));
    }
  });

  test('status other than "open"; createdAt not the server time: deny', async () => {
    await assertFails(set(db.alice, path, { ...feedback(), status: 'closed' }));
    await assertFails(set(db.alice, path, { ...feedback(), createdAt: Timestamp.now() }));
  });

  const stored = (extra) => ({ ...feedback(), createdAt: at('2026-12-01T12:00:00Z'), ...extra });

  test("read, list, update or delete of the owner's own messages: deny", async () => {
    await seed(env, { [path]: stored() });
    await assertFails(get(db.alice, path));
    await assertFails(list(db.alice, 'users/alice/feedback'));
    await assertFails(update(db.alice, path, { message: 'Edited' }));
    await assertFails(update(db.alice, path, { status: 'closed' }));
    await assertFails(del(db.alice, path));
  });

  test('admin: read, list (collection group `feedback`): allow', async () => {
    await seed(env, { [path]: stored(), 'users/bob/feedback/f1': stored({ uid: 'bob' }) });
    await assertSucceeds(get(db.admin, path));
    await assertSucceeds(list(db.admin, 'users/alice/feedback'));
    await assertSucceeds(getDocs(collectionGroup(db.admin, 'feedback')));
  });

  test('admin: update changing only status, to "open" or "closed": allow', async () => {
    await seed(env, { [path]: stored() });
    await assertSucceeds(update(db.admin, path, { status: 'closed' }));
    await assertSucceeds(update(db.admin, path, { status: 'open' }));
  });

  test('... to "replied" when the message has lastReplyAt: allow', async () => {
    await seed(env, { [path]: stored({ status: 'closed', lastReplyAt: at('2026-12-02T09:00:00Z') }) });
    await assertSucceeds(update(db.admin, path, { status: 'replied' }));
  });

  test('... to "replied" without lastReplyAt, or to any other status: deny', async () => {
    await seed(env, { [path]: stored() });
    await assertFails(update(db.admin, path, { status: 'replied' }));
    for (const status of ['pending', 'Closed', null]) {
      await assertFails(update(db.admin, path, { status }));
    }
  });

  test('admin: update of any other field; create; delete: deny', async () => {
    await seed(env, { [path]: stored({ lastReplyAt: at('2026-12-02T09:00:00Z') }) });
    await assertFails(update(db.admin, path, { message: 'Edited' }));
    await assertFails(update(db.admin, path, { status: 'closed', message: 'Edited' }));
    await assertFails(update(db.admin, path, { lastReplyAt: serverTimestamp() }));
    await assertFails(set(db.admin, 'users/alice/feedback/f2', feedback()));
    await assertFails(del(db.admin, path));
  });

  test("admin: read, list the message's replies: allow", async () => {
    const reply = { body: 'Fixed in 1.0.1, thanks!', sentAt: at('2026-12-02T09:00:00Z') };
    await seed(env, { [path]: stored(), [`${path}/replies/r1`]: reply });
    await assertSucceeds(get(db.admin, `${path}/replies/r1`));
    await assertSucceeds(list(db.admin, `${path}/replies`));
  });

  test('anyone, admins and the owner included: write a reply; the owner: read a reply: deny', async () => {
    const reply = { body: 'Fixed in 1.0.1, thanks!', sentAt: at('2026-12-02T09:00:00Z') };
    await seed(env, { [path]: stored(), [`${path}/replies/r1`]: reply });
    for (const client of [db.admin, db.alice, db.bob]) {
      await assertFails(set(client, `${path}/replies/r2`, reply));
      await assertFails(update(client, `${path}/replies/r1`, { body: 'Edited' }));
      await assertFails(del(client, `${path}/replies/r1`));
    }
    await assertFails(get(db.alice, `${path}/replies/r1`));
    await assertFails(list(db.alice, `${path}/replies`));
  });
});

describe('users/{uid}/nights/{day}', () => {
  const nights = 'users/alice/nights';
  const path = `${nights}/2026-12-06`;
  // A manual night: only the fields every night has.
  const night = () => ({
    start: at('2026-12-05T23:00:00Z'),
    startOffset: 60,
    end: at('2026-12-06T07:00:00Z'),
    endOffset: 60,
    source: 'manual',
    minutesAsleep: 480,
    timeline: [],
    score: { total: 100, partial: true, duration: 40, regularity: 15 },
    scoreVersion: 1,
    edited: false,
    interrupted: false,
    lowSignal: false,
    tags: [],
    updatedAt: at('2026-12-06T09:00:00.005Z'),
    deleted: false,
  });
  // Every optional field, as a merged night has them.
  const full = () => ({
    ...night(),
    source: 'merged',
    minutesAwakeAfterOnset: 25,
    latency: 15,
    awakenings: 3,
    efficiency: 0.917,
    awakeMinutes: 40,
    lightMinutes: 250,
    deepMinutes: 90,
    remMinutes: 100,
    timeline: [
      { start: at('2026-12-05T23:00:00Z'), end: at('2026-12-06T07:00:00Z'), stage: 'light' },
    ],
    score: {
      total: 84,
      partial: false,
      duration: 36.5,
      efficiency: 18,
      continuity: 12.25,
      latency: 8,
      regularity: 9.5,
    },
    alarm: { at: at('2026-12-06T07:00:00Z'), window: 30, rangAt: at('2026-12-06T06:48:00Z'), snoozes: 1 },
    sounds: { snoringMinutes: 3, coughs: 2, talking: 1, meanNoise: -48.5 },
    mood: 4,
    note: 'Coffee after 4 pm.',
    sourceName: 'Apple Watch',
    phoneStart: at('2026-12-05T23:05:00Z'),
    sunrise: at('2026-12-06T07:39:00Z'),
    sunset: at('2026-12-06T16:14:00Z'),
    civilDawn: at('2026-12-06T07:03:00Z'),
    civilDusk: at('2026-12-06T16:50:00Z'),
    tags: ['caffeineLate', 'stress'],
    soundsPlayed: [
      { from: at('2026-12-05T23:00:00Z'), to: at('2026-12-05T23:45:00Z') },
    ],
  });
  // A span of the app's sounds playing.
  const played = (minute) => ({
    from: at(`2026-12-06T01:${String(minute).padStart(2, '0')}:00Z`),
    to: at(`2026-12-06T01:${String(minute).padStart(2, '0')}:30Z`),
  });
  const tombstone = () => ({
    source: 'phone',
    start: at('2026-12-05T23:00:00Z'),
    end: at('2026-12-06T07:00:00Z'),
    updatedAt: at('2026-12-07T09:00:00Z'),
    deleted: true,
  });

  test('read or list own nights: allow', async () => {
    await seed(env, { [path]: night() });
    await assertSucceeds(get(db.alice, path));
    await assertSucceeds(list(db.alice, nights));
  });

  test('create/update a night: day yyyy-mm-dd, the fields every night has: allow', async () => {
    await assertSucceeds(set(db.alice, path, night()));
    for (const source of ['phone', 'health', 'merged']) {
      await assertSucceeds(set(db.alice, path, { ...night(), source }));
    }
    await assertSucceeds(set(db.alice, path, { ...night(), startOffset: -1440, endOffset: 1440 }));
    await assertSucceeds(set(db.alice, path, { ...night(), minutesAsleep: 0 }));
    await assertSucceeds(update(db.alice, path, { mood: 2 }));
    await assertSucceeds(set(db.guest, 'users/guest/nights/2026-12-06', night()));
  });

  test('... plus every optional field: allow', async () => {
    await assertSucceeds(set(db.alice, path, full()));
    const { window, rangAt, ...alarm } = full().alarm;
    const { meanNoise, ...sounds } = full().sounds;
    await assertSucceeds(set(db.alice, path, { ...full(), alarm, sounds }));
    for (const mood of [1, 5]) {
      await assertSucceeds(set(db.alice, path, { ...full(), mood }));
    }
    await assertSucceeds(set(db.alice, path, { ...full(), efficiency: 1, note: 'x'.repeat(2000) }));
    // Counted in UTF-16 units, as the app's Night.maxNote.
    await assertSucceeds(set(db.alice, path, { ...full(), note: '😴'.repeat(1000) }));
    await assertSucceeds(set(db.alice, path, { ...full(), soundsPlayed: [] }));
    await assertSucceeds(
      set(db.alice, path, { ...full(), soundsPlayed: [...Array(8).keys()].map(played) }),
    );
  });

  test('create/update a tombstone: allow', async () => {
    await seed(env, { [path]: full() });
    await assertSucceeds(set(db.alice, path, tombstone()));
    await assertSucceeds(set(db.alice, path, night()));
  });

  test('a field missing or any other field: deny', async () => {
    for (const key of Object.keys(night())) {
      await assertFails(set(db.alice, path, without(night(), key)));
    }
    await assertFails(set(db.alice, path, { ...night(), reportSeen: true }));
    await assertFails(set(db.alice, path, { ...night(), vitals: {} }));
    for (const key of Object.keys(tombstone())) {
      if (key === 'deleted') continue;
      await assertFails(set(db.alice, path, without(tombstone(), key)));
    }
    await assertFails(set(db.alice, path, { ...tombstone(), minutesAsleep: 0 }));
    await assertFails(set(db.alice, path, { ...night(), score: { ...night().score, extra: 1 } }));
    await assertFails(set(db.alice, path, { ...full(), alarm: { snoozes: 0 } }));
    await assertFails(set(db.alice, path, { ...full(), alarm: { ...full().alarm, ringing: true } }));
    await assertFails(set(db.alice, path, { ...full(), sounds: { coughs: 1, talking: 0 } }));
  });

  test('a value out of its range or of another type; another day form, source or tag: deny', async () => {
    for (const day of ['2026-12-6', '20261206', '2026-12-06x']) {
      await assertFails(set(db.alice, `${nights}/${day}`, night()));
    }
    for (const bad of [
      { source: 'pillow' },
      { start: '2026-12-05T23:00:00Z' },
      { updatedAt: 1764983550000 },
      { startOffset: 1441 },
      { endOffset: 1.5 },
      { minutesAsleep: -1 },
      { minutesAsleep: 1441 },
      { latency: '15' },
      { awakenings: -1 },
      { efficiency: 1.1 },
      { timeline: 'none' },
      { score: { ...night().score, total: 101 } },
      { score: { ...night().score, partial: 'true' } },
      { score: 100 },
      { scoreVersion: 0 },
      { edited: 'false' },
      { mood: 0 },
      { mood: 6 },
      { note: 'x'.repeat(2001) },
      { note: '😴'.repeat(1001) },
      { sourceName: 7 },
      { sunrise: '07:39' },
      { civilDawn: '07:03' },
      { civilDusk: 1 },
      { tags: ['coffee'] },
      { tags: 'stress' },
      { alarm: { at: at('2026-12-06T07:00:00Z'), snoozes: -1 } },
      { sounds: { snoringMinutes: 3, coughs: -2, talking: 1 } },
      { soundsPlayed: 'all night' },
      { soundsPlayed: [...Array(9).keys()].map(played) },
      { deleted: 'false' },
    ]) {
      await assertFails(set(db.alice, path, { ...night(), ...bad }));
    }
    await assertFails(set(db.alice, path, { ...tombstone(), source: 'pillow' }));
  });

  test('delete (a deleted night keeps its tombstone): deny', async () => {
    await seed(env, { [path]: night() });
    await assertFails(del(db.alice, path));
  });

  test("any request for another user's nights, or signed out: deny", async () => {
    await seed(env, { [path]: night() });
    for (const client of [db.bob, db.guest, db.signedOut]) {
      await assertFails(get(client, path));
      await assertFails(list(client, nights));
      await assertFails(set(client, path, night()));
      await assertFails(del(client, path));
    }
  });
});

describe('users/{uid}/settings/{group}', () => {
  const settings = 'users/alice/settings';
  const path = `${settings}/alarm`;
  const setting = { value: '{"snooze":5,"window":30}' };

  test('read or list own settings: allow', async () => {
    await seed(env, { [path]: setting });
    await assertSucceeds(get(db.alice, path));
    await assertSucceeds(list(db.alice, settings));
  });

  test('create/update: a synced group, value a string of at most 4000: allow', async () => {
    for (const group of ['targets', 'alarm', 'sounds', 'reminder', 'haptics']) {
      await assertSucceeds(set(db.alice, `${settings}/${group}`, setting));
    }
    await assertSucceeds(set(db.alice, path, { value: 'x'.repeat(4000) }));
    await assertSucceeds(set(db.guest, 'users/guest/settings/alarm', setting));
  });

  test('another group; value missing, not a string or too long; any other field: deny', async () => {
    for (const group of ['microphone', 'health', 'onboarding', 'sun', 'tonightTags']) {
      await assertFails(set(db.alice, `${settings}/${group}`, setting));
    }
    for (const bad of [
      {},
      { value: 5 },
      { value: { snooze: 5 } },
      { value: 'x'.repeat(4001) },
      { ...setting, updatedAt: at('2026-12-06T09:00:00Z') },
    ]) {
      await assertFails(set(db.alice, path, bad));
    }
  });

  const mixPath = `${settings}/soundscape`;
  const layer = (i) => ({ id: `layer_${i}`, volume: 0.5 });
  const mix = () => ({
    theme: 'rainy_cabin',
    layers: [{ id: 'rain', volume: 1 }, { id: 'thunder', volume: 0.1, frequency: 3 }],
    timerMinutes: 45,
  });

  const mixId = 'Ab3dEf6hIj9lMn2pQr5t';

  test('create/update: soundscape, any of the mix, the named mix it is and the timer: allow', async () => {
    await assertSucceeds(set(db.alice, mixPath, mix()));
    await assertSucceeds(set(db.alice, mixPath, { ...mix(), named: mixId }));
    await assertSucceeds(set(db.alice, mixPath, { timerMinutes: 0 }));
    await assertSucceeds(set(db.alice, mixPath, { timerMinutes: null }));
    const { timerMinutes, ...mixOnly } = mix();
    await assertSucceeds(set(db.alice, mixPath, mixOnly));
    await assertSucceeds(set(db.alice, mixPath, { ...mix(), layers: [] }));
    await assertSucceeds(
      set(db.alice, mixPath, { ...mix(), layers: [...Array(9).keys()].map(layer) }),
    );
    for (const frequency of [1, 5]) {
      await assertSucceeds(
        set(db.alice, mixPath, { ...mix(), layers: [{ id: 'owl', volume: 0.5, frequency }] }),
      );
    }
    // The most a request checks, within rules' 1000 expressions.
    await assertSucceeds(
      set(db.alice, mixPath, {
        theme: 'night_garden',
        layers: [...Array(9).keys()].map((i) => ({ id: `garden_${i}`, volume: 0.35, frequency: 5 })),
        named: mixId,
        timerMinutes: 45,
      }),
    );
  });

  test('soundscape: half a mix, named without it, a value of another type or out of its range (a frequency too), 10 layers: deny', async () => {
    const { layers, ...themeOnly } = mix();
    const { theme, ...layersOnly } = mix();
    const { timerMinutes: _, ...mine } = mix();
    for (const bad of [
      { myMix: mine },
      { ...mix(), myMix: mine },
      { named: mixId },
      { timerMinutes: 45, named: mixId },
      { ...mix(), named: 'short' },
      { ...mix(), named: 7 },
      {},
      themeOnly,
      layersOnly,
      { value: '{"theme":"storm"}' },
      { ...mix(), volume: 1 },
      { ...mix(), theme: '' },
      { ...mix(), theme: 'x'.repeat(65) },
      { ...mix(), theme: 7 },
      { ...mix(), layers: 'rain' },
      { ...mix(), layers: [{ id: 'rain' }] },
      { ...mix(), layers: [{ id: 'rain', volume: 1.5 }] },
      { ...mix(), layers: [{ id: 'rain', volume: -0.1 }] },
      { ...mix(), layers: [{ id: 'rain', volume: '1' }] },
      { ...mix(), layers: [{ id: '', volume: 1 }] },
      { ...mix(), layers: [{ id: 'rain', volume: 1, pan: 0 }] },
      { ...mix(), layers: [{ id: 'owl', volume: 1, frequency: 0 }] },
      { ...mix(), layers: [{ id: 'owl', volume: 1, frequency: 6 }] },
      { ...mix(), layers: [{ id: 'owl', volume: 1, frequency: 2.5 }] },
      { ...mix(), layers: [{ id: 'owl', volume: 1, frequency: '3' }] },
      { ...mix(), layers: [...Array(8).keys()].map(layer).concat(['rain']) },
      { ...mix(), layers: [...Array(10).keys()].map(layer) },
      { ...mix(), timerMinutes: 1441 },
      { ...mix(), timerMinutes: 7.5 },
      { ...mix(), timerMinutes: '45' },
    ]) {
      await assertFails(set(db.alice, mixPath, bad));
    }
    await assertFails(set(db.alice, path, mix()));
  });

  test('delete: deny', async () => {
    await seed(env, { [path]: setting });
    await assertFails(del(db.alice, path));
  });

  test("any request for another user's settings, or signed out: deny", async () => {
    await seed(env, { [path]: setting });
    for (const client of [db.bob, db.guest, db.signedOut]) {
      await assertFails(get(client, path));
      await assertFails(list(client, settings));
      await assertFails(set(client, path, setting));
      await assertFails(del(client, path));
    }
  });
});

describe('users/{uid}/mixes/{id}', () => {
  const mixes = 'users/alice/mixes';
  const id = 'Ab3dEf6hIj9lMn2pQr5t';
  const path = `${mixes}/${id}`;
  const layer = (i) => ({ id: `layer_${i}`, volume: 0.5 });
  const named = () => ({
    name: 'Rain and owls',
    theme: 'rainy_cabin',
    layers: [{ id: 'rain', volume: 1 }, { id: 'owl', volume: 0.1, frequency: 3 }],
    createdAt: at('2026-12-20T21:00:00Z'),
  });

  test('read or list own mixes: allow', async () => {
    await seed(env, { [path]: named() });
    await assertSucceeds(get(db.alice, path));
    await assertSucceeds(list(db.alice, mixes));
  });

  test('create/update: id 20 letters or digits; name a string of 1-100, theme and layers as the soundscape\'s, createdAt a timestamp, nothing else: allow', async () => {
    await assertSucceeds(set(db.alice, path, named()));
    await assertSucceeds(set(db.alice, path, { ...named(), name: 'R' }));
    await assertSucceeds(set(db.alice, path, { ...named(), name: 'x'.repeat(100) }));
    await assertSucceeds(set(db.alice, path, { ...named(), layers: [] }));
    await assertSucceeds(
      set(db.alice, path, {
        ...named(),
        layers: [...Array(9).keys()].map((i) => ({ id: `garden_${i}`, volume: 0.35, frequency: 5 })),
      }),
    );
    await assertSucceeds(set(db.guest, `users/guest/mixes/${id}`, named()));
  });

  test('delete own mix: allow', async () => {
    await seed(env, { [path]: named() });
    await assertSucceeds(del(db.alice, path));
  });

  test('a field missing or another field; a value of another type or out of its range; 10 layers or more; another id: deny', async () => {
    for (const bad of [
      without(named(), 'name'),
      without(named(), 'theme'),
      without(named(), 'layers'),
      without(named(), 'createdAt'),
      { ...named(), timerMinutes: 45 },
      { ...named(), name: '' },
      { ...named(), name: 'x'.repeat(101) },
      { ...named(), name: 7 },
      { ...named(), theme: '' },
      { ...named(), layers: [{ id: 'rain', volume: 2 }] },
      { ...named(), layers: [{ id: 'owl', volume: 1, frequency: 9 }] },
      { ...named(), layers: [...Array(10).keys()].map(layer) },
      { ...named(), createdAt: '2026-12-20' },
    ]) {
      await assertFails(set(db.alice, path, bad));
    }
    for (const other of ['short', 'Ab3dEf6hIj9lMn2pQr5t_', 'Ab3dEf6hIj9lMn2pQr-t']) {
      await assertFails(set(db.alice, `${mixes}/${other}`, named()));
    }
  });

  test("any request for another user's mixes, or signed out: deny", async () => {
    await seed(env, { [path]: named() });
    for (const client of [db.bob, db.guest, db.signedOut]) {
      await assertFails(get(client, path));
      await assertFails(list(client, mixes));
      await assertFails(set(client, path, named()));
      await assertFails(del(client, path));
    }
  });
});

describe('users/{uid}/nights/{day}/sounds/{id}', () => {
  const sounds = 'users/alice/nights/2026-12-06/sounds';
  const path = `${sounds}/e000`;
  const sound = () => ({
    at: at('2026-12-06T01:12:30Z'),
    kind: 'snoring',
    seconds: 11.5,
    peak: -31.2,
    deleted: false,
  });

  test('read or list own events: allow', async () => {
    await seed(env, { [path]: sound() });
    await assertSucceeds(get(db.alice, path));
    await assertSucceeds(list(db.alice, sounds));
  });

  test('create/update: day yyyy-mm-dd, id e and 3-5 digits; valid fields: allow', async () => {
    for (const id of ['e000', 'e999', 'e1000', 'e99999']) {
      await assertSucceeds(set(db.alice, `${sounds}/${id}`, sound()));
    }
    for (const kind of ['cough', 'speech', 'noise']) {
      await assertSucceeds(set(db.alice, path, { ...sound(), kind }));
    }
    await assertSucceeds(set(db.alice, path, { ...sound(), seconds: 60, peak: 0 }));
    await assertSucceeds(set(db.alice, path, { ...sound(), seconds: 0.2, peak: -90 }));
    // A deleted clip's tombstone.
    await assertSucceeds(set(db.alice, path, { ...sound(), deleted: true }));
    await assertSucceeds(update(db.alice, path, { deleted: false }));
    await assertSucceeds(set(db.guest, 'users/guest/nights/2026-12-06/sounds/e000', sound()));
  });

  test('model (a string of 1-64 characters) and label (snoring, cough, speech or noise), each optional: allow', async () => {
    await assertSucceeds(set(db.alice, path, { ...sound(), model: 'apple-sound-v1' }));
    await assertSucceeds(set(db.alice, path, { ...sound(), model: 'm'.repeat(64) }));
    for (const label of ['snoring', 'cough', 'speech', 'noise']) {
      await assertSucceeds(set(db.alice, path, { ...sound(), model: 'gn-2', label }));
    }
    await assertSucceeds(set(db.alice, path, { ...sound(), label: 'cough' }));
  });

  test('a model of another type or length, or another label: deny', async () => {
    for (const bad of [
      { model: '' },
      { model: 'm'.repeat(65) },
      { model: 2 },
      { model: null },
      { label: 'music' },
      { label: 'Snoring' },
      { label: null },
    ]) {
      await assertFails(set(db.alice, path, { ...sound(), ...bad }));
    }
  });

  test('a field missing or any other field: deny', async () => {
    for (const key of Object.keys(sound())) {
      await assertFails(set(db.alice, path, without(sound(), key)));
    }
    await assertFails(set(db.alice, path, { ...sound(), clip: 'night-e000.m4a' }));
  });

  test('another day or id form, kind, or a value of another type: deny', async () => {
    for (const day of ['2026-12-6', '20261206', '2026-12-06x']) {
      await assertFails(set(db.alice, `users/alice/nights/${day}/sounds/e000`, sound()));
    }
    for (const id of ['e00', 'e100000', 'E000', 'x000', 'e00a', '000']) {
      await assertFails(set(db.alice, `${sounds}/${id}`, sound()));
    }
    for (const bad of [
      { kind: 'music' },
      { kind: 'Snoring' },
      { at: '2026-12-06T01:12:30Z' },
      { at: 1764983550000 },
      { seconds: '11.5' },
      { peak: '-31.2' },
      { peak: null },
      { deleted: 'false' },
      { deleted: 0 },
    ]) {
      await assertFails(set(db.alice, path, { ...sound(), ...bad }));
    }
  });

  test('seconds 0 or under, or over 60: deny', async () => {
    for (const seconds of [0, -1, 60.01, 61]) {
      await assertFails(set(db.alice, path, { ...sound(), seconds }));
    }
  });

  test('delete (a deleted clip keeps its event as a tombstone): deny', async () => {
    await seed(env, { [path]: sound() });
    await assertFails(del(db.alice, path));
  });

  test("any request for another user's events, or signed out: deny", async () => {
    await seed(env, { [path]: sound() });
    for (const client of [db.bob, db.guest, db.signedOut]) {
      await assertFails(get(client, path));
      await assertFails(list(client, sounds));
      await assertFails(set(client, path, sound()));
      await assertFails(del(client, path));
    }
  });
});

describe('users/{uid}/devices/{installId}', () => {
  const id = '0123456789abcdef0123456789abcdef';
  const path = `users/alice/devices/${id}`;
  const device = () => ({
    model: 'iPhone17,1',
    platform: 'ios',
    osVersion: '27.0',
    appVersion: '1.0.0+1',
    lastSeenAt: serverTimestamp(),
  });

  test('create/update: id 32 lowercase hex; model, osVersion, appVersion strings of at most 100; platform ios or android; lastSeenAt the server time: allow', async () => {
    await assertSucceeds(set(db.alice, path, device()));
    await assertSucceeds(set(db.alice, path, { ...device(), platform: 'android' }));
    await assertSucceeds(update(db.alice, path, { appVersion: '1.0.1+2', lastSeenAt: serverTimestamp() }));
    await assertSucceeds(set(db.guest, `users/guest/devices/${id}`, device()));
  });

  test('... plus pushToken, a string of 1-4096: allow', async () => {
    await assertSucceeds(set(db.alice, path, { ...device(), pushToken: 'fcm-token:abc123' }));
    await assertSucceeds(set(db.alice, path, { ...device(), pushToken: 'x'.repeat(4096) }));
  });

  test('a field missing (pushToken excepted) or any other field; any other id, platform or type; pushToken empty or too long; lastSeenAt not the server time: deny', async () => {
    for (const badId of [id.toUpperCase(), id.slice(1), `${id}0`, 'install-1']) {
      await assertFails(set(db.alice, `users/alice/devices/${badId}`, device()));
    }
    for (const bad of [
      without(device(), 'model'),
      without(device(), 'platform'),
      without(device(), 'osVersion'),
      without(device(), 'appVersion'),
      without(device(), 'lastSeenAt'),
      { ...device(), platform: 'web' },
      { ...device(), model: 'x'.repeat(101) },
      { ...device(), osVersion: 27 },
      { ...device(), pushToken: '' },
      { ...device(), pushToken: 'x'.repeat(4097) },
      { ...device(), lastSeenAt: Timestamp.now() },
      { ...device(), locale: 'en_US' },
    ]) {
      await assertFails(set(db.alice, path, bad));
    }
  });

  test("read, list or delete of the owner's own devices: deny", async () => {
    await seed(env, { [path]: { ...device(), lastSeenAt: Timestamp.now() } });
    await assertFails(get(db.alice, path));
    await assertFails(list(db.alice, 'users/alice/devices'));
    await assertFails(del(db.alice, path));
  });

  test('admin: read, list: allow', async () => {
    await seed(env, { [path]: { ...device(), lastSeenAt: Timestamp.now() } });
    await assertSucceeds(get(db.admin, path));
    await assertSucceeds(list(db.admin, 'users/alice/devices'));
  });

  test('admin: create, update, delete: deny', async () => {
    await assertFails(set(db.admin, path, device()));
    await seed(env, { [path]: { ...device(), lastSeenAt: Timestamp.now() } });
    await assertFails(update(db.admin, path, { appVersion: '9' }));
    await assertFails(del(db.admin, path));
  });

  test("any request for another user's devices, or signed out: deny", async () => {
    await seed(env, { [path]: { ...device(), lastSeenAt: Timestamp.now() } });
    for (const client of [db.bob, db.guest, db.signedOut]) {
      await assertFails(get(client, path));
      await assertFails(set(client, path, device()));
    }
  });
});

describe('anything else', () => {
  test('anyone: read deny, write deny', async () => {
    const docs = {
      'users/alice/vitals/2026-12-06': { lowestHeartRate: 52 },
      'users/alice/nights/2026-12-06/epochs/0': { level: -40 },
      'nights/2026-12-06': { score: 80 },
    };
    await seed(env, docs);
    for (const [path, data] of Object.entries(docs)) {
      for (const client of [db.alice, db.signedOut]) {
        await assertFails(get(client, path));
        await assertFails(set(client, path, data));
        await assertFails(del(client, path));
      }
    }
  });
});

describe('dashboard/{id}', () => {
  const path = 'dashboard/d7';

  test('admin claim: read allow, write deny', async () => {
    await seed(env, { [path]: { status: 'ok' } });
    await assertSucceeds(get(db.admin, path));
    await assertSucceeds(list(db.admin, 'dashboard'));
    await assertFails(set(db.admin, path, { status: 'ok' }));
    await assertFails(del(db.admin, path));
  });

  test('anyone else: read deny, write deny', async () => {
    await seed(env, { [path]: { status: 'ok' } });
    for (const client of [db.alice, db.guest, db.signedOut]) {
      await assertFails(get(client, path));
      await assertFails(set(client, path, { status: 'ok' }));
    }
  });
});

test("anything else: anyone, admins included: deny (a user's own data stays the user's)", async () => {
  await seed(env, {
    'users/alice': { settings: { analyticsConsent: true } },
    'users/alice/nights/2026-12-06': { source: 'manual' },
    'users/alice/settings/sounds': { value: '{}' },
    'users/alice/nights/2026-12-06/sounds/e100': { kind: 'cough' },
  });
  for (const path of [
    'users/alice',
    'users/alice/nights/2026-12-06',
    'users/alice/settings/sounds',
    'users/alice/nights/2026-12-06/sounds/e100',
  ]) {
    await assertFails(get(db.admin, path));
    await assertFails(set(db.admin, path, { x: 1 }));
  }
  await assertFails(getDocs(collectionGroup(db.admin, 'sounds')));
});

describe('announcements/{id}', () => {
  const path = 'announcements/a1';
  const announcement = { title: 'New sounds', status: 'sent' };

  test('admin claim: read allow, write deny', async () => {
    await seed(env, { [path]: announcement });
    await assertSucceeds(get(db.admin, path));
    await assertSucceeds(list(db.admin, 'announcements'));
    await assertFails(set(db.admin, path, announcement));
    await assertFails(del(db.admin, path));
  });

  test('anyone else: read deny, write deny', async () => {
    await seed(env, { [path]: announcement });
    for (const client of [db.alice, db.guest, db.signedOut]) {
      await assertFails(get(client, path));
      await assertFails(set(client, path, announcement));
    }
  });
});

describe('entitlements/{uid}', () => {
  const path = 'entitlements/alice';
  const entitlement = {
    premium: true,
    expiresAt: Timestamp.fromMillis(Date.now() + 24 * 60 * 60 * 1000),
    productId: 'goodnight.premium.yearly',
  };

  test('owner: read allow, write deny', async () => {
    await seed(env, { [path]: entitlement });
    await assertSucceeds(get(db.alice, path));
    await assertFails(set(db.alice, path, entitlement));
    await assertFails(update(db.alice, path, { premium: false }));
    await assertFails(del(db.alice, path));
  });

  test('anyone else, admins included: read deny, write deny', async () => {
    await seed(env, { [path]: entitlement });
    for (const client of [db.bob, db.guest, db.admin, db.signedOut]) {
      await assertFails(get(client, path));
      await assertFails(set(client, path, entitlement));
    }
    await assertFails(list(db.admin, 'entitlements'));
  });
});

describe('revenueEvents/{id}, dashboardRevenue/{day}', () => {
  const docs = {
    'revenueEvents/e1': { type: 'INITIAL_PURCHASE', appUserId: 'alice' },
    'dashboardRevenue/2026-12-11': { revenue: 10 },
  };

  test('anyone, admins included: read deny, write deny', async () => {
    await seed(env, docs);
    for (const [path, data] of Object.entries(docs)) {
      for (const client of [db.alice, db.admin, db.signedOut]) {
        await assertFails(get(client, path));
        await assertFails(set(client, path, data));
        await assertFails(del(client, path));
      }
    }
  });
});
