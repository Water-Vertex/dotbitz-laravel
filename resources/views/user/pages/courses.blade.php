@extends('user.layouts.app')
@section('styles')
@section('meta_section')
@php
$metas = \App\Models\SeoSetting::find(1);
@endphp
<title>@if($metas){{$metas->course_title}}@endif</title>
 <meta name="title" content="@if($metas){{$metas->course_meta_title}}@endif"/>
  <meta name="description" content="@if($metas){{$metas->course_meta_description}}@endif"/>
 <meta name="keywords" content="@if($metas){{$metas->course_meta_keywords}}@endif"/>
 <meta name="tags" content="@if($metas){{$metas->course_meta_tags}}@endif"/>
 @if($metas){!!$metas->course_page_schema!!}@endif
@endsection
@endsection
@section('styles')
<style>
.course-item {
    display: flex;
    flex-direction: column;
}

.course-content {
    display: flex;
    flex-direction: column;
    flex: 1;
    padding: 15px;
}

.course-info {
    flex: 1;
    border: none !important;
    border-bottom: none !important;
    padding-bottom: 0 !important;
    margin-bottom: 0 !important;
}

.course-info p {
    border: none !important;
    border-bottom: none !important;
    margin-bottom: 0 !important;
    padding-bottom: 0 !important;
}

.course-stats {
    border: none !important;
    border-bottom: none !important;
    box-shadow: none !important;
    margin-bottom: 0 !important;
    padding-bottom: 0 !important;
}

.course-stats div {
    border: none !important;
    border-bottom: none !important;
    border-top: none !important;
}

.course-bottom {
    margin-top: 10px !important;
    display: flex !important;
    gap: 8px !important;
    padding-top: 0 !important;
    border: none !important;
    border-top: none !important;
    box-shadow: none !important;
    flex-wrap: nowrap !important;
    background: transparent !important;
    align-items: center !important;
}

.course-bottom .theme-btn {
    padding: 8px 16px !important;
    font-size: 13px !important;
    height: auto !important;
    min-height: unset !important;
    max-height: unset !important;
    line-height: 1.4 !important;
    border-radius: 6px !important;
    width: auto !important;
    min-width: unset !important;
    display: inline-flex !important;
    align-items: center !important;
    white-space: nowrap !important;
}
</style>
@endsection
@section('content')
<div class="site-breadcrumb" style="background: url({{asset('assets/images/course-banner.png')}})">
    <div class="container">
        <h2 class="breadcrumb-title">Courses</h2>
        <ul class="breadcrumb-menu">
        <li><a href="{{ route('user.home') }}">Home</a></li>
        <li class="active">Courses</li>
        </ul>
    </div>
</div>


<!-- course area -->
      <div class="course-area bg-img py-80">
        <div class="container">
          <div class="row">
            <div class="col-lg-7 mx-auto">
              <div class="site-heading text-center wow fadeInDown" data-wow-delay=".25s">
                <span class="site-title-tagline"><i class="far fa-lightbulb-on"></i> Our Courses</span>
                <h2 class="site-title">Our Most Popular <span class="text-gradient">Courses</span></h2>
              </div>
            </div>
          </div>
          <div class="row g-4" data-wow-delay=".25s">
            @foreach($courses as $index => $course)
           <div class="col-lg-4 col-md-6">
             <div class="course-item">
              @php
                  $curriculum = \App\Models\CourseCurriculum::where('course_id',$course->id)->get();
              @endphp
                @if($curriculum->isEmpty())
                    <span class="course-tag c1">Coming soon...</span>
                @else
                <span class="course-tag c1">{{$course->course_level}}</span>
                @endif
              <div class="course-img">
                <a href="{{ route('user.course.details', $course->slug) }}"><img src="{{asset('assets/images/courses/' . $course->thumbnail_image)}}" alt="" /></a>
              </div>
              <div class="course-content">
                {{-- <div class="course-meta">
                  <span class="category c1">Development</span>
                  <div class="rating">
                    <i class="fas fa-star"></i>
                    <span>3.5k</span>
                  </div>
                </div> --}}
                <h4 class="course-title" style="height:45px"><a href="{{ route('user.course.details', $course->slug) }}">{{$course->course_name}}</a></h4>
                 <div class="course-info">
    <p style="overflow: hidden; text-overflow: ellipsis; display: -webkit-box; -webkit-line-clamp: 4; -webkit-box-orient: vertical; font-size: 14px; color: #666; margin-bottom: 0;">
        {{$course->short_description}}
    </p>
     @php
    // Use the pre-calculated total_weeks from the controller
    $totalWeeks = $course->total_weeks ?? 0;
    
    $durationText = '';
    if ($totalWeeks > 0) {
        $durationText = $totalWeeks . ' Week' . ($totalWeeks != 1 ? 's' : '');
    } else {
        // Fallback to months calculation only if no weeks data
        $start = \Carbon\Carbon::parse($course->start_date);
        $end = \Carbon\Carbon::parse($course->end_date);
        $months = $start->diffInMonths($end);
        $durationText = $months . ' Month' . ($months != 1 ? 's' : '');
    }
    
    // Calculate months for pricing (keep this as is)
    $start = \Carbon\Carbon::parse($course->start_date);
    $end = \Carbon\Carbon::parse($course->end_date);
    $months = $start->diffInMonths($end);
    $percentage = 0;
    if ($course->course_fee > 0) {
        $percentage = round((($course->course_fee - $course->discounted_fee) / $course->course_fee) * 100);
    }
    $monthlyFee = $months > 0 ? $course->discounted_fee / $months : $course->discounted_fee;
