@extends('user.layouts.app')
@section('meta_section')
@php
$metas = \App\Models\Setting::find(1);

@endphp
<title>@if($metas){{$metas->site_title}}@endif</title>
 <meta name="title" content="@if($metas){{$metas->meta_title}}@endif"/>
  <meta name="description" content="@if($metas){{$metas->meta_desc}}@endif"/>
 <meta name="keywords" content="@if($metas){{$metas->meta_keywords}}@endif"/>
 <meta name="tags" content="@if($metas){{$metas->meta_tags}}@endif"/>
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
    gap: 6px !important;
    padding-top: 0 !important;
    border: none !important;
    border-top: none !important;
    box-shadow: none !important;
    flex-wrap: nowrap !important;
    background: transparent !important;
}

.course-bottom a {
    white-space: nowrap !important;
    padding: 6px 12px !important;
    font-size: 13px !important;
    height: auto !important;
    line-height: 1.4 !important;
    border-radius: 6px !important;
    display: inline-flex !important;
    align-items: center !important;
}

</style>
@endsection
@section('content')
<style>
.policy-card {
    @apply bg-gray-50 rounded-xl p-6 border border-gray-200 hover:border-[#073a89] transition-all duration-300;
}

.policy-section {
    @apply transition-all duration-500;
}

.policy-section.active {
    @apply block;
}

.policy-tab {
    @apply cursor-pointer;
}

/* Smooth scrolling */
html {
    scroll-behavior: smooth;
}

/* Custom list styling */
ul.custom-list {
    @apply space-y-2;
}

ul.custom-list li {
    @apply flex items-start;
}

ul.custom-list li::before {
    content: "•";
    @apply text-[#073a89] font-bold mr-3 mt-0.5;
}

/* Fix for content overflow */
.policy-content {
    overflow-x: hidden;
    width: 100%;
}

.policy-content img,
.policy-content table,
.policy-content iframe,
.policy-content video {
    max-width: 100%;
    height: auto;
}

.policy-content pre,
.policy-content code {
    white-space: pre-wrap;
    word-wrap: break-word;
    overflow-x: auto;
}

.policy-content table {
    display: block;
    overflow-x: auto;
    white-space: nowrap;
}

/* Mobile-specific fixes */
@media (max-width: 768px) {
    .policy-content .prose {
        font-size: 1rem;
        line-height: 1.6;
    }

    .policy-content .prose h1 {
        font-size: 1.5rem;
    }

    .policy-content .prose h2 {
        font-size: 1.25rem;
    }

    .policy-content .prose h3 {
        font-size: 1.125rem;
    }
}
</style>
<!-- breadcrumb -->
      <div class="site-breadcrumb" style="background: url({{asset('assets/images/course-banner.png')}})">
        <div class="container">
          <div class="col-lg-6">
            <div class="course-single-header">
              <div class="top">
                <span class="category c1">Course Details</span>
                <a href="#" class="bookmark" data-bs-toggle="tooltip" data-bs-title="Bookmark"><i class="far fa-bookmark"></i></a>
              </div>
              <h4 class="title">{{$course->course_name}}</h4>
              <p>
                {{ $course->short_description }}
              </p>
              <div class="rating">
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="far fa-star"></i>
                <span class="rating-avg">{{ number_format($averageRating, 1) }}</span>
                <span>({{ $totalReviews }} Reviews)</span>
              </div>
             

              <!--</div>-->
            </div>
          </div>
        </div>
      </div>
      <!-- breadcrumb end -->

      <!-- course-single -->
      <div class="course-single pt-50 pb-80">
        <div class="container">
          <div class="row">
            <div class="col-lg-7 col-xl-8">
              <div class="course-single-wrap">
                <!--  video area -->
                <div class="video-area" style="background-image: url({{asset('assets/images/courses/' . $course->thumbnail_image)}})">
                  <div class="row">
                    <div class="col-lg-12">

                    </div>
                  </div>
                </div>
                <!-- video area end -->

                <!-- course single tab -->
                <div class="course-single-tab">
                  <ul class="nav nav-underline">
                    <li class="nav-item">
                      <button class="nav-link" data-bs-toggle="tab" data-bs-target="#course-tab1" type="button">Description</button>
                    </li>
                    <li class="nav-item">
                      <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#course-tab2" type="button">Curriculum</button>
                    </li>
                    <li class="nav-item">
                <button class="nav-link" data-bs-toggle="tab" data-bs-target="#course-tab3" type="button">
                  Instructor
                  @if(isset($courseInstructors) && $courseInstructors->count() > 1)
                    <span style="background:#063989; color:#fff; font-size:11px;
                                 padding:1px 7px; border-radius:20px; margin-left:4px;">
                      {{ $courseInstructors->count() }}
                    </span>
                  @endif
                </button>
              </li>
                    <li class="nav-item">
                      <button class="nav-link" data-bs-toggle="tab" data-bs-target="#course-tab4" type="button">Review</button>
                    </li>
                  </ul>

                  <div class="tab-content">
                    <!-- tab 1 -->
                    <div class="tab-pane fade" id="course-tab1">
                      <div class="course-details mt-4">
                        <div class="mb-4">
                          <h5 class="mb-10">Description</h5>
                          <p>
                            {!! $course->course_description !!}
                          </p>
                        </div>
                      </div>
                    </div>

                    <!-- tab 2 -->
                    <div class="tab-pane fade active show" id="course-tab2">
                      <div class="course-curriculum mt-4">
                        <div class="accordion accordion-flush" id="course-accordion">
                          <div class="accordion-item">
                            <h2 class="accordion-header">
                              <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#curriculum1">
                                Get Started
                              </button>
                            </h2>
                            <div id="curriculum1" class="accordion-collapse collapse show" data-bs-parent="#course-accordion">
                              <div class="accordion-body">
                                <!--<div class="curriculum-item unlock completed">-->
                                <!--  <div class="left">-->
                                <!--    <h6><i class="fad fa-check-circle"></i> <span>Video:</span> Greetings and Introduction</h6>-->
                                <!--  </div>-->
                                <!--  <div class="right">-->
                                <!--    <span class="duration">12:43</span>-->
                                <!--    <span class="lock"><i class="fad fa-unlock"></i></span>-->
                                <!--  </div>-->
                                <!--</div>-->
                                @foreach($course->curriculums as $curriculum)
                                <div class="curriculum-item unlock">
                                  <div class="left">
                                    <h6>{{$curriculum->title}}</h6>
                                  </div>
                                  <div class="right">
                                    <span class="duration">{{$curriculum->duration}} Weeks</span>
                                    <span class="lock"><i class="fad fa-unlock"></i></span>
                                  </div>
                                </div>
                                 @endforeach
                              </div>
                            </div>
                          </div>

                          <!--<div class="accordion-item">-->
                          <!--  <h2 class="accordion-header">-->
                          <!--    <button-->
                          <!--      class="accordion-button collapsed"-->
                          <!--      type="button"-->
                          <!--      data-bs-toggle="collapse"-->
                          <!--      data-bs-target="#curriculum2"-->
                          <!--    >-->
                          <!--      Course Project Overview-->
                          <!--    </button>-->
                          <!--  </h2>-->
                          <!--  <div id="curriculum2" class="accordion-collapse collapse" data-bs-parent="#course-accordion">-->
                          <!--    <div class="accordion-body">-->
                          <!--      <div class="curriculum-item unlock completed">-->
                          <!--        <div class="left">-->
                          <!--          <h6><i class="fad fa-check-circle"></i> <span>Video:</span> Greetings and Introduction</h6>-->
                          <!--        </div>-->
                          <!--        <div class="right">-->
                          <!--          <span class="duration">12:43</span>-->
                          <!--          <span class="lock"><i class="fad fa-unlock"></i></span>-->
                          <!--        </div>-->
                          <!--      </div>-->
                          <!--      <div class="curriculum-item unlock">-->
                          <!--        <div class="left">-->
                          <!--          <h6><i class="fad fa-play-circle"></i> <span>Video:</span> Greetings and Introduction</h6>-->
                          <!--        </div>-->
                          <!--        <div class="right">-->
                          <!--          <span class="duration">12:43</span>-->
                          <!--          <span class="lock"><i class="fad fa-unlock"></i></span>-->
                          <!--        </div>-->
                          <!--      </div>-->
                          <!--      <div class="curriculum-item unlock">-->
                          <!--        <div class="left">-->
                          <!--          <h6><i class="fad fa-play-circle"></i> <span>Video:</span> Greetings and Introduction</h6>-->
                          <!--        </div>-->
                          <!--        <div class="right">-->
                          <!--          <span class="duration">12:43</span>-->
                          <!--          <span class="lock"><i class="fad fa-unlock"></i></span>-->
                          <!--        </div>-->
                          <!--      </div>-->
                          <!--      <div class="curriculum-item">-->
                          <!--        <div class="left">-->
                          <!--          <h6><i class="fad fa-play-circle"></i> <span>Video:</span> Greetings and Introduction</h6>-->
                          <!--        </div>-->
                          <!--        <div class="right">-->
                          <!--          <span class="duration">12:43</span>-->
                          <!--          <span class="lock"><i class="fad fa-lock"></i></span>-->
                          <!--        </div>-->
                          <!--      </div>-->
                          <!--      <div class="curriculum-item">-->
                          <!--        <div class="left">-->
                          <!--          <h6><i class="fad fa-volume"></i> <span>Audio:</span> Interactive lesson</h6>-->
                          <!--        </div>-->
                          <!--        <div class="right">-->
                          <!--          <span class="duration">12:43</span>-->
                          <!--          <span class="lock"><i class="fad fa-lock"></i></span>-->
                          <!--        </div>-->
                          <!--      </div>-->
                          <!--      <div class="curriculum-item">-->
                          <!--        <div class="left">-->
                          <!--          <h6><i class="fad fa-file-alt"></i> <span>Reading:</span> Web Design &amp; Development</h6>-->
                          <!--        </div>-->
                          <!--        <div class="right">-->
                          <!--          <span class="duration">12:43</span>-->
                          <!--          <span class="lock"><i class="fad fa-lock"></i></span>-->
                          <!--        </div>-->
                          <!--      </div>-->
                          <!--    </div>-->
                          <!--  </div>-->
                          <!--</div>-->

                        </div>
                      </div>
                    </div>

                    <!-- tab 3 -->
                    <div class="tab-pane fade" id="course-tab3">
                <div class="mt-4">

                  @php
                    $instructorsToShow = isset($courseInstructors) && $courseInstructors->count()
                      ? $courseInstructors
                      : collect();
                  @endphp

                  @forelse($instructorsToShow as $inst)

                    {{-- Instructor Profile --}}
                    <div class="course-instructor">

                      {{-- Avatar with initials --}}
                      <div class="instructor-img">
                        <div style="width:110px; height:110px; border-radius:50%;
                                    background:linear-gradient(135deg,#063989,#0e5de0);
                                    display:flex; align-items:center; justify-content:center;
                                    font-size:36px; color:#fff; font-weight:700;">
                          {{ strtoupper(substr($inst['first_name'] ?? 'I', 0, 1)) }}{{ strtoupper(substr($inst['last_name'] ?? '', 0, 1)) }}
                        </div>
                      </div>

                      {{-- Info --}}
                      <div class="instructor-info">
                        <h4>{{ $inst['first_name'] }} {{ $inst['last_name'] }}</h4>
                        <div class="instructor-info-wrap">
                          <div class="rating">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                          </div>
                          <span class="course">
                            <i class="fad fa-book-open"></i>
                            {{ $inst['total_courses'] }} Course{{ $inst['total_courses'] != 1 ? 's' : '' }}
                          </span>
                          <span class="enrolled">
                            <i class="fad fa-user-friends"></i>
                            {{ $inst['total_students'] }} Enrolled
                          </span>
                        </div>
                        <p>Experienced instructor dedicated to helping students build real-world tech skills.</p>
                      </div>
                    </div>

                    

                    {{-- Separator agar multiple instructors hain --}}
                    @if(!$loop->last)
                      <hr style="border:none; border-top:2px dashed #e5e9f5; margin:28px 0;">
                    @endif

                  @empty
                    <div style="text-align:center; padding:48px 20px;">
                      <div style="font-size:52px; margin-bottom:12px;">👨‍🏫</div>
                      <p style="font-size:16px; color:#888;">No instructor assigned to this course yet.</p>
                    </div>
                  @endforelse

                </div>
              </div>

                    <!-- tab 4 -->
                    <div class="tab-pane fade" id="course-tab4">
                        <div class="course-review">
                            <div class="review-wrap mt-4">
                    
                                <!-- review-rating -->
                                <div class="review-rating">
                    
                                    <!-- rating-count -->
                                    <div class="rating-count">
                                        <h2>{{ number_format($averageRating, 1) }}</h2>
                    
                                        <div class="rating-star">
                                            @for($i = 1; $i <= 5; $i++)
                                                @if($i <= floor($averageRating))
                                                    <i class="fas fa-star"></i>
                                                @elseif($i - $averageRating < 1)
                                                    <i class="fas fa-star-half-alt"></i>
                                                @else
                                                    <i class="far fa-star"></i>
                                                @endif
                                            @endfor
                                        </div>
                    
                                        <p>
                                            {{ $totalReviews }}
                                            Student{{ $totalReviews != 1 ? 's' : '' }} Review
                                        </p>
                                    </div>
                    
                                    <!-- rating-range -->
                                    <div class="rating-range">
                                        @foreach($ratingDistribution as $star => $data)
                                        <div class="rating-range-item">
                    
                                            <div class="rating-range-star">
                                                @for($i = 1; $i <= 5; $i++)
                                                    @if($i <= $star)
                                                        <i class="fas fa-star"></i>
                                                    @else
                                                        <i class="far fa-star"></i>
                                                    @endif
                                                @endfor
                                            </div>
                    
                                            <div class="rating-range-bar">
                                                <div class="progress">
                                                    <div class="progress-width"
                                                         style="width: {{ $data['percent'] }}%">
                                                    </div>
                                                </div>
                                            </div>
                    
                                            <div class="rating-range-percentage">
                                                <span>{{ $data['percent'] }}%</span>
                                            </div>
                    
                                        </div>
                                        @endforeach
                                    </div>
                                </div>
                    
                                <!-- review-content -->
                                <div class="review-content">
                                    <h5 class="title">
                                        Reviews ({{ $totalReviews }})
                                    </h5>
                    
                                    @forelse($reviews as $review)
                    
                                    <div class="review-item">
                    
                                        <div class="review-author">
                    
                                            <!-- avatar -->
                                            <div style="
                                                width:50px;
                                                height:50px;
                                                border-radius:50%;
                                                background:linear-gradient(135deg,#063989,#0e5de0);
                                                display:flex;
                                                align-items:center;
                                                justify-content:center;
                                                color:#fff;
                                                font-weight:700;
                                                font-size:18px;
                                                flex-shrink:0;
                                            ">
                                                {{ strtoupper(substr($review->reviewer_name, 0, 1)) }}
                                            </div>
                    
                                            <div class="info">
                    
                                                <div>
                                                    <h6>{{ $review->reviewer_name }}</h6>
                    
                                                    <span>
                                                        <i class="far fa-clock"></i>
                                                        {{ $review->created_at->diffForHumans() }}
                                                    </span>
                                                </div>
                    
                                                <div class="rating">
                                                    @for($i = 1; $i <= 5; $i++)
                                                        @if($i <= $review->rating)
                                                            <i class="fas fa-star"></i>
                                                        @else
                                                            <i class="far fa-star"></i>
                                                        @endif
                                                    @endfor
                                                </div>
                    
                                            </div>
                                        </div>
                    
                                        @if($review->review)
                                            <p>{{ $review->review }}</p>
                                        @endif
                    
                                    </div>
                    
                                    @empty
                    
                                    <div class="text-center py-5">
                                        <i class="fas fa-star fa-3x text-muted mb-3 d-block"
                                           style="opacity:0.3;"></i>
                    
                                        <p class="text-muted">
                                            No reviews yet.
                                        </p>
                                    </div>
                    
                                    @endforelse
                                </div>
                    
                                <!-- review-form -->
                                <div class="review-form">
                                    <h5>Leave A Review</h5>
                    
                                    <p style="color:#888; font-size:14px; margin-bottom:16px;">
                                        To leave a review, please login to your student portal.
                                    </p>
                    
                                    <a href="https://portal.dotbitz.com/student/registration"
                                       class="theme-btn"
                                       target="_blank">
                                        Go to Portal
                                        <i class="fas fa-arrow-right"></i>
                                    </a>
                                </div>
                    
                            </div>
                        </div>
                    </div>
                  </div>
                </div>
                <!-- course single tab end -->
              </div>
            </div>
            <div class="col-lg-5 col-xl-4">
              <!-- course-single-sidebar -->
              <div class="course-single-sidebar">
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
                <span><b>Total Fee</b></span>
               <div class="price-wrap">
                    <div class="price-amount">
                        <span class="original-price">${{$course->course_fee}}</span>
                        <span class="discounted-amount">${{$course->discounted_fee}}</span>
                    </div>
                    <span class="price-off">{{ $percentage }}% Off</span>
                </div>

                <div class="alert alert-info d-flex align-items-center" role="alert">

                    <div style="font-size: 15px;">
                        An additional discount of up to $100 on the total course fee is available for students who have received academic excellence awards, such as High Honors, Honors, or Merit Roll recognition.
                    </div>
                </div>


                @if($months > 0)
                    <div class="alert alert-info mt-2">
                        <strong>Pay as low as ${{ number_format($monthlyFee, 2) }}/month</strong>
                        after {{$percentage}}% discount!
                    </div>
                @endif


                <style>
                 .price-wrap {
                    display: flex;
                    align-items: center;
                    gap: 10px;
                }

                .price-amount {
                    display: flex;
                    align-items: center;
                    gap: 8px;
                }

                .original-price {
                    text-decoration: line-through;
                    color: #999;
                    font-size: 14px !important;
                }

                .discounted-amount {
                    color: #e74c3c;
                    font-weight: bold;
                    font-size: 18px;
                }

                .price-off {
                    background: #e74c3c;
                    color: white;
                    padding: 2px 8px;
                    border-radius: 4px;
                    font-size: 12px;
                    font-weight: bold;
                }
                </style>
                @php
                  $curriculum = \App\Models\CourseCurriculum::where('course_id',$course->id)->first();
                @endphp
                @if(!$curriculum)
                <a href="javascript:;" class="theme-btn"> <span class="far fa-shopping-bag"></span> Coming Soon...</a>
                @else
                <a href="https://portal.dotbitz.com/student/registration"
       target="_blank"
       class="theme-btn"
       style="padding: 5px 10px;font-size: 14px;">
        Enroll Now
    </a>
                @endif
                <div class="more-info">
                  <ul>

                    <li><i class="fad fa-layer-group"></i> Level : <span>{{$course->course_level}}</span></li>
                    <li><i class="fad fa-clock"></i> Duration: <span>{{ $durationText }}</span></li>
                     <li>
                      <i class="fad fa-book"></i> Total Classes:
                      <span>{{ $course->total_classes ? $course->total_classes . ' Classes' : '—' }}</span>
                    </li>
                    <li>
                      <i class="fad fa-clock"></i> Class Hours:
                      <span>{{ $course->course_hours ? $course->course_hours . ' Hours' : '—' }}</span>
                    </li>
                    <li><i class="fad fa-user-friends"></i> Enrolled: <span>{{$student_count}} Students</span></li>
                    <li><i class="fad fa-globe"></i> Language: <span>English</span></li>
                  </ul>
                </div>
                <div class="include">
                  <h5>Course Includes</h5>
                  <ul>
                    <li><i class="fad fa-check-circle"></i> Full Lifetime Access</li>
                    <li><i class="fad fa-check-circle"></i> 35+ Downloadable Resources</li>
                    <li><i class="fad fa-check-circle"></i> Certificate Of Completion</li>
                  </ul>
                </div>
                <div class="share">
                  <h5>Social Share</h5>
                  <div class="share-link">
                    <a href="#"class="facebook"  data-share="facebook"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="twitter" data-share="twitter"><i class="fab fa-x-twitter"></i></a>
                    <a href="#" class="linkedin" data-share="linkedin"><i class="fab fa-linkedin-in"></i></a>
                    <a href="#" class="whatsapp" data-share="whatsapp"><i class="fab fa-whatsapp"></i></a>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- course-single end -->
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
          <div class="course-slider owl-carousel owl-theme wow fadeInUp" data-wow-delay=".25s">
            @foreach($relatedCourses as $index => $course)
            <div class="course-item">
              <span class="course-tag c1">{{$course->course_level}}</span>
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

   <div class="course-stats" style="margin: 10px 0 12px 0; background: #f8fafc; padding: 8px 10px; border-radius: 10px;">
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
            @endforeach
          </div>
        </div>
      </div>
      <!-- course area end -->
<script>
  (function() {
    // Get current page URL and title for sharing
    const getPageTitle = () => document.title;
    const getPageUrl = () => window.location.href;
    
    // Share functions
    function shareFacebook() {
      const url = encodeURIComponent(getPageUrl());
      const shareLink = `https://www.facebook.com/sharer/sharer.php?u=${url}`;
      window.open(shareLink, '_blank', 'noopener,noreferrer,width=600,height=450');
    }

    function shareTwitter() {
      const text = encodeURIComponent(`${getPageTitle()}`);
      const url = encodeURIComponent(getPageUrl());
      const twitterUrl = `https://twitter.com/intent/tweet?text=${text}&url=${url}`;
      window.open(twitterUrl, '_blank', 'width=600,height=450');
    }

    function shareLinkedIn() {
      const url = encodeURIComponent(getPageUrl());
      const linkedinUrl = `https://www.linkedin.com/sharing/share-offsite/?url=${url}`;
      window.open(linkedinUrl, '_blank', 'width=600,height=500');
    }
    function shareWhatsApp() {
      const message = encodeURIComponent(`${getPageTitle()} – ${getPageUrl()}`);
      const whatsappUrl = `https://wa.me/?text=${message}`;
      window.open(whatsappUrl, '_blank', 'noopener,noreferrer');
    }

    // Get all share links
    const facebookBtn = document.querySelector('[data-share="facebook"]');
    const twitterBtn = document.querySelector('[data-share="twitter"]');
    const linkedinBtn = document.querySelector('[data-share="linkedin"]');
    const whatsappBtn = document.querySelector('[data-share="whatsapp"]');

    // Add click event listeners
    if (facebookBtn) {
      facebookBtn.addEventListener('click', (e) => {
        e.preventDefault();
        shareFacebook();
      });
    }

    if (twitterBtn) {
      twitterBtn.addEventListener('click', (e) => {
        e.preventDefault();
        shareTwitter();
      });
    }

    if (linkedinBtn) {
      linkedinBtn.addEventListener('click', (e) => {
        e.preventDefault();
        shareLinkedIn();
      });
    }
    
    if (whatsappBtn) {
      whatsappBtn.addEventListener('click', (e) => {
        e.preventDefault();
        shareWhatsApp();
      });
    }

    // Optional: Add WhatsApp share if you want to include it
    // Just add data-share="whatsapp" to your WhatsApp link
    
  })();
</script>
@endsection

@section('styles')
<style>
    .line-clamp-2 {
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }

    .prose {
        line-height: 1.75;
    }

    .prose p {
        margin-bottom: 1rem;
    }
</style>
@endsection
