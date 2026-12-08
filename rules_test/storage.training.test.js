// One test per row of the "Expected results" table in
// ../storage.training.rules. The emulator cannot age a file, so the
// manifest's closing after 7 days is not tested here.
import { after, before, beforeEach, test } from 'node:test';
import { assertFails, assertSucceeds } from '@firebase/rules-unit-testing';
import { deleteObject, getMetadata, ref, uploadBytes } from 'firebase/storage';
import { bytes, clients, initEnv, seedFiles } from './helpers.js';

let env;
let storage;

before(async () => {
  env = await initEnv('storage', 'storage.training');
  storage = clients(env, 'storage');
});
beforeEach(() => env.clearStorage());
after(() => env.cleanup());

const MB = 1024 * 1024;
const night = 'training/alice/2026-12-06';
const segments = `${night}/segments.zip`;
const manifest = `${night}/night.json.gz`;
const zip = 'application/zip';
const gz = 'application/gzip';

const read = (client, path) => getMetadata(ref(client, path));
const remove = (client, path) => deleteObject(ref(client, path));
const upload = (client, path, contentType, size = 1024) =>
  uploadBytes(ref(client, path), bytes(size), { contentType });

test('create as `uid` (guests included): day yyyy-mm-dd, and segments.zip as application/zip under 1 GB, or night.json.gz as application/gzip under 10 MB: allow', async () => {
  await assertSucceeds(upload(storage.alice, segments, zip));
  await assertSucceeds(upload(storage.alice, manifest, gz, 10 * MB - 1));
  await assertSucceeds(upload(storage.guest, 'training/guest/2026-12-06/segments.zip', zip));
});

test('update night.json.gz as `uid`, as above, within 7 days of its creation: allow', async () => {
  await seedFiles(env, [manifest], gz);
  await assertSucceeds(upload(storage.alice, manifest, gz));
});

test('update segments.zip; night.json.gz after 7 days: deny', async () => {
  await seedFiles(env, [segments], zip);
  await assertFails(upload(storage.alice, segments, zip));
});

test('another day form, file name, type or size: deny', async () => {
  for (const day of ['2026-12-6', '20261206', 'day']) {
    await assertFails(upload(storage.alice, `training/alice/${day}/segments.zip`, zip));
  }
  for (const file of ['segments.tar', 'night.json', 'clip.m4a']) {
    await assertFails(upload(storage.alice, `${night}/${file}`, zip));
  }
  await assertFails(upload(storage.alice, segments, gz));
  await assertFails(upload(storage.alice, manifest, zip));
  await assertFails(upload(storage.alice, manifest, gz, 10 * MB));
  await seedFiles(env, [manifest], gz);
  await assertFails(upload(storage.alice, manifest, 'application/json'));
});

test('read or delete, by anyone: deny', async () => {
  await seedFiles(env, [segments, manifest], zip);
  for (const client of [storage.alice, storage.bob, storage.signedOut]) {
    for (const path of [segments, manifest]) {
      await assertFails(read(client, path));
      await assertFails(remove(client, path));
    }
  }
});

test('any request by anyone else, or signed out: deny', async () => {
  for (const client of [storage.bob, storage.guest, storage.signedOut]) {
    await assertFails(upload(client, segments, zip));
    await assertFails(upload(client, manifest, gz));
  }
});

test('any other path: deny', async () => {
  for (const path of [
    'training/alice/segments.zip',
    'training/alice/2026-12-06/x/segments.zip',
    'users/alice/clips/2026-12-06/e000',
    'alice/2026-12-06/segments.zip',
  ]) {
    await assertFails(upload(storage.alice, path, zip));
  }
});
