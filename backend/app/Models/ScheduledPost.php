<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ScheduledPost extends Model
{
    protected $fillable = ['post_id', 'provider', 'scheduled_for', 'status', 'payload'];

    protected $casts = [
        'scheduled_for' => 'datetime',
        'payload' => 'array',
    ];

    public function post(): BelongsTo
    {
        return $this->belongsTo(Post::class);
    }
}
