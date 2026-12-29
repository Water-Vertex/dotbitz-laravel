<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Support\Str;

class Blog extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'slug',
        'description',
        'image',
        'meta_description',
        'meta_title',
        'meta_keywords',
        'meta_tags',
        'page_schemas',
        
    ];

    protected $casts = [
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
    ];

    protected static function boot()
    {
        parent::boot();

        static::creating(function ($blog) {
            if (empty($blog->slug)) {
                $blog->slug = Str::slug($blog->name);
            }
        });

        static::updating(function ($blog) {
            if ($blog->isDirty('name') && empty($blog->slug)) {
                $blog->slug = Str::slug($blog->name);
            }
        });
    }

    public function getExcerptAttribute()
    {
        return Str::limit(strip_tags($this->description), 150);
    }

    public function getImageUrlAttribute()
    {
        if ($this->image) {
            return asset('storage/' . $this->image);
        }
        return null;
    }

    // public function getSeoMetaAttribute(): array
    // {
    //     return [
    //         'title' => $this->meta_title ?: $this->name,
    //         'description' => $this->meta_description ?: $this->excerpt,
    //         'keywords' => $this->meta_keywords,
    //         'tags' => $this->meta_tags,
    //         'schemas' => $this->page_schemas ? json_decode($this->page_schemas, true) : null,
    //     ];
    // }


}
