"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.normalizeAuthUser = normalizeAuthUser;
function normalizeAuthUser(user) {
    if (!user) {
        return null;
    }
    const roles = Array.isArray(user.roles) && user.roles.length > 0
        ? user.roles.filter(Boolean)
        : user.role
            ? [String(user.role)]
            : [];
    const permissions = Array.isArray(user.permissions) && user.permissions.length > 0
        ? user.permissions.filter(Boolean).map(String)
        : [];
    return {
        ...user,
        roles,
        permissions,
    };
}
