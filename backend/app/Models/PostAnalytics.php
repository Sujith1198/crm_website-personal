<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class PostAnalytics extends Model
{
    protected $fillable = [
        'post_id',
        'platform',
        'analytics_date',
        'views',
        'likes',
        'comments',
        'shares',
        'reach',
        'saves',
        'impressions',
        'engagement_rate',
    ];

    protected $casts = [
        'analytics_date' => 'date',
    ];

    public function post(): BelongsTo
    {
        return $this->belongsTo(Post::class);
    }
}
