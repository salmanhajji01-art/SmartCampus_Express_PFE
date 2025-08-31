<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller {
    public function login(Request $request) {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required'
        ]);
        $user = DB::table('users')->where('email', $request->email)->first();
        if (!$user) return response()->json(['message' => 'Invalid credentials'], 401);
        // For express version, password stored as plain demo (not for prod)
        if ($user->password !== $request->password) {
            return response()->json(['message' => 'Invalid credentials'], 401);
        }
        return response()->json(['message' => 'ok', 'role' => $user->role]);
    }

    public function me(Request $request) {
        // demo "me" using basic auth headers email:password
        $auth = $request->getUser();
        $user = DB::table('users')->where('email', $auth)->first();
        return response()->json($user);
    }
}