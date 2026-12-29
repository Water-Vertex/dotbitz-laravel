 @extends('user.layouts.app')
 @section('meta_section')
@php
$metas = \App\Models\SeoSetting::find(1);

@endphp

<title>@if($metas){{$metas->home_title}}@endif</title>
 <meta name="title" content="@if($metas){{$metas->home_meta_title}}@endif"/>
  <meta name="description" content="@if($metas){{$metas->home_meta_description}}@endif"/>
 <meta name="keywords" content="@if($metas){{$metas->home_meta_keywords}}@endif"/>
 <meta name="tags" content="@if($metas){{$metas->home_meta_tags}}@endif"/>
 @if($metas){!!$metas->home_page_schema!!}@endif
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

 <!-- hero area -->
      <div class="hero-section hs-1">
        <div class="hero-single" style="background-image: url({{asset('assets/images/01.png')}})">
          <div class="container">
            <div class="row">
              <div class="col-md-12 col-lg-6">
                <div class="hero-content">
                  <h6 class="hero-sub-title wow fadeInUp" data-delay=".25s" style="color:#FF6500"><i class="far fa-lightbulb-on"></i> Learn to Code</h6>
                  <h1 class="hero-title wow fadeInRight" data-delay=".50s">The<span class="" style="color:#FF6500"> Best Online</span> Coding School</h1>
                  <p class="wow fadeInLeft" data-delay=".75s">
                    Project-based coding courses — from game design to AI.
                  </p>
                  <div class="hero-btn wow fadeInUp" data-delay="1s">
                    <a href="{{route('user.about')}}" class="theme-btn" style="background: #FECE09 !important;color:#063989">About More<i class="fas fa-arrow-right"></i></a>
                    <a href="https://portal.dotbitz.com/student/registration" target="_blank" class="theme-btn2" style="background: #FECE09 !important;color:#063989">Register Now<i class="fas fa-arrow-right"></i></a>
                  </div>
                </div>
              </div>
              <div class="col-md-12 col-lg-6">
                <div class="hero-info-wrap">
                  <div class="hero-avatar-group">
                    <!--<h6><span>250k +</span> Students</h6>-->
                    <!--<span class="avatar"><img src="{{asset('assets/images/01.jpg')}}" alt="" /></span>-->
                    <!--<span class="avatar"><img src="{{asset('assets/images/02.jpg')}}" alt="" /></span>-->
                    <!--<span class="avatar"><img src="{{asset('assets/images/03.jpg')}}" alt="" /></span>-->
                    <!--<span class="avatar"><img src="{{asset('assets/images/04.jpg')}}" alt="" /></span>-->
                    <!--<span class="avatar"><img src="{{asset('assets/images/05.jpg')}}" alt="" /></span>-->
                  </div>
                  <!--<div class="hero-course-info">-->
                  <!--  <div class="icon">-->
                  <!--    <img src="{{asset('assets/images/course.svg')}}" alt="" />-->
                  <!--  </div>-->
                    <!--<h6 class="title"><span>160+</span> Courses</h6>-->
                  <!--</div>-->
                </div>
                <div class="hero-img">
                  <img class="img-1" src="{{asset('assets/images/hero.png')}}" alt="" />
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- hero area end -->
      <!-- partner area -->
      <!--<div class="partner-area2 negative">-->
      <!--  <div class="col-lg-10 col-xl-9 ms-auto">-->
      <!--    <div class="partner-wrapper">-->
      <!--      <div class="row g-4 align-items-center">-->
      <!--        <div class="col-lg-2">-->
      <!--          <div class="partner-title">-->
      <!--            <h5>Let's check our <span>350+</span> partners</h5>-->
      <!--          </div>-->
      <!--        </div>-->
      <!--        <div class="col-lg-10">-->
      <!--          <div class="partner-slider owl-carousel owl-theme">-->
      <!--            <img src="{{asset('assets/images/partner/01.png')}}" alt="thumb" />-->
      <!--            <img src="{{asset('assets/images/partner/02.png')}}" alt="thumb" />-->
      <!--            <img src="{{asset('assets/images/partner/03.png')}}" alt="thumb" />-->
      <!--            <img src="{{asset('assets/images/partner/04.png')}}" alt="thumb" />-->
      <!--            <img src="{{asset('assets/images/partner/05.png')}}" alt="thumb" />-->
      <!--            <img src="{{asset('assets/images/partner/06.png')}}" alt="thumb" />-->
      <!--            <img src="{{asset('assets/images/partner/07.png')}}" alt="thumb" />-->
      <!--          </div>-->
      <!--        </div>-->
      <!--      </div>-->
      <!--    </div>-->
      <!--  </div>-->
      <!--</div>-->
       <!-- partner area end -->
       <!-- about area -->
      <div class="about-area padding">
        <div class="container">
          <div class="row">
            <div class="col-lg-6">
              <div class="about-left wow fadeInLeft" data-wow-delay=".25s">
                <div class="about-img">
                  <div class="row g-0">
                    <div class="col-6">
                      <img class="img-1" src="{{asset('assets/images/Online-coding-school-near-me.jpg')}}" alt="" />
                    </div>
                    <div class="col-6">
                      <img class="img-2" src="{{asset('assets/images/Online-coding-school.jpg')}}" alt="" />
                    </div>
                  </div>
                </div>
                <div class="about-experience" >
                  <h5 style="color:#063989">10<span>+</span></h5>
                  <p style="color:#063989">Years Of Experience</p>
                </div>
              </div>
            </div>
            <div class="col-lg-6">
              <div class="about-right wow fadeInUp" data-wow-delay=".25s">
                <div class="site-heading mb-3">
                  <span class="site-title-tagline"><i class="far fa-lightbulb-on"></i> Why Choose Dotbitz?</span>
                  <h2 class="site-title"><span class="text-gradient"> Online Coding School</span> for Your Future</h2>
                </div>
                <p class="about-text" style="">
                 Selecting the best <b>Online Coding School</b> can build your future in technology, creativity, and innovation. At <b>DOTBITZ</b>, students learn through online project-based preparation designed for beginners and advanced learners alike. No matter if you want to build websites, mobile apps, games, or discover artificial intelligence, DOTBITZ offers Certified Expert instructor-led <a href="https://dotbitz.com/about-us "><b>Coding Classes Online</b></a> that help students improve real-world coding skills from the comfort of home. People looking for a reliable <a href="https://dotbitz.com/online-coding-school-dublin"><b>Online Coding School Dublin</b></a>or a professional <a href="https://dotbitz.com/online-coding-school-hilliard"><b>Online Coding School Hilliard</b></a> can count on DOTBITZ for interactive lessons, flexible schedules, and future- oriented learning programs for kids, teens, and adults. Start your coding journey today and unlock endless opportunities with DOTBITZ!
                </p>
                <!--<div class="about-content">-->
                <!--  <div class="row g-3">-->
                <!--    <div class="col-md-6">-->
                <!--      <div class="about-item">-->
                <!--        <div class="icon">-->
                <!--          <img src="{{asset('assets/images/learn.svg')}}" alt="" />-->
                <!--        </div>-->
                        <!--<div class="content">-->
                        <!--  <h6>Mentorship</h6>-->
                        <!--  <p>Take a look at our up of the round shows</p>-->
                        <!--</div>-->
                <!--      </div>-->
                <!--    </div>-->
                <!--    <div class="col-md-6">-->
                <!--      <div class="about-item">-->
                <!--        <div class="icon">-->
                <!--          <img src="{{asset('assets/images/support.svg')}}" alt="" />-->
                <!--        </div>-->
                <!--        <div class="content">-->
                <!--          <h6>Real Projects</h6>-->
                <!--          <p>Take a look at our up of the round shows</p>-->
                <!--        </div>-->
                <!--      </div>-->
                <!--    </div>-->
                <!--  </div>-->
                <!--</div>-->
                <a href="https://portal.dotbitz.com/student/registration" class="theme-btn" style="background: #FF6500 !important">Register Now<i class="fas fa-arrow-right"></i></a>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- about area end -->
      <!-- course area -->
      <div class="course-area bg-img padding">
        <div class="container">
          <div class="row">
            <div class="col-lg-7 mx-auto">
              <div class="site-heading text-center wow fadeInDown">
                <span class="site-title-tagline"><i class="far fa-lightbulb-on"></i> Our Courses</span>
                <h2 class="site-title">Our Most Popular <span class="text-gradient">Courses</span></h2>
              </div>
            </div>
          </div>
          <div class="course-slider owl-carousel owl-theme wow fadeInUp">
            @foreach($courses as $index => $course)
            <div class="course-item">
            @php
    $curriculum = \App\Models\CourseCurriculum::where('course_id', $course->id)->get();

    $totalWeeks = $course->total_weeks ?? 0;

    $durationText = '';

    if ($totalWeeks > 0) {
        $totalWeeks = round((float) $totalWeeks);
        $durationText = $totalWeeks . ' Week' . ($totalWeeks != 1 ? 's' : '');
    } else {
        $start = \Carbon\Carbon::parse($course->start_date);
        $end = \Carbon\Carbon::parse($course->end_date);

        $months = $start->diffInMonths($end);
        $durationText = $months . ' Month' . ($months != 1 ? 's' : '');
    }

    $start = \Carbon\Carbon::parse($course->start_date);
    $end = \Carbon\Carbon::parse($course->end_date);
    $months = $start->diffInMonths($end);

    $percentage = 0;

    if ($course->course_fee > 0) {
        $percentage = round((($course->course_fee - $course->discounted_fee) / $course->course_fee) * 100);
    }

    $monthlyFee = $months > 0 ? $course->discounted_fee / $months : $course->discounted_fee;
