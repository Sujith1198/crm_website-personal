<?php

namespace App\Http\Controllers;

use App\Models\Setting;
use Illuminate\Http\Request;

class SettingController extends Controller
{
    public function index()
    {
        $settings = Setting::orderBy('key')->get();

        return response()->json([
            'success' => true,
            'data' => $settings->map(function (Setting $setting) {
                return [
                    'id' => $setting->id,
                    'setting_key' => $setting->key,
                    'setting_value' => $setting->value,
                    'display_name' => ucfirst(str_replace('_', ' ', $setting->key)),
                    'group_name' => 'general',
                ];
            }),
        ]);
    }

    public function store(Request $request)
    {
        $request->validate([
            'settings' => ['required', 'array'],
            'settings.*.key' => ['required', 'string'],
            'settings.*.value' => ['nullable', 'string'],
        ]);

        foreach ($request->settings as $item) {
            Setting::updateOrCreate(
                ['key' => $item['key']],
                ['value' => $item['value']]
            );
        }

        return response()->json(['success' => true, 'message' => 'Settings saved successfully']);
    }
}
