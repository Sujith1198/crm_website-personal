<?php

namespace App\Http\Controllers;

use App\Models\FacebookPage;
use App\Models\SocialAccount;
use App\Models\Setting;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;

class FacebookController extends Controller
{
    public function login()
    {
        return response()->json(['message' => 'Facebook OAuth flow placeholder']);
    }

    public function callback(Request $request)
    {
        return response()->json(['message' => 'Facebook callback placeholder', 'query' => $request->all()]);
    }

    public function redirect(Request $request)
    {
        $facebookClientId = Setting::where('key', 'facebook_client_id')->value('value');
        $redirectUri = url('/api/facebook/callback');

        if (! $facebookClientId) {
            return response()->json(['success' => false, 'message' => 'Facebook OAuth configuration is missing'], 422);
        }

        $url = 'https://www.facebook.com/v16.0/dialog/oauth?' . http_build_query([
            'client_id' => $facebookClientId,
            'redirect_uri' => $redirectUri,
            'scope' => 'pages_show_list,instagram_basic,instagram_manage_insights',
            'response_type' => 'code',
        ]);

        return response()->json(['success' => true, 'data' => ['url' => $url]]);
    }

    public function accounts(Request $request)
    {
        $user = $request->user();

        $accounts = FacebookPage::with('socialAccount')
            ->where('user_id', $user->id)
            ->get()
            ->map(function (FacebookPage $page) {
                $socialAccount = $page->socialAccount;
                $expiresAt = $socialAccount?->expires_at;

                return [
                    'id' => $page->id,
                    'platform' => 'facebook',
                    'account_name' => $page->name ?? $socialAccount?->name,
                    'page_id' => $page->page_id,
                    'page_name' => null,
                    'account_id' => $socialAccount?->provider_user_id,
                    'profile_picture_url' => $page->metadata['profile_picture_url'] ?? null,
                    'followers_count' => isset($page->metadata['followers_count']) ? (int) $page->metadata['followers_count'] : 0,
                    'auto_refresh_token' => ! empty($socialAccount?->refresh_token),
                    'is_active' => (bool) $page->is_active,
                    'token_expires_at' => $expiresAt?->toIso8601String(),
                    'token_expired' => $expiresAt ? Carbon::now()->greaterThan($expiresAt) : false,
                    'token_expiring_soon' => $expiresAt ? Carbon::now()->diffInDays($expiresAt, false) <= 3 && Carbon::now()->lessThan($expiresAt) : false,
                    'last_synced_at' => $page->metadata['last_synced_at'] ?? $page->updated_at?->toIso8601String(),
                    'metadata' => $page->metadata,
                    'created_at' => $page->created_at?->toIso8601String(),
                ];
            });

        return response()->json(['success' => true, 'data' => $accounts]);
    }

    public function destroy(FacebookPage $page, Request $request)
    {
        $user = $request->user();

        if ($page->user_id !== $user->id) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $page->delete();

        return response()->json(['success' => true, 'message' => 'Facebook page disconnected']);
    }

    public function reconnect(FacebookPage $page, Request $request)
    {
        $user = $request->user();

        if ($page->user_id !== $user->id) {
            return response()->json(['success' => false, 'message' => 'Unauthorized'], 403);
        }

        $socialAccount = $page->socialAccount;

        if (! $socialAccount) {
            return response()->json(['success' => false, 'message' => 'Facebook account record is missing'], 404);
        }

        $socialAccount->expires_at = Carbon::now()->addDays(30);
        $socialAccount->status = 'connected';
        $socialAccount->save();

        return response()->json(['success' => true, 'message' => 'Facebook page reconnected successfully']);
    }

    public function pages(Request $request)
    {
        return response()->json(['pages' => []]);
    }

    public function post(Request $request)
    {
        return response()->json(['message' => 'Facebook post placeholder']);
    }

    public function schedule(Request $request)
    {
        return response()->json(['message' => 'Facebook schedule placeholder']);
    }

    public function analytics(Request $request)
    {
        return response()->json(['analytics' => []]);
    }
}
