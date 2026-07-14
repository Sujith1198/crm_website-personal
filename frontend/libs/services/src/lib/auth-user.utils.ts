export interface AuthUserLike {
  id?: number;
  name?: string;
  email?: string;
  role?: string | null;
  roles?: string[] | null;
  permissions?: string[] | null;
  [key: string]: unknown;
}

export function normalizeAuthUser(user: AuthUserLike | null | undefined) {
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
