"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const strict_1 = __importDefault(require("node:assert/strict"));
const auth_user_utils_1 = require("../libs/services/src/lib/auth-user.utils");
const normalizedFromRole = (0, auth_user_utils_1.normalizeAuthUser)({
    id: 1,
    name: 'Ada Lovelace',
    email: 'ada@example.com',
    role: 'admin',
});
strict_1.default.ok(normalizedFromRole);
strict_1.default.deepEqual(normalizedFromRole?.roles, ['admin']);
strict_1.default.deepEqual(normalizedFromRole?.permissions, []);
const normalizedFromRoles = (0, auth_user_utils_1.normalizeAuthUser)({
    id: 2,
    name: 'Grace Hopper',
    email: 'grace@example.com',
    roles: ['manager'],
    permissions: ['posts.view'],
});
strict_1.default.ok(normalizedFromRoles);
strict_1.default.deepEqual(normalizedFromRoles?.roles, ['manager']);
strict_1.default.deepEqual(normalizedFromRoles?.permissions, ['posts.view']);
console.log('auth-user.utils tests passed');
