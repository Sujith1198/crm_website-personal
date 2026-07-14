import assert from 'node:assert/strict';
import { normalizeAuthUser } from '../libs/services/src/lib/auth-user.utils';

const normalizedFromRole = normalizeAuthUser({
  id: 1,
  name: 'Ada Lovelace',
  email: 'ada@example.com',
  role: 'admin',
});

assert.ok(normalizedFromRole);
assert.deepEqual(normalizedFromRole?.roles, ['admin']);
assert.deepEqual(normalizedFromRole?.permissions, []);

const normalizedFromRoles = normalizeAuthUser({
  id: 2,
  name: 'Grace Hopper',
  email: 'grace@example.com',
  roles: ['manager'],
  permissions: ['posts.view'],
});

assert.ok(normalizedFromRoles);
assert.deepEqual(normalizedFromRoles?.roles, ['manager']);
assert.deepEqual(normalizedFromRoles?.permissions, ['posts.view']);

console.log('auth-user.utils tests passed');
