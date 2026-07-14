<?php

namespace App\Http\Controllers;

use App\Models\Role;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class UserController extends Controller
{
    public function index()
    {
        $users = User::with('role')->withCount('tokens')->latest()->paginate(15);

        $array = $users->toArray();

        return response()->json([
            'success' => true,
            'data' => $users->items(),
            'meta' => $array['meta'] ?? [
                'current_page' => $users->currentPage(),
                'last_page' => $users->lastPage(),
                'per_page' => $users->perPage(),
                'total' => $users->total(),
            ],
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'email', 'unique:users,email'],
            'password' => ['required', 'min:8'],
            'role' => ['required', 'string', Rule::exists('roles', 'slug')],
            'status' => ['nullable', 'string', Rule::in(['active', 'inactive', 'suspended'])],
            'timezone' => ['nullable', 'string', 'max:100'],
            'phone' => ['nullable', 'string', 'max:20'],
        ]);

        $data['password'] = Hash::make($data['password']);
        $data['role_id'] = Role::where('slug', $data['role'])->value('id');
        unset($data['role']);

        $user = User::create($data);
        $user->load('role');

        return response()->json(['success' => true, 'data' => $user], 201);
    }

    public function show(User $user)
    {
        $user->load('role');
        $user->loadCount('tokens');

        return response()->json(['success' => true, 'data' => $user]);
    }

    public function generateApiKey(User $user)
    {
        $user->tokens()->delete();
        $token = $user->createToken('API Key');

        return response()->json([
            'success' => true,
            'data' => [
                'api_key' => $token->plainTextToken,
            ],
        ]);
    }

    public function update(Request $request, User $user)
    {
        $data = $request->validate([
            'name' => ['sometimes', 'string', 'max:255'],
            'email' => ['sometimes', 'email', 'unique:users,email,' . $user->id],
            'role' => ['nullable', 'string', Rule::exists('roles', 'slug')],
            'status' => ['nullable', 'string', Rule::in(['active', 'inactive', 'suspended'])],
            'timezone' => ['nullable', 'string', 'max:100'],
            'phone' => ['nullable', 'string', 'max:20'],
            'password' => ['sometimes', 'nullable', 'min:8', 'confirmed'],
        ]);

        if (isset($data['role'])) {
            $data['role_id'] = Role::where('slug', $data['role'])->value('id');
            unset($data['role']);
        }

        if (! empty($data['password'])) {
            $data['password'] = Hash::make($data['password']);
        } else {
            unset($data['password']);
        }

        $user->fill($data);
        $user->save();
        $user->load('role');

        return response()->json(['success' => true, 'data' => $user]);
    }

    public function toggleStatus(User $user)
    {
        $user->status = $user->status === 'active' ? 'inactive' : 'active';
        $user->save();
        $user->load('role');

        return response()->json(['success' => true, 'data' => $user]);
    }

    public function destroy(User $user)
    {
        $user->delete();

        return response()->json(['success' => true, 'message' => 'User deleted']);
    }
}
