<?php

namespace App\Repositories;

use App\Models\Post;

class PostRepository
{
    public function query(array $filters = [])
    {
        $query = Post::query()->with(['user', 'media']);

        if (! empty($filters['status'])) {
            $query->where('status', $filters['status']);
        }

        if (! empty($filters['user_id'])) {
            $query->where('user_id', $filters['user_id']);
        }

        return $query;
    }

    public function paginate(array $filters = [], int $perPage = 15)
    {
        return $this->query($filters)->latest()->paginate($perPage);
    }
}
