import { Injectable, signal } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { environment } from '@env/environment';
import {
  AuthResponse,
  LoginRequest,
  RefreshResponse,
  User,
  ApiResponse,
} from '@crm/models';
import { normalizeAuthUser } from './auth-user.utils';

/**
 * AuthService
 * Handles JWT authentication: login, logout, refresh, profile.
 * Stores auth state in localStorage so the browser session is shared across tabs.
 * The browser session is cleared when the last open app tab/window closes.
 */
@Injectable({ providedIn: 'root' })
export class AuthService {
  private readonly TOKEN_KEY = 'crm_access_token';
  private readonly REFRESH_TOKEN_KEY = 'crm_refresh_token';
  private readonly USER_KEY = 'crm_user';
  private readonly EXPIRES_KEY = 'crm_auth_expires_at';
  private readonly TAB_IDS_KEY = 'crm_tab_ids';
  private readonly TAB_LAST_UNLOAD_KEY = 'crm_tab_last_unload';
  private readonly TAB_SELF_ID_KEY = 'crm_tab_self_id';
  private readonly TAB_GRACE_INTERVAL_MS = 1200;

  readonly currentUser = signal<User | null>(this.readUserFromStorage());

  constructor(private http: HttpClient) {
    if (typeof window !== 'undefined') {
      this.initializeBrowserSession();
      window.addEventListener('storage', (event: StorageEvent) => {
        if (event.storageArea !== localStorage) {
          return;
        }

        if ([this.TOKEN_KEY, this.USER_KEY, this.REFRESH_TOKEN_KEY, this.EXPIRES_KEY].includes(event.key ?? '')) {
          this.currentUser.set(this.readUserFromStorage());
        }
      });
    }
  }

  // ──────────────────────────────────────────────
  // API Calls
  // ──────────────────────────────────────────────

  login(credentials: LoginRequest): Observable<AuthResponse> {
    return this.http.post<AuthResponse>(`${environment.apiUrl}/login`, credentials);
  }

  logout(): Observable<ApiResponse> {
    return this.http.post<ApiResponse>(`${environment.apiUrl}/auth/logout`, {});
  }

  refresh(): Observable<RefreshResponse> {
    return this.http.post<RefreshResponse>(`${environment.apiUrl}/auth/refresh`, {
      refresh_token: this.getRefreshToken(),
    });
  }

  getProfile(): Observable<ApiResponse<User>> {
    return this.http.get<ApiResponse<User>>(`${environment.apiUrl}/auth/me`);
  }

  // ──────────────────────────────────────────────
  // Browser session handling
  // ──────────────────────────────────────────────

  private initializeBrowserSession(): void {
    this.cleanupBrowserSession();
    this.registerTab();
    window.addEventListener('beforeunload', () => this.unregisterTab());
  }

  private cleanupBrowserSession(): void {
    const tabIds = this.readTabIds();
    const lastUnload = Number(localStorage.getItem(this.TAB_LAST_UNLOAD_KEY) ?? '0');

    if (tabIds.length === 0 && lastUnload > 0 && Date.now() - lastUnload > this.TAB_GRACE_INTERVAL_MS) {
      this.clearSession();
    }
  }

  private registerTab(): void {
    let tabId = sessionStorage.getItem(this.TAB_SELF_ID_KEY);
    if (!tabId) {
      tabId = typeof crypto !== 'undefined' && typeof crypto.randomUUID === 'function'
        ? crypto.randomUUID()
        : Math.random().toString(36).slice(2);
      sessionStorage.setItem(this.TAB_SELF_ID_KEY, tabId);
    }

    const tabIds = this.readTabIds();
    if (!tabIds.includes(tabId)) {
      tabIds.push(tabId);
      localStorage.setItem(this.TAB_IDS_KEY, JSON.stringify(tabIds));
    }
  }

  private unregisterTab(): void {
    const tabId = sessionStorage.getItem(this.TAB_SELF_ID_KEY);
    if (!tabId) {
      return;
    }

    const tabIds = this.readTabIds().filter(id => id !== tabId);
    if (tabIds.length > 0) {
      localStorage.setItem(this.TAB_IDS_KEY, JSON.stringify(tabIds));
    } else {
      localStorage.removeItem(this.TAB_IDS_KEY);
      localStorage.setItem(this.TAB_LAST_UNLOAD_KEY, String(Date.now()));
    }
  }

  private readTabIds(): string[] {
    const raw = localStorage.getItem(this.TAB_IDS_KEY);
    if (!raw) {
      return [];
    }

    try {
      const parsed = JSON.parse(raw) as string[];
      return Array.isArray(parsed) ? parsed : [];
    } catch {
      return [];
    }
  }

  // ──────────────────────────────────────────────
  // Token Management
  // ──────────────────────────────────────────────

  saveToken(token: string): void {
    localStorage.setItem(this.TOKEN_KEY, token);
  }

  getToken(): string | null {
    if (this.isAccessTokenExpired()) {
      this.clearSession();
      return null;
    }

    return localStorage.getItem(this.TOKEN_KEY);
  }

  saveRefreshToken(token: string): void {
    localStorage.setItem(this.REFRESH_TOKEN_KEY, token);
  }

  getRefreshToken(): string | null {
    if (this.isAccessTokenExpired()) {
      this.clearSession();
      return null;
    }

    return localStorage.getItem(this.REFRESH_TOKEN_KEY);
  }

  removeRefreshToken(): void {
    localStorage.removeItem(this.REFRESH_TOKEN_KEY);
  }

  removeToken(): void {
    localStorage.removeItem(this.TOKEN_KEY);
    localStorage.removeItem(this.USER_KEY);
    localStorage.removeItem(this.REFRESH_TOKEN_KEY);
    localStorage.removeItem(this.EXPIRES_KEY);
    this.currentUser.set(null);
  }

  saveExpiresAt(expiresIn: number): void {
    const expiresAt = Date.now() + expiresIn * 1000;
    localStorage.setItem(this.EXPIRES_KEY, String(expiresAt));
  }

  private getExpiresAt(): number | null {
    const stored = localStorage.getItem(this.EXPIRES_KEY);
    if (!stored) {
      return null;
    }

    const parsed = Number(stored);
    return Number.isNaN(parsed) ? null : parsed;
  }

  isAccessTokenExpired(): boolean {
    const expiresAt = this.getExpiresAt();
    return expiresAt !== null && Date.now() > expiresAt;
  }

  clearSession(): void {
    this.removeToken();
  }

  saveUser(user: User): void {
    const normalizedUser = normalizeAuthUser(user as unknown as import('./auth-user.utils').AuthUserLike) as User;
    localStorage.setItem(this.USER_KEY, JSON.stringify(normalizedUser));
    this.currentUser.set(normalizedUser);
  }

  getUser(): User | null {
    if (this.isAccessTokenExpired()) {
      this.clearSession();
      return null;
    }

    return this.currentUser();
  }

  private readUserFromStorage(): User | null {
    const stored = localStorage.getItem(this.USER_KEY);
    if (!stored) {
      return null;
    }

    try {
      const parsed = JSON.parse(stored);
      return normalizeAuthUser(parsed) as User | null;
    } catch {
      return null;
    }
  }

  isLoggedIn(): boolean {
    return !!this.getToken();
  }

  isAdmin(): boolean {
    return this.getUser()?.roles?.includes('admin') ?? false;
  }

  hasPermission(permission: string): boolean {
    return this.getUser()?.permissions?.includes(permission) ?? false;
  }
}
