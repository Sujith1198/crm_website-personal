<?php

namespace App\Http\Controllers;

use App\Models\FacebookPage;
use App\Models\InstagramAccount;
use App\Models\SocialAccount;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;

class InstagramController extends Controller
{
    public function login()
    {
        return response()->json(['message' => 'Instagram OAuth flow placeholder']);
    }

    public function callback(Request $request)
    {
        return response()->json(['message' => 'Instagram callback placeholder', 'query' => $request->all()]);
    }

    public function accounts(Request $request)
    {
        $user = $request->user();

        $accounts = InstagramAccount::with('socialAccount')
            ->where('user_id', $user->id)
            ->get()
            ->map(function (InstagramAccount $account) {
                $socialAccount = $account->socialAccount;
                $expiresAt = $socialAccount?->expires_at;

                return [
                    'id' => $account->id,
                    'platform' => 'instagram',
                    'account_name' => $account->name ?? $account->username,
                    'page_id' => null,
                    'page_name' => $account->username,
                    'account_id' => $account->account_id,
                    'profile_picture_url' => $account->metadata['profile_picture_url'] ?? null,
                    'followers_count' => isset($account->metadata['followers_count']) ? (int) $account->metadata['followers_count'] : 0,
                    'auto_refresh_token' => ! empty($socialAccount?->refresh_token),
                    'is_active' => (bool) $account->is_active,
                    'token_expires_at' => $expiresAt?->toIso8601String(),
                    'token_expired' => $expiresAt ? Carbon::now()->greaterThan($expiresAt) : false,
                    'token_expiring_soon' => $expiresAt ? Carbon::now()->diffInDays($expiresAt, false) <= 3 && Carbon::now()->lessThan($expiresAt) : false,
                    'last_synced_at' => $account->metadata['last_synced_at'] ?? $account->updated_at?->toIso8601String(),
                    'metadata' => $account->metadata,
                    'created_at' => $account->created_at?->toIso8601String(),
                ];
            });

        return response()->json(['success' => true, 'data' => $accounts]);
    }

    public function connect(Request $request)
    {
        $request->validate([
            'facebook_account_id' => ['required', 'integer'],
        ]);

        $user = $request->user();
        $facebookPage = FacebookPage::where('id', $request->facebook_account_id)
            ->where('user_id', $user->id)
            ->first();

        if (! $facebookPage) {
            return response()->json(['success' => false, 'message' => 'Facebook page not found'], 404);
        }

        $providerUserId = sprintf('insta_%s', $facebookPage->page_id);
        $socialAccount = SocialAccount::firstOrCreate(
            ['user_id' => $user->id, 'provider' => 'instagram', 'provider_user_id' => $providerUserId],
            [
                'name' => 'Instagram for ' . ($facebookPage->name ?? 'Facebook Page'),
                'username' => 'insta_' . $facebookPage->page_id,
                'access_token' => null,
                'refresh_token' => null,
                'expires_at' => Carbon::now()->addDays(30),
                'status' => 'connected',
                'metadata' => ['connected_to_facebook_page_id' => $facebookPage->page_id],
            ]
        );

        $instagramAccount = InstagramAccount::firstOrCreate(
            ['user_id' => $user->id, 'account_id' => $providerUserId],
            [
                'social_account_id' => $socialAccount->id,
                'username' => $socialAccount->username,
                'name' => $socialAccount->name,
                'is_active' => true,
                'metadata' => ['synced_from_facebook_page_id' => $facebookPage->page_id],
            ]
        );

        return response()->json([
            'success' => true,
            'message' => 'Instagram account connected successfully',
            'data' => ['instagram_account_id' => $instagramAccount->id],
        ]);
    }

    public function destroy(InstagramAccount $account, Request $request)
    {
        $user = $request->user();

        if ($account->user_id !== $user->id) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $account->delete();

        return response()->json(['success' => true, 'message' => 'Instagram account disconnected']);
    }

    public function reconnect(InstagramAccount $account, Request $request)
    {
        $user = $request->user();

        if ($account->user_id !== $user->id) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $socialAccount = $account->socialAccount;

        if (! $socialAccount) {
            return response()->json(['success' => false, 'message' => 'Instagram account record is missing'], 404);
        }

        $socialAccount->expires_at = Carbon::now()->addDays(30);
        $socialAccount->status = 'connected';
        $socialAccount->save();

        return response()->json(['success' => true, 'message' => 'Instagram account reconnected successfully']);
    }

    public function post(Request $request)
    {
        return response()->json(['message' => 'Instagram post placeholder']);
    }

    public function schedule(Request $request)
    {
        return response()->json(['message' => 'Instagram schedule placeholder']);
    }

    public function analytics(Request $request)
    {
        return response()->json(['analytics' => []]);
    }
}
