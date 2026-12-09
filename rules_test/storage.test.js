// One test per row of the "Expected results" table in ../storage.rules.
import { after, before, beforeEach, test } from 'node:test';
import { assertFails, assertSucceeds } from '@firebase/rules-unit-testing';
import { deleteObject, getMetadata, ref, uploadBytes } from 'firebase/storage';
import { bytes, clients, initEnv, seedFiles } from './helpers.js';

let env;
let storage;

before(async () => {
  env = await initEnv('storage');
  storage = clients(env, 'storage');
});
beforeEach(() => env.clearStorage());
after(() => env.cleanup());

const MB = 1024 * 1024;
const clip = 'users/alice/clips/2026-12-06/e000';

const read = (client, path) => getMetadata(ref(client, path));
const remove = (client, path) => deleteObject(ref(client, path));
const upload = (client, path, { size = 1024, contentType = 'audio/mp4' } = {}) =>
  uploadBytes(ref(client, path), bytes(size), { contentType });

test('read, delete as the signed-in user `uid` (guests included): allow', async () => {
  const guestClip = 'users/guest/clips/2026-12-06/e001';
  await seedFiles(env, [clip, guestClip]);
  await assertSucceeds(read(storage.alice, clip));
  await assertSucceeds(remove(storage.alice, clip));
  await assertSucceeds(read(storage.guest, guestClip));
  await assertSucceeds(remove(storage.guest, guestClip));
});

test('create/update as `uid`: day yyyy-mm-dd, id e and 3-5 digits, contentType audio/mp4, under 2 MB: allow', async () => {
  for (const id of ['e000', 'e999', 'e1000', 'e99999']) {
    await assertSucceeds(upload(storage.alice, `users/alice/clips/2026-12-06/${id}`));
  }
  await assertSucceeds(upload(storage.alice, clip, { size: 2 * MB - 1 }));
  await seedFiles(env, [clip]);
  await assertSucceeds(upload(storage.alice, clip));
  await assertSucceeds(upload(storage.guest, 'users/guest/clips/2026-12-06/e000'));
});

test('another day or id form, another type, 2 MB or more: deny', async () => {
  for (const day of ['2026-12-6', '20261206', '2026-12-06x', 'day']) {
    await assertFails(upload(storage.alice, `users/alice/clips/${day}/e000`));
  }
  for (const id of ['e00', 'e100000', 'E000', 'x000', 'e00a', 'e000.m4a', '000']) {
    await assertFails(upload(storage.alice, `users/alice/clips/2026-12-06/${id}`));
  }
  for (const contentType of ['audio/mpeg', 'audio/aac', 'video/mp4', 'application/octet-stream']) {
    await assertFails(upload(storage.alice, clip, { contentType }));
  }
  await assertFails(upload(storage.alice, clip, { size: 2 * MB }));
  await seedFiles(env, [clip]);
  await assertFails(upload(storage.alice, clip, { contentType: 'audio/mpeg' }));
  await assertFails(upload(storage.alice, clip, { size: 2 * MB }));
});

test('any request by anyone else, or signed out: deny', async () => {
  await seedFiles(env, [clip]);
  for (const client of [storage.bob, storage.guest, storage.signedOut]) {
    await assertFails(read(client, clip));
    await assertFails(upload(client, clip));
    await assertFails(upload(client, 'users/alice/clips/2026-12-07/e000'));
    await assertFails(remove(client, clip));
  }
});

const model = 'models/gn-sound-2.mlmodel';

test('read as any signed-in user (guests included): allow', async () => {
  await seedFiles(env, [model]);
  await assertSucceeds(read(storage.alice, model));
  await assertSucceeds(read(storage.guest, model));
});

test('read signed out; create, update or delete by anyone: deny', async () => {
  await assertFails(upload(storage.alice, 'models/new.mlmodel', { contentType: 'application/octet-stream' }));
  await seedFiles(env, [model]);
  await assertFails(read(storage.signedOut, model));
  for (const client of [storage.alice, storage.guest, storage.signedOut]) {
    await assertFails(upload(client, model, { contentType: 'application/octet-stream' }));
    await assertFails(remove(client, model));
  }
});

const sounds = ['sounds/catalog.json', 'sounds/roof_rain/roof_rain_1.3f9a2c.ogg', 'sounds/scenes/snow.1a2b3c.png'];

test('sounds: read as any signed-in user (guests included): allow', async () => {
  await seedFiles(env, sounds);
  for (const path of sounds) {
    await assertSucceeds(read(storage.alice, path));
    await assertSucceeds(read(storage.guest, path));
  }
});

test('sounds: read signed out; create, update or delete by anyone: deny', async () => {
  await assertFails(upload(storage.alice, 'sounds/new.ogg', { contentType: 'audio/ogg' }));
  await seedFiles(env, sounds);
  for (const path of sounds) {
    await assertFails(read(storage.signedOut, path));
    for (const client of [storage.alice, storage.guest, storage.signedOut]) {
      await assertFails(upload(client, path, { contentType: 'audio/ogg' }));
      await assertFails(remove(client, path));
    }
  }
});

test('any other path: deny', async () => {
  const paths = [
    'users/alice/clip',
    'users/alice/clips/e000',
    'users/alice/clips/2026-12-06/e000/x',
    'users/alice/logs/night.jsonl',
    'clips/2026-12-06/e000',
    'models/sounds/gn-sound-2.mlmodel',
    'sound/catalog.json',
  ];
  await seedFiles(env, paths);
  for (const path of paths) {
    await assertFails(read(storage.alice, path));
    await assertFails(upload(storage.alice, path));
    await assertFails(remove(storage.alice, path));
  }
});
