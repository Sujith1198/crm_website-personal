<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Post extends Model
{
    protected $fillable = [
        'user_id',
        'title',
        'description',
        'caption',
        'hashtags',
        'media_urls',
        'platforms',
        'scheduled_at',
        'status',
        'is_published',
        'published_at',
        'provider_post_id',
        'analytics_summary',
    ];

    protected $casts = [
        'hashtags' => 'array',
        'media_urls' => 'array',
        'platforms' => 'array',
        'analytics_summary' => 'array',
        'scheduled_at' => 'datetime',
        'published_at' => 'datetime',
        'is_published' => 'boolean',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function media(): HasMany
    {
        return $this->hasMany(PostMedia::class);
    }

    public function analytics(): HasMany
    {
        return $this->hasMany(PostAnalytics::class);
    }
}
