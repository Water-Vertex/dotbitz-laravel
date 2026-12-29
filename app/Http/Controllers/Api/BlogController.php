<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Blog;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;

class BlogController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        $query = Blog::query();

        // Apply search if provided
        if ($request->has('search') && $request->search != '') {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('slug', 'like', "%{$search}%")
                  ->orWhere('meta_description', 'like', "%{$search}%");
            });
        }

        $blogs = $query->orderBy('id', 'desc');

        if ($request->wantsJson()) {
            return response()->json($blogs->paginate(10));
        } else {
            return view('admin.blogs.index', ['blogs' => $blogs->get()]);
        }
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|min:3|max:255',
            'slug' => 'required|string|unique:blogs,slug|regex:/^[a-z0-9]+(?:-[a-z0-9]+)*$/',
            'description' => 'required|string|min:20',
            'image' => 'nullable',
            'meta_description' => 'nullable|string|max:160',
            'meta_title' => 'nullable|string|max:60',
            'meta_keywords' => 'nullable|string|max:255',
            'meta_tags' => 'nullable|string|max:255',
            'page_schemas' => 'nullable'
        ]);

        // Handle image upload
        if ($request->hasFile('image')) {
            $imageFile = $request->file('image');
            $imageName = uniqid() . '.' . $imageFile->guessExtension();
            $imageFile->move(public_path('/assets/images/blogs/'), $imageName);
            $validated['image'] = $imageName;
        }

        // Generate slug if not provided
        if (empty($validated['slug'])) {
            $validated['slug'] = Str::slug($validated['name']);
        }

        $blog = Blog::create($validated);

        return response()->json([
            'success' => true,
            'message' => 'Blog created successfully',
            'data' => $blog
        ]);
    }

    /**
     * Display the specified resource.
     */
    public function show($id)
    {
        $blog = Blog::find($id);

        if (!$blog) {
            return response()->json([
                'success' => false,
                'message' => 'Blog not found'
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $blog
        ]);
    }

    /**
     * Display blog by slug.
     */
    public function showBySlug($slug)
    {
        $blog = Blog::where('slug', $slug)->first();

        if (!$blog) {
            return response()->json([
                'success' => false,
                'message' => 'Blog not found'
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $blog
        ]);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $id)
    {
        $blog = Blog::find($id);

        if (!$blog) {
            return response()->json([
                'success' => false,
                'message' => 'Blog not found'
            ], 404);
        }

        $validated = $request->validate([
            'name' => 'required|string|min:3|max:255',
            'slug' => [
                'required',
                'string',
                'regex:/^[a-z0-9]+(?:-[a-z0-9]+)*$/',
                Rule::unique('blogs', 'slug')->ignore($blog->id)
            ],
            'description' => 'required|string|min:20',
            'image' => 'nullable',
            'meta_description' => 'nullable|string|max:160',
            'meta_title' => 'nullable|string|max:60',
            'meta_keywords' => 'nullable|string|max:255',
            'meta_tags' => 'nullable|string|max:255',
            'page_schemas' => 'nullable'
        ]);

        // Handle image upload
        if ($request->hasFile('image')) {
            // Delete old image if exists
            if ($blog->image && file_exists(public_path('/assets/images/blogs/' . $blog->image))) {
                unlink(public_path('/assets/images/blogs/' . $blog->image));
            }
            
            $imageFile = $request->file('image');
            $imageName = uniqid() . '.' . $imageFile->guessExtension();
            $imageFile->move(public_path('/assets/images/blogs/'), $imageName);
            $validated['image'] = $imageName;
        }

        // Update slug if name changed
        $validated['slug'] = Str::slug($validated['name']);

        $blog->update($validated);

        return response()->json([
            'success' => true,
            'message' => 'Blog updated successfully',
            'data' => $blog
        ]);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy($id)
    {
        $blog = Blog::find($id);

        if (!$blog) {
            return response()->json([
                'success' => false,
                'message' => 'Blog not found'
            ], 404);
        }

        // Delete associated image if exists
        if ($blog->image && file_exists(public_path('/assets/images/blogs/' . $blog->image))) {
            unlink(public_path('/assets/images/blogs/' . $blog->image));
        }

        $blog->delete();

        return response()->json([
            'success' => true,
            'message' => 'Blog deleted successfully'
        ]);
    }

    /**
     * Get all blogs for frontend (public access)
     */
    public function publicIndex(Request $request)
    {
        try {
            $query = Blog::query();

            // Apply search if provided
            if ($request->filled('search')) {
                $search = $request->search;
                $query->where(function ($q) use ($search) {
                    $q->where('name', 'like', "%{$search}%")
                      ->orWhere('slug', 'like', "%{$search}%")
                      ->orWhere('meta_description', 'like', "%{$search}%");
                });
            }

            // Get per_page from request or default to 10
            $perPage = $request->query('per_page', 10);

            return response()->json($query->orderBy('id', 'desc')->paginate($perPage));

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Error: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Get featured blogs
     */
    public function getFeaturedBlogs(Request $request)
    {
        try {
            $limit = $request->query('limit', 5);
            $blogs = Blog::orderBy('id', 'desc')->limit($limit)->get();

            return response()->json([
                'success' => true,
                'data' => $blogs,
                'message' => 'Featured blogs retrieved successfully'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Error: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Get latest blogs
     */
    public function getLatestBlogs(Request $request)
    {
        try {
            $limit = $request->query('limit', 5);
            $blogs = Blog::orderBy('created_at', 'desc')->limit($limit)->get();

            return response()->json([
                'success' => true,
                'data' => $blogs,
                'message' => 'Latest blogs retrieved successfully'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Error: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Search blogs
     */
    public function searchBlogs(Request $request)
    {
        try {
            $search = $request->query('q', '');
            
            if (empty($search)) {
                return $this->publicIndex($request);
            }

            $blogs = Blog::where('name', 'LIKE', "%{$search}%")
                ->orWhere('slug', 'LIKE', "%{$search}%")
                ->orWhere('meta_description', 'LIKE', "%{$search}%")
                ->orWhere('meta_keywords', 'LIKE', "%{$search}%")
                ->orderBy('id', 'desc')
                ->paginate(10);

            return response()->json([
                'success' => true,
                'data' => $blogs,
                'message' => 'Search results retrieved successfully'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Error: ' . $e->getMessage()
            ], 500);
        }
    }
}