@endphp

<div class="course-stats" style="margin: 10px 0 12px 0; background: #eaf1f7; padding: 8px 10px; border-radius: 10px;">
    {{-- Line 1: Classes & Hours --}}
    <div style="display: flex; gap: 16px; margin-bottom: 6px;">
        <span style="display: flex; align-items: center; gap: 5px; font-size: 13px; color: #444;">
            <i class="fad fa-book-open-reader" style="color:#063989;"></i>
            {{ $course->total_classes ? $course->total_classes . ' Classes' : '—' }}
        </span>
        <span style="display: flex; align-items: center; gap: 5px; font-size: 13px; color: #444;">
            <i class="fad fa-clock-rotate-left" style="color:#063989;"></i>
            {{ $course->course_hours ? $course->course_hours . ' Hours' : '—' }} 
        </span>
    </div>
   {{-- Line 2: Duration & Price --}}
<div style="display: flex; gap: 16px; align-items: center;">
    <span style="display: flex; align-items: center; gap: 5px; font-size: 13px; color: #444;">
        <i class="fad fa-calendar" style="color:#063989; font-size: 13px;"></i>
       {{ $durationText }}
    </span>
    <!--<span style="font-size: 13px; color: #063989; font-weight: 700;">-->
    <!--  <i class="fad fa-tag" style="color:#063989; font-size: 13px;"></i>  ${{ number_format($course->course_fee, 0) }}-->
    <!--</span>-->
    <div class="course-price">
        <i class="fad fa-tag" style="color:#063989; font-size: 13px;"></i> 
                   <b> <del style="font-size:12px">${{ number_format($course->course_fee, 0) }}</del>
                    <span>${{ number_format($course->discounted_fee, 0) }}</span></b>
                  </div>
</div>
</div>
</div>

<div class="course-bottom">
    <a href="https://portal.dotbitz.com/student/registration"
       target="_blank"
       class="theme-btn enrollbtn">
        Enroll Now
    </a>
    @if(!Str::contains($course->course_name, 'DotStart'))
    <a href="{{route('user.book-assessment',$course->id)}}"
       class="theme-btn"
       style="background: #FECE09 !important; color:#063989;">
        Book Assessment
    </a>
    @endif
</div>
              </div>
            </div>
           </div>
            @endforeach
          </div>
        </div>
      </div>
      <!-- course area end -->
@endsection

@section('scripts')
<script>
$(document).ready(function () {

    // function to set active tab UI
    function setActiveTab($btn) {
        $('.filter-btn')
            .removeClass('active-tab')
            .css({
                "background-color": "#9CA3AF", // gray-400
                "color": "#fff"
            });

        $btn
            .addClass('active-tab')
            .css({
                "background-color": "#FF6500", // orange
                "color": "#fff"
            });
    }

    // Default Active = All Courses
    setActiveTab($('.filter-btn[data-level="all"]'));

    // Filter courses by level
    $('.filter-btn').on('click', function () {
        const level = $(this).data('level');

        // Active Tab Styling
        setActiveTab($(this));

        // Filter Cards
        let visibleCount = 0;

        $('.course-card').each(function () {
            const cardLevel = $(this).data('level');

            if (level === 'all' || cardLevel === level) {
                $(this).fadeIn(300);
                visibleCount++;
            } else {
                $(this).fadeOut(300);
            }
        });

        // No results logic
        if (visibleCount === 0) {
            $('#no-results').fadeIn(300);
            $('#courses-container').fadeOut(300);
        } else {
            $('#no-results').fadeOut(300);
            $('#courses-container').fadeIn(300);
        }
    });

});
</script>
@endsection
