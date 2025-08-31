<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class GradeController extends Controller {
    public function index(Request $request) {
        $email = $request->getUser();
        $user = DB::table('users')->where('email', $email)->first();
        if ($user && $user->role === 'student') {
            return response()->json(DB::table('grades')->where('student_id', $user->id)->get());
        }
        return response()->json(DB::table('grades')->get());
    }

    public function store(Request $request) {
        $request->validate([
            'student_id' => 'required|integer',
            'course_id' => 'required|integer',
            'grade' => 'required|numeric'
        ]);
        DB::table('grades')->insert([
            'student_id' => $request->student_id,
            'course_id' => $request->course_id,
            'grade' => $request->grade
        ]);
        return response()->json(['message' => 'created']);
    }
}