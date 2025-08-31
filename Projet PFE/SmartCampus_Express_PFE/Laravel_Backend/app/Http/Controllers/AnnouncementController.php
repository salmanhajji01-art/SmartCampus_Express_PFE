<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class AnnouncementController extends Controller {
    public function index() {
        return response()->json(DB::table('announcements')->orderBy('created_at', 'desc')->get());
    }
    public function store(Request $request) {
        $request->validate(['title' => 'required', 'content' => 'required']);
        DB::table('announcements')->insert([
            'title' => $request->title,
            'content' => $request->content,
            'created_at' => now(),
            'updated_at' => now()
        ]);
        return response()->json(['message' => 'created']);
    }
}