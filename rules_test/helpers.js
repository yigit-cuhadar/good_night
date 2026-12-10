import { readFileSync } from 'node:fs';
import { initializeTestEnvironment } from '@firebase/rules-unit-testing';
import { collection, deleteDoc, doc, getDoc, getDocs, setDoc } from 'firebase/firestore';
import { ref, uploadBytes } from 'firebase/storage';

// `service` is 'firestore' or 'storage'; its rules are ../<file>.rules.
export function initEnv(service, file = service) {
  const rules = readFileSync(new URL(`../${file}.rules`, import.meta.url), 'utf8');
  return initializeTestEnvironment({
    projectId: 'demo-goodnight',
    [service]: { rules },
  });
}

// One client of `service` per caller the tables name. A context's client
// is made once: the SDK cannot point a started client at the emulator again.
export function clients(env, service) {
  return {
    signedOut: env.unauthenticatedContext()[service](),
    alice: env.authenticatedContext('alice')[service](),
    bob: env.authenticatedContext('bob')[service](),
    admin: env.authenticatedContext('admin', { admin: true })[service](),
    guest: env.authenticatedContext('guest', {
      firebase: { sign_in_provider: 'anonymous', identities: {} },
    })[service](),
  };
}

// Writes { path: data } with the rules off.
export function seed(env, docs) {
  return env.withSecurityRulesDisabled(async (context) => {
    const db = context.firestore();
    for (const [path, data] of Object.entries(docs)) {
      await setDoc(doc(db, path), data);
    }
  });
}

// Uploads a small file of `contentType` to each path with the rules off.
export function seedFiles(env, paths, contentType = 'audio/mp4') {
  return env.withSecurityRulesDisabled(async (context) => {
    const storage = context.storage();
    for (const path of paths) {
      await uploadBytes(ref(storage, path), bytes(16), { contentType });
    }
  });
}

export function bytes(size) {
  return new Uint8Array(size).fill(0xff);
}

export const get = (db, path) => getDoc(doc(db, path));
export const set = (db, path, data) => setDoc(doc(db, path), data);
export const del = (db, path) => deleteDoc(doc(db, path));
export const list = (db, path) => getDocs(collection(db, path));

export function without(data, ...keys) {
  const copy = { ...data };
  for (const key of keys) delete copy[key];
  return copy;
}
