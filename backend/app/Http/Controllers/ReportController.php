<?php

namespace App\Http\Controllers;

use App\Models\Post;
use App\Models\PostAnalytics;
use App\Models\User;
use Illuminate\Http\Request;

class ReportController extends Controller
{
    public function dashboard(Request $request)
    {
        $query = Post::query();
        $user = $request->user() ?? $request->user('sanctum');

        if (! $user) {
            return response()->json(['message' => 'Unauthenticated.'], 401);
        }

        if ($user->role?->slug !== 'admin') {
            $query->where('user_id', $user->id);
        }

        $analyticsQuery = PostAnalytics::query()
            ->join('posts', 'post_analytics.post_id', '=', 'posts.id')
            ->when($user->role?->slug !== 'admin', fn ($query) => $query->where('posts.user_id', $user->id));

        $today = now()->toDateString();
        $todayAnalytics = (clone $analyticsQuery)->whereDate('analytics_date', $today);

        return response()->json([
            'success' => true,
            'data' => [
                'users' => User::count(),
                'posts' => (clone $query)->count(),
                'published_posts' => (clone $query)->where('status', 'published')->count(),
                'scheduled_posts' => (clone $query)->where('status', 'scheduled')->count(),
                'draft_posts' => (clone $query)->where('status', 'draft')->count(),
                'facebook_followers' => 0,
                'instagram_followers' => 0,
                'today_reach' => $todayAnalytics->sum('reach') ?: 0,
                'total_reach' => $analyticsQuery->sum('reach') ?: 0,
                'today_views' => $todayAnalytics->sum('views') ?: 0,
                'total_views' => $analyticsQuery->sum('views') ?: 0,
                'today_likes' => $todayAnalytics->sum('likes') ?: 0,
                'today_comments' => $todayAnalytics->sum('comments') ?: 0,
                'today_shares' => $todayAnalytics->sum('shares') ?: 0,
                'recent_posts' => (clone $query)->latest()->take(5)->get(),
                'top_posts' => (clone $query)->latest()->take(5)->get(),
            ],
        ]);
    }

    public function analytics()
    {
        $analytics = PostAnalytics::selectRaw('platform, sum(views) as views, sum(likes) as likes, sum(comments) as comments, sum(shares) as shares, sum(reach) as reach')->groupBy('platform')->get();

        return response()->json([
            'success' => true,
            'data' => $analytics,
        ]);
    }

    public function aggregated(Request $request)
    {
        $user = $request->user() ?? $request->user('sanctum');

        if (! $user) {
            return response()->json(['message' => 'Unauthenticated.'], 401);
        }

        $period = $request->query('period', 'daily');
        $format = match ($period) {
            'weekly' => '%x-W%v',
            'monthly' => '%Y-%m',
            'yearly' => '%Y',
            default => '%Y-%m-%d',
        };

        $query = PostAnalytics::query()
            ->join('posts', 'post_analytics.post_id', '=', 'posts.id')
            ->when($user->role?->slug !== 'admin', fn ($query) => $query->where('posts.user_id', $user->id))
            ->when($request->query('platform'), fn ($query, $platform) => $query->where('post_analytics.platform', $platform))
            ->when($request->query('date_from'), fn ($query, $from) => $query->whereDate('analytics_date', '>=', $from))
            ->when($request->query('date_to'), fn ($query, $to) => $query->whereDate('analytics_date', '<=', $to));

        $results = $query
            ->selectRaw("DATE_FORMAT(analytics_date, '$format') as period")
            ->selectRaw('sum(views) as views')
            ->selectRaw('sum(reach) as reach')
            ->selectRaw('sum(impressions) as impressions')
            ->selectRaw('sum(likes) as likes')
            ->selectRaw('sum(comments) as comments')
            ->selectRaw('sum(shares) as shares')
            ->selectRaw('sum(saves) as saves')
            ->selectRaw('avg(engagement_rate) as engagement_rate')
            ->groupBy('period')
            ->orderByRaw('MIN(analytics_date) asc')
            ->get()
            ->map(fn ($row) => [
                'period' => $row->period,
                'views' => (int) $row->views,
                'reach' => (int) $row->reach,
                'impressions' => (int) $row->impressions,
                'likes' => (int) $row->likes,
                'comments' => (int) $row->comments,
                'shares' => (int) $row->shares,
                'saves' => (int) $row->saves,
                'engagement_rate' => (float) $row->engagement_rate,
                'clicks' => 0,
                'profile_visits' => 0,
                'website_clicks' => 0,
                'followers_count' => 0,
            ]);

        return response()->json([
            'success' => true,
            'data' => $results,
        ]);
    }

    public function summary(Request $request)
    {
        $user = $request->user() ?? $request->user('sanctum');

        if (! $user) {
            return response()->json(['message' => 'Unauthenticated.'], 401);
        }

        $query = PostAnalytics::query()
            ->join('posts', 'post_analytics.post_id', '=', 'posts.id')
            ->when($user->role?->slug !== 'admin', fn ($query) => $query->where('posts.user_id', $user->id))
            ->when($request->query('platform'), fn ($query, $platform) => $query->where('post_analytics.platform', $platform));

        $today = now()->toDateString();
        $todayQuery = (clone $query)->whereDate('analytics_date', $today);

        return response()->json([
            'success' => true,
            'data' => [
                'today_reach' => (int) $todayQuery->sum('reach'),
                'today_views' => (int) $todayQuery->sum('views'),
                'today_likes' => (int) $todayQuery->sum('likes'),
                'today_comments' => (int) $todayQuery->sum('comments'),
                'today_shares' => (int) $todayQuery->sum('shares'),
                'total_reach' => (int) $query->sum('reach'),
                'total_views' => (int) $query->sum('views'),
                'total_impressions' => (int) $query->sum('impressions'),
                'total_likes' => (int) $query->sum('likes'),
                'total_comments' => (int) $query->sum('comments'),
                'total_shares' => (int) $query->sum('shares'),
                'facebook_followers' => 0,
                'instagram_followers' => 0,
            ],
        ]);
    }

    public function topPosts(Request $request)
    {
        $user = $request->user() ?? $request->user('sanctum');

        if (! $user) {
            return response()->json(['message' => 'Unauthenticated.'], 401);
        }

        $limit = min(100, max(1, (int) $request->query('limit', 10)));

        $query = PostAnalytics::query()
            ->join('posts', 'post_analytics.post_id', '=', 'posts.id')
            ->when($user->role?->slug !== 'admin', fn ($query) => $query->where('posts.user_id', $user->id))
            ->when($request->query('platform'), fn ($query, $platform) => $query->where('post_analytics.platform', $platform))
            ->when($request->query('date_from'), fn ($query, $from) => $query->whereDate('analytics_date', '>=', $from))
            ->when($request->query('date_to'), fn ($query, $to) => $query->whereDate('analytics_date', '<=', $to));

        $topPosts = $query
            ->selectRaw('posts.id, posts.title, posts.caption, posts.status, sum(post_analytics.reach) as reach, sum(post_analytics.views) as views, sum(post_analytics.likes) as likes, sum(post_analytics.comments) as comments, sum(post_analytics.shares) as shares, sum(post_analytics.impressions) as impressions')
            ->groupBy('posts.id', 'posts.title', 'posts.caption', 'posts.status')
            ->orderByDesc('reach')
            ->limit($limit)
            ->get();

        return response()->json([
            'success' => true,
            'data' => $topPosts,
        ]);
    }

    public function posts()
    {
        return response()->json([
            'success' => true,
            'data' => Post::with('user')->latest()->paginate(15),
        ]);
    }
}
