@extends('user.layouts.app')

@section('content')

@php
function getPriorityBadgeClass($priority) {
    if ($priority >= 0.8) {
        return 'bg-danger bg-opacity-10 text-danger';
    } elseif ($priority >= 0.6) {
        return 'bg-warning bg-opacity-10 text-warning';
    } else {
        return 'bg-secondary bg-opacity-10 text-secondary';
    }
}

function getFreqBadgeClass($changefreq) {
    $classes = [
        'daily' => 'bg-primary bg-opacity-10 text-primary',
        'weekly' => 'bg-info bg-opacity-10 text-info',
        'monthly' => 'bg-success bg-opacity-10 text-success',
        'yearly' => 'bg-secondary bg-opacity-10 text-secondary',
    ];
    return $classes[$changefreq] ?? 'bg-secondary bg-opacity-10 text-secondary';
}
@endphp
<div class="course-area bg-img py-80">
    <div class="container">
        <div class="row">
            <div class="col-12">
                
                <!-- Header -->
                <div class="card shadow-sm mb-4">
                    <div class="card-body">
                        <div class="row align-items-center">
                            <div class="col-md-6 mb-3 mb-md-0">
                                <h1 class="h2 mb-1">Sitemap Generator</h1>
                                <p class="text-muted mb-0">
                                    Auto-generated sitemap with
                                    <strong class="text-primary">{{ $counts['total'] ?? 0 }}</strong> URLs
                                    @if(isset($lastGenerated))
                                        <span class="text-muted ms-2">
                                            · Last updated: {{ $lastGenerated }}
                                        </span>
                                    @endif
                                </p>
                            </div>
                            
                            <div class="col-md-6">
                                <div class="d-flex flex-wrap gap-2 justify-content-md-end">
                                   
                                    
                                   
                                    <!-- View public XML -->
                                    <a href="{{ url('/sitemap.xml') }}" target="_blank" class="btn btn-secondary btn-sm">
                                        <i class="fas fa-external-link-alt"></i> sitemap.xml
                                    </a>
                                    
                                    
                                </div>
                            </div>
                        </div>
                        
                        <!-- URL Stats -->
                        <div class="row mt-4">
                            <div class="col-md-3 col-6 mb-3">
                                <div class="card bg-info bg-opacity-10 border-0">
                                    <div class="card-body text-center py-3">
                                        <h3 class="h2 text-info mb-0">{{ $counts['static'] ?? 0 }}</h3>
                                        <p class="text-muted mb-0 small">Static Pages</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 col-6 mb-3">
                                <div class="card bg-success bg-opacity-10 border-0">
                                    <div class="card-body text-center py-3">
                                        <h3 class="h2 text-success mb-0">{{ $counts['courses'] ?? 0 }}</h3>
                                        <p class="text-muted mb-0 small">Courses</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 col-6 mb-3">
                                <div class="card bg-warning bg-opacity-10 border-0">
                                    <div class="card-body text-center py-3">
                                        <h3 class="h2 text-warning mb-0">{{ $counts['policies'] ?? 0 }}</h3>
                                        <p class="text-muted mb-0 small">Policies</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 col-6 mb-3">
                                <div class="card bg-secondary bg-opacity-10 border-0">
                                    <div class="card-body text-center py-3">
                                        <h3 class="h2 text-secondary mb-0">{{ $counts['total'] ?? 0 }}</h3>
                                        <p class="text-muted mb-0 small">Total URLs</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- ===== HTML SITEMAP ===== -->
                @if(!isset($sitemapType) || $sitemapType == 'html')
                <div class="card shadow-sm">
                    <div class="card-body">
                        <h2 class="h4 mb-4">HTML Sitemap</h2>
                        
                        <!-- Static Pages -->
                        <div class="mb-5">
                            <h3 class="h5 mb-3 pb-2 border-bottom d-flex align-items-center gap-2">
                                <i class="fas fa-file text-primary"></i>
                                Static Pages ({{ count($staticPages ?? []) }})
                            </h3>
                            <div class="row">
                                @foreach($staticPages ?? [] as $page)
                                <div class="col-md-6 col-lg-4 mb-3">
                                    <div class="card h-100 border hover-shadow transition">
                                        <div class="card-body">
                                            <div class="d-flex justify-content-between align-items-start mb-2">
                                                <div class="flex-grow-1">
                                                    <h5 class="card-title h6 mb-1">{{ $page['title'] }}</h5>
                                                    <p class="card-text small text-muted text-truncate">{{ $page['url'] }}</p>
                                                </div>
                                            </div>
                                            <div class="d-flex flex-wrap gap-2 mb-2">
                                                <span class="badge {{ getPriorityBadgeClass($page['priority']) }}">
                                                    Priority: {{ $page['priority'] }}
                                                </span>
                                                <span class="badge {{ getFreqBadgeClass($page['changefreq']) }}">
                                                    {{ $page['changefreq'] }}
                                                </span>
                                            </div>
                                            <a href="{{ $page['url'] }}" target="_blank" class="btn btn-link btn-sm p-0">
                                                <i class="fas fa-external-link-alt"></i> Visit
                                            </a>
                                        </div>
                                    </div>
                                </div>
                                @endforeach
                            </div>
                        </div>
                        
                        <!-- Courses -->
                        @if(isset($courses) && count($courses) > 0)
                        <div class="mb-5">
                            <h3 class="h5 mb-3 pb-2 border-bottom d-flex align-items-center gap-2">
                                <i class="fas fa-graduation-cap text-success"></i>
                                Courses ({{ count($courses) }})
                            </h3>
                            <div class="row">
                                @foreach($courses as $course)
                                <div class="col-md-6 col-lg-4 mb-3">
                                    <div class="card h-100 border">
                                        <div class="card-body">
                                            <h5 class="card-title h6 mb-1">{{ $course['title'] }}</h5>
                                            <p class="card-text small text-muted text-truncate">{{ $course['url'] }}</p>
                                            <div class="d-flex flex-wrap gap-2 mb-2">
                                                <span class="badge bg-success bg-opacity-10 text-success">
                                                    Priority: {{ $course['priority'] }}
                                                </span>
                                                <span class="badge bg-info bg-opacity-10 text-info">
                                                    {{ $course['changefreq'] }}
                                                </span>
                                                <small class="text-muted ms-auto">{{ $course['lastmod'] }}</small>
                                            </div>
                                            <a href="{{ $course['url'] }}" target="_blank" class="btn btn-link btn-sm p-0">
                                                <i class="fas fa-external-link-alt"></i> Visit
                                            </a>
                                        </div>
                                    </div>
                                </div>
                                @endforeach
                            </div>
                        </div>
                        @endif
                        
                        <!-- Policies -->
                        @if(isset($policies) && count($policies) > 0)
                        <div class="mb-5">
                            <h3 class="h5 mb-3 pb-2 border-bottom d-flex align-items-center gap-2">
                                <i class="fas fa-file-alt text-warning"></i>
                                Policies ({{ count($policies) }})
                            </h3>
                            <div class="row">
                                @foreach($policies as $policy)
                                <div class="col-md-6 col-lg-4 mb-3">
                                    <div class="card h-100 border">
                                        <div class="card-body">
                                            <h5 class="card-title h6 mb-1">{{ $policy['title'] }}</h5>
                                            <p class="card-text small text-muted text-truncate">{{ $policy['url'] }}</p>
                                            <div class="d-flex flex-wrap gap-2 mb-2">
                                                <span class="badge bg-warning bg-opacity-10 text-warning">
                                                    Priority: {{ $policy['priority'] }}
                                                </span>
                                                <span class="badge bg-info bg-opacity-10 text-info">
                                                    {{ $policy['changefreq'] }}
                                                </span>
                                                <small class="text-muted ms-auto">{{ $policy['lastmod'] }}</small>
                                            </div>
                                            <a href="{{ $policy['url'] }}" target="_blank" class="btn btn-link btn-sm p-0">
                                                <i class="fas fa-external-link-alt"></i> Visit
                                            </a>
                                        </div>
                                    </div>
                                </div>
                                @endforeach
                            </div>
                        </div>
                        @endif
                        
                        <!-- Categories -->
                        @if(isset($categories) && count($categories) > 0)
                        <div class="mb-5">
                            <h3 class="h5 mb-3 pb-2 border-bottom d-flex align-items-center gap-2">
                                <i class="fas fa-folder text-info"></i>
                                Categories ({{ count($categories) }})
                            </h3>
                            <div class="row">
                                @foreach($categories as $category)
                                <div class="col-md-6 col-lg-4 mb-3">
                                    <div class="card h-100 border">
                                        <div class="card-body">
                                            <h5 class="card-title h6 mb-1">{{ $category['title'] }}</h5>
                                            <p class="card-text small text-muted text-truncate">{{ $category['url'] }}</p>
                                            <div class="d-flex flex-wrap gap-2 mb-2">
                                                <span class="badge bg-info bg-opacity-10 text-info">
                                                    Priority: {{ $category['priority'] }}
                                                </span>
                                                <span class="badge bg-secondary bg-opacity-10 text-secondary">
                                                    {{ $category['changefreq'] }}
                                                </span>
                                                <small class="text-muted ms-auto">{{ $category['lastmod'] }}</small>
                                            </div>
                                            <a href="{{ $category['url'] }}" target="_blank" class="btn btn-link btn-sm p-0">
                                                <i class="fas fa-external-link-alt"></i> Visit
                                            </a>
                                        </div>
                                    </div>
                                </div>
                                @endforeach
                            </div>
                        </div>
                        @endif
                        
                    </div>
                </div>
                @endif
                
                <!-- ===== XML SITEMAP ===== -->
                @if(isset($sitemapType) && $sitemapType == 'xml')
                <div class="card shadow-sm">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h2 class="h4 mb-0">XML Sitemap Preview</h2>
                        <div class="btn-group btn-group-sm">
                            <a href="{{ url('/sitemap.xml') }}" target="_blank" class="btn btn-secondary">
                                <i class="fas fa-external-link-alt"></i> View Live
                            </a>
                            <button onclick="copyXml()" class="btn btn-dark">
                                <i class="fas fa-copy"></i> Copy XML
                            </button>
                           
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <pre class="bg-dark text-success p-4 mb-0 overflow-auto" style="max-height: 500px; border-radius: 0;"><code id="xmlContent">{{ $xmlContent ?? '' }}</code></pre>
                    </div>
                </div>
                @endif
                
            </div>
        </div>
    </div>
</div>

<style>
.hover-shadow:hover {
    box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
    transition: box-shadow 0.3s ease;
}
.transition {
    transition: all 0.3s ease;
}
.text-truncate {
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}
</style>

<script>
function copyXml() {
    const xmlContent = document.getElementById('xmlContent');
    const textArea = document.createElement('textarea');
    textArea.value = xmlContent.innerText;
    document.body.appendChild(textArea);
    textArea.select();
    document.execCommand('copy');
    document.body.removeChild(textArea);
    
    // Show temporary notification
    const btn = event.target.closest('button');
    const originalText = btn.innerHTML;
    btn.innerHTML = '<i class="fas fa-check"></i> Copied!';
    setTimeout(() => {
        btn.innerHTML = originalText;
    }, 2000);
}
</script>

@endsection