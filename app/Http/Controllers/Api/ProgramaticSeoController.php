<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ProgramaticSeo;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;
use PhpOffice\PhpSpreadsheet\IOFactory;
use Illuminate\Support\Facades\Log;

class ProgramaticSeoController extends Controller
{
    // GET all records
    public function index()
    {
        try {
            $programaticSeos = ProgramaticSeo::orderBy('id', 'desc')->get();
            return response()->json([
                'success' => true,
                'data' => $programaticSeos
            ]);
        } catch (\Exception $e) {
            Log::error('Error fetching SEO entries: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Failed to fetch SEO entries'
            ], 500);
        }
    }

    // CREATE record
    public function create(Request $request)
    {
        try {
            Log::info('Creating SEO entry', ['data' => $request->all()]);

            $validator = Validator::make($request->all(), [
                'title' => 'nullable|string|max:255',
                'slug' => 'nullable|string|max:255|unique:programatic_seos,slug',
                'meta_title' => 'nullable|string|max:255',
                'meta_description' => 'nullable|string',
                'meta_keywords' => 'nullable|string',
                'meta_tags' => 'nullable|string',
                'page_schema' => 'nullable|string',
                'focus_keyword' => 'nullable|string|max:255',
                'content' => 'nullable|string',
                'h1_heading' => 'nullable|string|max:255',
                'faqs' => 'nullable|string',
                'section_content_left' => 'nullable|string',
                'section_content_right' => 'nullable|string',
                'image' => 'nullable|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
                'image_left' => 'nullable|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
                'image_right' => 'nullable|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
                'image_alt' => 'nullable|string|max:255',
                'image_left_alt' => 'nullable|string|max:255',
                'image_right_alt' => 'nullable|string|max:255',
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'success' => false,
                    'errors' => $validator->errors()
                ], 422);
            }

            $data = $request->except(['image', 'image_left', 'image_right']);
            
            // Generate slug from title if needed
            if (empty($data['slug']) && !empty($data['title'])) {
                $data['slug'] = Str::slug($data['title']);
                // Ensure unique slug
                $count = ProgramaticSeo::where('slug', $data['slug'])->count();
                if ($count > 0) {
                    $data['slug'] = $data['slug'] . '-' . ($count + 1);
                }
            }

            // Create directory if not exists
            $uploadPath = public_path('assets/images/programatic-seo');
            if (!file_exists($uploadPath)) {
                mkdir($uploadPath, 0777, true);
            }
            
            // Handle main image upload
            if ($request->hasFile('image')) {
                $image = $request->file('image');
                $imageName = time() . '_main_' . uniqid() . '.' . $image->getClientOriginalExtension();
                $image->move($uploadPath, $imageName);
                $data['image'] = 'assets/images/programatic-seo/' . $imageName;
            }
            
            // Handle left image upload
            if ($request->hasFile('image_left')) {
                $imageLeft = $request->file('image_left');
                $imageLeftName = time() . '_left_' . uniqid() . '.' . $imageLeft->getClientOriginalExtension();
                $imageLeft->move($uploadPath, $imageLeftName);
                $data['image_left'] = 'assets/images/programatic-seo/' . $imageLeftName;
            }
            
            // Handle right image upload
            if ($request->hasFile('image_right')) {
                $imageRight = $request->file('image_right');
                $imageRightName = time() . '_right_' . uniqid() . '.' . $imageRight->getClientOriginalExtension();
                $imageRight->move($uploadPath, $imageRightName);
                $data['image_right'] = 'assets/images/programatic-seo/' . $imageRightName;
            }

            $programaticSeo = ProgramaticSeo::create($data);
            
            Log::info('SEO entry created successfully', ['id' => $programaticSeo->id]);

            return response()->json([
                'success' => true,
                'message' => 'Record created successfully',
                'data' => $programaticSeo
            ], 201);

        } catch (\Exception $e) {
            Log::error('Error creating SEO entry: ' . $e->getMessage());
            Log::error('Stack trace: ' . $e->getTraceAsString());
            
            return response()->json([
                'success' => false,
                'message' => 'Failed to create SEO entry: ' . $e->getMessage()
            ], 500);
        }
    }

    // GET single record
    public function show($id)
    {
        try {
            $programaticSeo = ProgramaticSeo::find($id);
            
            if (!$programaticSeo) {
                return response()->json([
                    'success' => false,
                    'message' => 'Record not found'
                ], 404);
            }
            
            return response()->json([
                'success' => true,
                'data' => $programaticSeo
            ]);
        } catch (\Exception $e) {
            Log::error('Error fetching SEO entry: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Failed to fetch SEO entry'
            ], 500);
        }
    }

    // UPDATE record - FIXED VERSION
    public function update(Request $request, $id)
    {
        try {
            // Log the incoming request
            Log::info('Update request received', [
                'id' => $id,
                'all_data' => $request->all(),
                'has_file' => $request->hasFile('image'),
                'method' => $request->method()
            ]);

            // Find the record
            $programaticSeo = ProgramaticSeo::find($id);
            
            if (!$programaticSeo) {
                return response()->json([
                    'success' => false,
                    'message' => 'Record not found'
                ], 404);
            }

            // Validate the request
            $validator = Validator::make($request->all(), [
                'title' => 'nullable|string|max:255',
                'slug' => [
                    'nullable',
                    'string',
                    'max:255',
                    Rule::unique('programatic_seos', 'slug')->ignore($programaticSeo->id)
                ],
                'meta_title' => 'nullable|string|max:255',
                'meta_description' => 'nullable|string',
                'meta_keywords' => 'nullable|string',
                'meta_tags' => 'nullable|string',
                'page_schema' => 'nullable|string',
                'focus_keyword' => 'nullable|string|max:255',
                'content' => 'nullable|string',
                'h1_heading' => 'nullable|string|max:255',
                'faqs' => 'nullable|string',
                'section_content_left' => 'nullable|string',
                'section_content_right' => 'nullable|string',
                'image' => 'nullable|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
                'image_left' => 'nullable|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
                'image_right' => 'nullable|image|mimes:jpeg,png,jpg,gif,webp|max:2048',
                'image_alt' => 'nullable|string|max:255',
                'image_left_alt' => 'nullable|string|max:255',
                'image_right_alt' => 'nullable|string|max:255',
            ]);

            if ($validator->fails()) {
                Log::error('Validation failed', ['errors' => $validator->errors()]);
                return response()->json([
                    'success' => false,
                    'errors' => $validator->errors()
                ], 422);
            }

            // Prepare data for update (excluding files)
            $data = $request->except(['image', 'image_left', 'image_right', '_method']);
            
            // Log data before processing
            Log::info('Data before processing', ['data' => $data]);

            // Generate slug from title if title is provided and slug is empty
            if (!empty($data['title']) && empty($data['slug'])) {
                $data['slug'] = Str::slug($data['title']);
                // Ensure unique slug (except current record)
                $existingSlug = ProgramaticSeo::where('slug', $data['slug'])
                    ->where('id', '!=', $id)
                    ->first();
                if ($existingSlug) {
                    $data['slug'] = $data['slug'] . '-' . ($existingSlug->id + 1);
                }
            }

            // Create directory if not exists
            $uploadPath = public_path('assets/images/programatic-seo');
            if (!file_exists($uploadPath)) {
                mkdir($uploadPath, 0777, true);
            }
            
            // Handle main image upload
            if ($request->hasFile('image')) {
                // Delete old image if exists
                if ($programaticSeo->image && file_exists(public_path($programaticSeo->image))) {
                    unlink(public_path($programaticSeo->image));
                }
                $image = $request->file('image');
                $imageName = time() . '_main_' . uniqid() . '.' . $image->getClientOriginalExtension();
                $image->move($uploadPath, $imageName);
                $data['image'] = 'assets/images/programatic-seo/' . $imageName;
                Log::info('Main image uploaded', ['path' => $data['image']]);
            } elseif ($request->input('remove_image') == 1 || $request->input('remove_image') == '1') {
                // Delete main image if removal flag is set
                if ($programaticSeo->image && file_exists(public_path($programaticSeo->image))) {
                    unlink(public_path($programaticSeo->image));
                }
                $data['image'] = null;
                Log::info('Main image removed');
            }
            
            // Handle left image upload
            if ($request->hasFile('image_left')) {
                // Delete old left image if exists
                if ($programaticSeo->image_left && file_exists(public_path($programaticSeo->image_left))) {
                    unlink(public_path($programaticSeo->image_left));
                }
                $imageLeft = $request->file('image_left');
                $imageLeftName = time() . '_left_' . uniqid() . '.' . $imageLeft->getClientOriginalExtension();
                $imageLeft->move($uploadPath, $imageLeftName);
                $data['image_left'] = 'assets/images/programatic-seo/' . $imageLeftName;
                Log::info('Left image uploaded', ['path' => $data['image_left']]);
            } elseif ($request->input('remove_image_left') == 1 || $request->input('remove_image_left') == '1') {
                // Delete left image if removal flag is set
                if ($programaticSeo->image_left && file_exists(public_path($programaticSeo->image_left))) {
                    unlink(public_path($programaticSeo->image_left));
                }
                $data['image_left'] = null;
                Log::info('Left image removed');
            }
            
            // Handle right image upload
            if ($request->hasFile('image_right')) {
                // Delete old right image if exists
                if ($programaticSeo->image_right && file_exists(public_path($programaticSeo->image_right))) {
                    unlink(public_path($programaticSeo->image_right));
                }
                $imageRight = $request->file('image_right');
                $imageRightName = time() . '_right_' . uniqid() . '.' . $imageRight->getClientOriginalExtension();
                $imageRight->move($uploadPath, $imageRightName);
                $data['image_right'] = 'assets/images/programatic-seo/' . $imageRightName;
                Log::info('Right image uploaded', ['path' => $data['image_right']]);
            } elseif ($request->input('remove_image_right') == 1 || $request->input('remove_image_right') == '1') {
                // Delete right image if removal flag is set
                if ($programaticSeo->image_right && file_exists(public_path($programaticSeo->image_right))) {
                    unlink(public_path($programaticSeo->image_right));
                }
                $data['image_right'] = null;
                Log::info('Right image removed');
            }

            // Log final data before update
            Log::info('Final data for update', ['data' => $data]);

            // Perform the update
            $updated = $programaticSeo->update($data);
            
            Log::info('Update result', ['updated' => $updated, 'record' => $programaticSeo->fresh()]);

            if (!$updated) {
                return response()->json([
                    'success' => false,
                    'message' => 'Failed to update record'
                ], 500);
            }

            // Get the fresh record
            $freshRecord = $programaticSeo->fresh();

            return response()->json([
                'success' => true,
                'message' => 'Record updated successfully',
                'data' => $freshRecord
            ]);

        } catch (\Illuminate\Database\QueryException $e) {
            Log::error('Database error updating SEO entry: ' . $e->getMessage());
            Log::error('SQL: ' . $e->getSql());
            Log::error('Bindings: ' . json_encode($e->getBindings()));
            
            return response()->json([
                'success' => false,
                'message' => 'Database error: ' . $e->getMessage()
            ], 500);
        } catch (\Exception $e) {
            Log::error('Error updating SEO entry: ' . $e->getMessage());
            Log::error('Stack trace: ' . $e->getTraceAsString());
            
            return response()->json([
                'success' => false,
                'message' => 'Failed to update SEO entry: ' . $e->getMessage()
            ], 500);
        }
    }

    // DELETE record
    public function destroy($id)
    {
        try {
            $programaticSeo = ProgramaticSeo::find($id);
            
            if (!$programaticSeo) {
                return response()->json([
                    'success' => false,
                    'message' => 'Record not found'
                ], 404);
            }

            // Delete associated images
            if ($programaticSeo->image && file_exists(public_path($programaticSeo->image))) {
                unlink(public_path($programaticSeo->image));
            }
            if ($programaticSeo->image_left && file_exists(public_path($programaticSeo->image_left))) {
                unlink(public_path($programaticSeo->image_left));
            }
            if ($programaticSeo->image_right && file_exists(public_path($programaticSeo->image_right))) {
                unlink(public_path($programaticSeo->image_right));
            }

            $programaticSeo->delete();
            
            Log::info('SEO entry deleted successfully', ['id' => $id]);

            return response()->json([
                'success' => true,
                'message' => 'Record deleted successfully'
            ]);

        } catch (\Exception $e) {
            Log::error('Error deleting SEO entry: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Failed to delete SEO entry: ' . $e->getMessage()
            ], 500);
        }
    }

    // IMPORT CSV/EXCEL
    public function import(Request $request)
    {
        try {
            $validator = Validator::make($request->all(), [
                'csv_file' => 'required|file|mimes:csv,xls,xlsx,txt|max:5120',
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'success' => false,
                    'errors' => $validator->errors()
                ], 422);
            }

            $path = $request->file('csv_file')->getRealPath();
            $extension = $request->file('csv_file')->getClientOriginalExtension();
            
            $rows = [];
            if (in_array($extension, ['xls', 'xlsx'])) {
                $spreadsheet = IOFactory::load($path);
                $sheet = $spreadsheet->getActiveSheet();
                $rows = $sheet->toArray(null, true, true, true);
            } else {
                if (($handle = fopen($path, 'r')) !== false) {
                    while (($data = fgetcsv($handle, 10000, ',')) !== false) {
                        $rows[] = $data;
                    }
                    fclose($handle);
                }
            }

            $rows = array_filter($rows);
            if (count($rows) < 2) {
                return response()->json([
                    'success' => false, 
                    'message' => 'No data found in file.'
                ], 400);
            }

            $firstRow = array_values($rows)[0];
            $header = array_map(function ($h) {
                return strtolower(str_replace([' ', "\xEF\xBB\xBF"], ['_', ''], trim($h)));
            }, $firstRow);
            unset($rows[array_key_first($rows)]);

            $newCount = 0;
            $updatedCount = 0;
            $skippedCount = 0;

            foreach ($rows as $r) {
                $r = array_values($r);
                // Header count mismatch fix
                if (count($header) !== count($r)) continue;
                
                $data = array_combine($header, $r);

                if (!empty($data['focus_keyword'])) {
                    // Duplicate Check Logic
                    $existing = ProgramaticSeo::where('focus_keyword', $data['focus_keyword'])->first();

                    $mappedData = [
                        'title' => $data['title'] ?? null,
                        'slug' => $data['slug'] ?? null,
                        'meta_title' => $data['meta_title'] ?? null,
                        'meta_description' => $data['meta_description'] ?? null,
                        'meta_keywords' => $data['meta_keywords'] ?? null,
                        'meta_tags' => $data['meta_tags'] ?? null,
                        'page_schema' => $data['page_schema'] ?? null,
                        'focus_keyword' => $data['focus_keyword'] ?? null,
                        'content' => $data['content'] ?? null,
                        'image' => $data['image'] ?? null,
                        'image_alt' => $data['image_alt'] ?? null,
                        'h1_heading' => $data['h1_heading'] ?? null,
                        'faqs' => $data['faqs'] ?? null,
                        'section_content_left' => $data['section_content_left'] ?? null,
                        'section_content_right' => $data['section_content_right'] ?? null,
                        'image_left' => $data['image_left'] ?? null,
                        'image_right' => $data['image_right'] ?? null,
                        'image_left_alt' => $data['image_left_alt'] ?? null,
                        'image_right_alt' => $data['image_right_alt'] ?? null,
                    ];

                    if ($existing) {
                        // Check if content is actually different
                        $isDifferent = false;
                        foreach ($mappedData as $key => $value) {
                            if ($existing->$key != $value) {
                                $isDifferent = true;
                                break;
                            }
                        }

                        if ($isDifferent) {
                            $existing->update($mappedData);
                            $updatedCount++;
                        } else {
                            $skippedCount++;
                        }
                    } else {
                        ProgramaticSeo::create($mappedData);
                        $newCount++;
                    }
                }
            }

            return response()->json([
                'success' => true,
                'message' => 'Import process completed.',
                'summary' => [
                    'new' => $newCount,
                    'updated' => $updatedCount,
                    'skipped' => $skippedCount
                ]
            ]);

        } catch (\Exception $e) {
            Log::error('Error importing SEO entries: ' . $e->getMessage());
            return response()->json([
                'success' => false,
                'message' => 'Failed to import: ' . $e->getMessage()
            ], 500);
        }
    }
}