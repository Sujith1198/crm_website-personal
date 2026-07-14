<?php

namespace App\Http\Controllers;

use App\Http\Resources\PostResource;
use App\Models\Post;
use App\Services\PostService;
use Illuminate\Http\Request;

class PostController extends Controller
{
    public function __construct(protected PostService $postService)
    {
    }

    public function index(Request $request)
    {
        $filters = [
            'status' => $request->input('status'),
            'user_id' => $request->user()->role?->slug === 'admin' ? $request->input('user_id') : $request->user()->id,
        ];

        $posts = $this->postService->list($filters);

        return PostResource::collection($posts);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'title' => ['required', 'string', 'max:255'],
            'description' => ['nullable', 'string'],
            'caption' => ['nullable', 'string'],
            'hashtags' => ['nullable', 'array'],
            'platforms' => ['nullable', 'array'],
            'scheduled_at' => ['nullable', 'date'],
            'status' => ['nullable', 'string'],
            'media_urls' => ['nullable', 'array'],
        ]);

        $post = $this->postService->create($data, $request->user()->id);

        return response()->json(new PostResource($post), 201);
    }

    public function show(Post $post)
    {
        return response()->json(new PostResource($post->load(['media', 'analytics', 'user'])));
    }

    public function update(Request $request, Post $post)
    {
        $data = $request->validate([
            'title' => ['sometimes', 'string', 'max:255'],
            'description' => ['nullable', 'string'],
            'caption' => ['nullable', 'string'],
            'hashtags' => ['nullable', 'array'],
            'platforms' => ['nullable', 'array'],
            'scheduled_at' => ['nullable', 'date'],
            'status' => ['nullable', 'string'],
            'media_urls' => ['nullable', 'array'],
        ]);

        $post = $this->postService->update($post, $data);

        return response()->json(new PostResource($post));
    }

    public function destroy(Post $post)
    {
        $post->delete();

        return response()->json(['message' => 'Post deleted']);
    }
}
