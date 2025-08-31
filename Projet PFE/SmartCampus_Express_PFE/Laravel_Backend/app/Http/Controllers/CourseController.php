<?php
namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;

class CourseController extends Controller {
    public function index() {
        return response()->json(DB::table('courses')->get());
    }
}