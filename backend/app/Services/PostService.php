<?php

namespace App\Services;

use App\Models\Post;
use App\Repositories\PostRepository;
use Illuminate\Support\Arr;

class PostService
{
    public function __construct(protected PostRepository $repository)
    {
    }

    public function list(array $filters = [])
    {
        return $this->repository->paginate($filters);
    }

    public function create(array $data, int $userId): Post
    {
        $post = Post::create(array_merge($data, [
            'user_id' => $userId,
            'status' => Arr::get($data, 'status', 'draft'),
            'hashtags' => Arr::get($data, 'hashtags', []),
            'media_urls' => Arr::get($data, 'media_urls', []),
            'platforms' => Arr::get($data, 'platforms', []),
        ]));

        return $post->load(['user', 'media']);
    }

    public function update(Post $post, array $data): Post
    {
        $post->fill($data);
        $post->save();

        return $post->fresh()->load(['user', 'media']);
    }
}
