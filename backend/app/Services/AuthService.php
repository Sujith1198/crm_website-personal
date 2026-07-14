<?php

namespace App\Services;

use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

class AuthService
{
    public function login(string $email, string $password): array
    {
        $user = User::where('email', $email)->first();

        if (! $user || ! Hash::check($password, $user->password)) {
            throw new \RuntimeException('Invalid credentials', 401);
        }

        if ($user->status !== 'active') {
            throw new \RuntimeException('Account is inactive', 403);
        }

        $token = $user->createToken('crm-token')->plainTextToken;
        $refreshToken = Str::random(64);
        $user->forceFill(['refresh_token' => hash('sha256', $refreshToken)])->save();

        return [
            'token' => $token,
            'refresh_token' => $refreshToken,
            'user' => $this->buildAuthUserPayload($user),
        ];
    }

    public function refresh(string $refreshToken): array
    {
        $user = User::where('refresh_token', hash('sha256', $refreshToken))->first();

        if (! $user) {
            throw new \RuntimeException('Invalid refresh token', 401);
        }

        if ($user->status !== 'active') {
            throw new \RuntimeException('Account is inactive', 403);
        }

        $token = $user->createToken('crm-token')->plainTextToken;
        $nextRefreshToken = Str::random(64);
        $user->forceFill(['refresh_token' => hash('sha256', $nextRefreshToken)])->save();

        return [
            'token' => $token,
            'refresh_token' => $nextRefreshToken,
            'user' => $this->buildAuthUserPayload($user),
        ];
    }

    public function buildAuthUserPayload(User $user): array
    {
        return [
            'id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'phone' => $user->phone,
            'avatar' => $user->avatar,
            'avatar_url' => $user->avatar_url,
            'status' => $user->status,
            'timezone' => $user->timezone,
            'last_login_at' => $user->last_login_at?->toDateTimeString(),
            'last_login_ip' => $user->last_login_ip,
            'created_at' => $user->created_at?->toDateTimeString(),
            'updated_at' => $user->updated_at?->toDateTimeString(),
            'role' => $user->role?->slug,
            'roles' => $user->roles,
            'permissions' => $user->permissions,
        ];
    }

    public function logout(User $user): void
    {
        $user->tokens()->delete();
        $user->forceFill(['refresh_token' => null])->save();
    }
}