@endphp
                @if(!$curriculum)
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
            @endforeach
          </div>
        </div>
      </div>
      <!-- course area end -->
      <!-- category area -->
      <div class="category-area padding">
        <div class="container">
          <div class="row">
            <div class="col-lg-7 mx-auto">
              <div class="site-heading text-center wow fadeInDown" data-wow-delay=".25s">
                <span class="site-title-tagline"><i class="far fa-lightbulb-on"></i> Our Category</span>
                <h2 class="site-title">Let's check our <span class="text-gradient">category</span></h2>
              </div>
            </div>
          </div>
          <div class="row g-4 justify-content-center wow fadeInUp" data-wow-delay=".25s">
            <div class="col-6 col-md-4 col-lg-3 col-xl-2">
              <a href="javascript:;" class="category-item">
                <div class="content">
                  <div class="icon">
                    <img src="{{asset('assets/images/icons/development.svg')}}" alt="" />
                  </div>
                  <div class="info">
                    <h6>Development</h6>
                    <!--<p>150 Courses</p>-->
                  </div>
                </div>
              </a>
            </div>
            <div class="col-6 col-md-4 col-lg-3 col-xl-2">
              <a href="javascript:;" class="category-item">
                <div class="content">
                  <div class="icon">
                    <img src="{{asset('assets/images/icons/marketing.svg')}}" alt="" />
                  </div>
                  <div class="info">
                    <h6>Digital Marketing</h6>
                    <!--<p>45 Courses</p>-->
                  </div>
                </div>
              </a>
            </div>
            <div class="col-6 col-md-4 col-lg-3 col-xl-2">
              <a href="javascript:;" class="category-item">
                <div class="content">
                  <div class="icon">
                    <img src="{{asset('assets/images/icons/design.svg')}}" alt="" />
                  </div>
                  <div class="info">
                    <h6>Design</h6>
                    <!--<p>60 Courses</p>-->
                  </div>
                </div>
              </a>
            </div>
            <div class="col-6 col-md-4 col-lg-3 col-xl-2">
              <a href="javascript:;" class="category-item">
                <div class="content">
                  <div class="icon">
                    <img src="{{asset('assets/images/icons/office.svg')}}" alt="" />
                  </div>
                  <div class="info">
                    <h6>Artificial Intelligence</h6>
                    <!--<p>36 Courses</p>-->
                  </div>
                </div>
              </a>
            </div>
            <div class="col-6 col-md-4 col-lg-3 col-xl-2">
              <a href="javascript:;" class="category-item">
                <div class="content">
                  <div class="icon">
                    <img src="{{asset('assets/images/icons/health.svg')}}" alt="" />
                  </div>
                  <div class="info">
                    <h6>Mobile App Development</h6>
                    <!--<p>59 Courses</p>-->
                  </div>
                </div>
              </a>
            </div>
            <div class="col-6 col-md-4 col-lg-3 col-xl-2">
              <a href="javascript:;" class="category-item">
                <div class="content">
                  <div class="icon">
                    <img src="{{asset('assets/images/icons/lifestyle.svg')}}" alt="" />
                  </div>
                  <div class="info">
                    <h6>Machine Learning</h6>
                    <!--<p>65 Courses</p>-->
                  </div>
                </div>
              </a>
            </div>
          </div>
          <div class="col-12 text-center">
            <a href="javascript:;" class="theme-btn mt-5"><span class="fad fa-rotate"></span> All Category</a>
          </div>
        </div>
      </div>
      <!-- category area end -->
       
      <!-- choose area -->
      <!--<div class="choose-area padding">-->
      <!--  <div class="container">-->
      <!--    <div class="row g-4">-->
      <!--      <div class="col-lg-5">-->
      <!--        <div class="choose-content wow fadeInLeft" data-wow-delay=".25s">-->
      <!--          <div class="site-heading mb-0">-->
      <!--            <span class="site-title-tagline"><i class="far fa-lightbulb-on"></i> Why Choose Us</span>-->
      <!--            <h2 class="site-title">Learn. <span class="text-gradient">Build. </span> Grow</h2>-->
      <!--            <p>-->
      <!--              We make learning to code creative, practical, and career-ready. Here's how we bring it to life-->
      <!--            </p>-->
      <!--            <div class="choose-img">-->
      <!--              <img src="{{asset('assets/images/kids3.jpg')}}" alt="" />-->
      <!--            </div>-->
      <!--          </div>-->
      <!--        </div>-->
      <!--      </div>-->
      <!--      <div class="col-lg-7">-->
      <!--        <div class="row g-4 wow fadeInRight" data-wow-delay=".25s">-->
      <!--          <div class="col-lg-6">-->
      <!--            <div class="choose-item">-->

      <!--              <div class="info">-->
      <!--                <h5 style="height:45px">01- Personalized Learning</h5>-->
      <!--                <p>We assess each student's age, interests, and skill level to create a customized, age-appropriate learning path.</p>-->
      <!--              </div>-->
      <!--            </div>-->
      <!--          </div>-->
      <!--          <div class="col-lg-6">-->
      <!--            <div class="choose-item">-->

      <!--              <div class="info">-->
      <!--                <h5 style="height:45px">02- Skill Growth & Career Readiness</h5>-->
      <!--                <p>We focus on building both technical and professional skills, preparing students for future education and tech careers.</p>-->
      <!--              </div>-->
      <!--            </div>-->
      <!--          </div>-->
      <!--          <div class="col-lg-6">-->
      <!--            <div class="choose-item">-->

      <!--              <div class="info">-->
      <!--                <h5 style="height:45px">03- Active, Hands-on Experience</h5>-->
      <!--                <p>Students learn through interactive live sessions, hands-on projects, and real-world challenges, making coding fun and practical.</p>-->
      <!--              </div>-->
      <!--            </div>-->
      <!--          </div>-->
      <!--          <div class="col-lg-6">-->
      <!--            <div class="choose-item">-->

      <!--              <div class="info">-->
      <!--                <h5 style="height:45px">04- Safe and Supportive Environment</h5>-->
      <!--                <p>Our programs provide a mentorship-driven, structured, and supportive space where students can explore, ask questions, and grow confidently.</p>-->
      <!--              </div>-->
      <!--            </div>-->
      <!--          </div>-->
      <!--        </div>-->
      <!--      </div>-->
      <!--    </div>-->
      <!--  </div>-->
      <!--</div>-->
      <!-- choose area end -->
      <!-- feature-area -->
      <div class="feature-area padding">
        <div class="container">
          <div class="feature-wrap">
            <div class="row g-4">
              <div class="col-md-6 col-lg-4">
                <div class="feature-item wow fadeInUp" data-wow-delay=".25s">
                  <div class="feature-content">
                    <span class="count">01</span>
                    <div class="feature-icon">
                      <img src="{{asset('assets/images/course-3.svg')}}" alt="" />
                    </div>
                    <div class="feature-info">
                      <h4>25k Online Course</h4>
                      <p>It is a long established fact that a reader will be distracted by the readable content layout.</p>
                    </div>
                  </div>
                </div>
              </div>
              <div class="col-md-6 col-lg-4">
                <div class="feature-item wow fadeInUp" data-wow-delay=".35s">
                  <div class="feature-content">
                    <span class="count">02</span>
                    <div class="feature-icon">
                      <img src="{{asset('assets/images/instructor-3.svg')}}" alt="" />
                    </div>
                    <div class="feature-info">
                      <h4>Expert Instructors</h4>
                      <p>It is a long established fact that a reader will be distracted by the readable content layout.</p>
                    </div>
                  </div>
                </div>
              </div>
              <div class="col-md-6 col-lg-4">
                <div class="feature-item wow fadeInUp" data-wow-delay=".45s">
                  <div class="feature-content">
                    <span class="count">03</span>
                    <div class="feature-icon">
                      <img src="{{asset('assets/images/lifetime-course.svg')}}" alt="" />
                    </div>
                    <div class="feature-info">
                      <h4>Lifetime Access</h4>
                      <p>It is a long established fact that a reader will be distracted by the readable content layout.</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- feature-area end -->
      <!-- process area -->
      <div class="process-area padding">
        <div class="container">
          <div class="row">
            <div class="col-lg-7 mx-auto">
              <div class="site-heading text-center wow fadeInDown" data-wow-delay=".25s">
                <span class="site-title-tagline"><i class="far fa-lightbulb-on"></i>Learning Progression</span>
                <h2 class="site-title">What Makes <span class="text-gradient">DotBitz </span>Different</h2>
              </div>
            </div>
          </div>
          <div class="process-wrap wow fadeInUp" data-wow-delay=".25s">
            <div class="row g-4">
              <div class="col-md-6 col-xl-4">
                <div class="process-item">
                  <span class="count">01</span>

                  <div class="content" style="height:330px">
                    <h4>Our Junior Level</h4>
                    <p>Our junior teams craft interactive and web-based projects like games, apps, and websites, using HTML, CSS, JavaScript and design. </p>
                  </div>
                </div>
              </div>
              <div class="col-md-6 col-xl-4">
                <div class="process-item">
                  <span class="count">02</span>

                  <div class="content" style="height:330px">
                    <h4>Our Mid Level</h4>
                    <p>At the mid-level, students create complete applications with frontend and backend functionality, incorporating Python, Java, Git, REST APIs, and debugging techniques. They learn online collaboration, teamwork, and real-world development practices, preparing them for more complex projects.</p>
                  </div>
                </div>
              </div>
              <div class="col-md-6 col-xl-4">
                <div class="process-item">
                  <span class="count">03</span>

                  <div class="content" style="height:330px">
                    <h4>Our Senior Level</h4>
                    <p>Senior learners tackle real-world and portfolio projects within professional teams. They master advanced programming languages, database integration, mobile-app development, game development, and agile workflows, while building portfolio projects that meet industry standards, making them fully prepared for internships, freelance work, or high-tech careers..</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- process area end -->
      <!-- faq area -->
      <div class="faq-area padding">
        <div class="container">
          <div class="row">
            <div class="col-lg-12">
              <div class="faq-content wow fadeInUp" data-wow-delay=".25s">
                <div class="site-heading mb-3">
                  <span class="site-title-tagline"><i class="far fa-lightbulb-on"></i> Faq's</span>
                  <h2 class="site-title my-3">General <span class="text-gradient">frequently</span> asked questions</h2>
                </div>
                <p class="mb-3">
                 Got Questions? We’ve Got Answers
                </p>

              </div>
            </div>
            @foreach($faqs as $index => $faq)
            <div class="col-lg-6">
              <div class="accordion wow fadeInRight" data-wow-delay=".25s" id="accordionExample">

                <div class="accordion-item">
                  <h2 class="accordion-header" id="heading{{ $index + 1 }}">
                    <button
                      class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapse{{ $index + 1 }}" aria-expanded="false" aria-controls="collapse{{ $index + 1 }}"
                    >
                      <span><i class="far fa-question"></i></span> {{ $faq->question }}
                    </button>
                  </h2>
                  <div
                    id="collapse{{ $index + 1 }}"
                    class="accordion-collapse collapse"
                    aria-labelledby="heading{{ $index + 1 }}"
                    data-bs-parent="#accordionExample"
                  >
                    <div class="accordion-body">
                     {!! nl2br(e($faq->answer)) !!}
                    </div>
                  </div>
                </div>

              </div>
            </div>
             @endforeach
          </div>
        </div>
      </div>
      <!-- faq area end -->
      <!-- testimonial-area -->
      <div class="testimonial-area ts-bg padding">
        <div class="container">
          <div class="row">
            <div class="col-lg-7 mx-auto">
              <div class="site-heading text-center wow fadeInDown" data-wow-delay=".25s">
                <span class="site-title-tagline"><i class="far fa-lightbulb-on"></i> Testimonials</span>
                <h2 class="site-title">What Our Client <span class="text-gradient">Say's About Us</span></h2>
              </div>
            </div>
          </div>
          <div class="testimonial-slider owl-carousel owl-theme wow fadeInUp" data-wow-delay=".25s">
            <div class="testimonial-item">
              <div class="content">
                <div class="icon">
                  <img src="assets/img/icon/quote.svg" alt="" />
                </div>
                <div class="rating">
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                </div>
                <div class="quote">
                  <p>
                    “DOTBITZ has completely changed the way I learn online. The courses are well-structured, easy to follow, and packed with practical knowledge. I was able to upgrade my skills much faster than expected.
                  </p>
                </div>
                <div class="author">
                  <div class="author-img">
                    <img src="assets/img/testimonial/01.jpg" alt="" />
                  </div>
                  <div class="author-info">
                    <h5>Niesha Phips</h5>
                    <p>Student</p>
                  </div>
                </div>
              </div>
            </div>
            <div class="testimonial-item">
              <div class="content">
                <div class="icon">
                  <img src="assets/img/icon/quote.svg" alt="" />
                </div>
                <div class="rating">
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                </div>
                <div class="quote">
                  <p>
                    As a student, I love how DOTBITZ provides a smooth and distraction-free learning experience. The dashboard, course tracking, and progress system keep me motivated throughout my learning journey.
                  </p>
                </div>
                <div class="author">
                  <div class="author-img">
                    <img src="assets/img/testimonial/02.jpg" alt="" />
                  </div>
                  <div class="author-info">
                    <h5>Eugene Ivan</h5>
                    <p>Student</p>
                  </div>
                </div>
              </div>
            </div>
            <div class="testimonial-item">
              <div class="content">
                <div class="icon">
                  <img src="assets/img/icon/quote.svg" alt="" />
                </div>
                <div class="rating">
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                </div>
                <div class="quote">
                  <p>
                    DOTBITZ offers high-quality courses with real-world examples. The instructors explain complex topics in a simple way, making it perfect for beginners as well as professionals looking to upskill.
                  </p>
                </div>
                <div class="author">
                  <div class="author-img">
                    <img src="assets/img/testimonial/03.jpg" alt="" />
                  </div>
                  <div class="author-info">
                    <h5>Emily Carter</h5>
                    <p>Parent</p>
                  </div>
                </div>
              </div>
            </div>
            <div class="testimonial-item">
              <div class="content">
                <div class="icon">
                  <img src="assets/img/icon/quote.svg" alt="" />
                </div>
                <div class="rating">
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                </div>
                <div class="quote">
                  <p>
                    The platform is fast, modern, and very easy to use. From enrolling in courses to tracking progress, everything is seamless. DOTBITZ truly feels like a premium learning platform in town.
                  </p>
                </div>
                <div class="author">
                  <div class="author-img">
                    <img src="assets/img/testimonial/04.jpg" alt="" />
                  </div>
                  <div class="author-info">
                    <h5>Sophia Williams</h5>
                    <p>Guardian</p>
                  </div>
                </div>
              </div>
            </div>

          </div>
        </div>
      </div>
      <!-- testimonial-area end -->
      
 @endsection
 @section('scripts')
    <!-- Swiper JS -->
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>

    window.addEventListener('load', function() {
    @if($remainingSeats > 0)
        var modalElement = document.getElementById('preRegistrationModal');
        if (modalElement) {
            var myModal = new bootstrap.Modal(modalElement, {
                backdrop: true,
                keyboard: true
            });
            myModal.show();
            
            // ✅ Force z-index fix
            setTimeout(function() {
                var backdrop = document.querySelector('.modal-backdrop');
                if (backdrop) {
                    backdrop.style.zIndex = '1040';
                }
                modalElement.style.zIndex = '1050';
            }, 300);
        }
    @endif
});
    // Initialize Swiper (only once)
    if (document.querySelector('.course-slider')) {
        new Swiper('.course-slider', {
            slidesPerView: 1,
            spaceBetween: 20,
            loop: true,
            autoplay: {
                delay: 5000,
                disableOnInteraction: false,
            },
            breakpoints: {
                640: { slidesPerView: 1, spaceBetween: 20 },
                768: { slidesPerView: 2, spaceBetween: 30 },
                1024: { slidesPerView: 3, spaceBetween: 30 }
            },
            pagination: {
                el: '.swiper-pagination',
                clickable: true,
            },
            navigation: {
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev',
            },
        });
    }

     document.addEventListener('DOMContentLoaded', function() {
        // Initialize Swiper
        const coursesSwiper = new Swiper('.coursesSwiper', {
            // Optional parameters
            slidesPerView: 1,
            spaceBetween: 20,
            loop: true,
            autoplay: {
                delay: 5000,
                disableOnInteraction: false,
            },

            // Responsive breakpoints
            breakpoints: {
                640: {
                    slidesPerView: 1,
                    spaceBetween: 20
                },
                768: {
                    slidesPerView: 2,
                    spaceBetween: 30
                },
                1024: {
                    slidesPerView: 3,
                    spaceBetween: 30
                }
            },

            // If we need pagination
            pagination: {
                el: '.swiper-pagination',
                clickable: true,
                dynamicBullets: true,
            },

            // Navigation arrows
            navigation: {
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev',
            },
        });
    });
</script>
 @endsection