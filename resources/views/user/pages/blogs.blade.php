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
@section('content')
<div class="site-breadcrumb"  style="background: url({{asset('assets/images/course-banner.png')}})">
    <div class="container">
      <h2 class="breadcrumb-title">Our Blog</h2>
      <ul class="breadcrumb-menu">
        <li><a href="index.html">Home</a></li>
        <li class="active">Our Blogs</li>
      </ul>
    </div>
</div>
<div class="blog-area py-120">
        <div class="container">
          <div class="row">
            <div class="col-lg-6 mx-auto">
              <div class="site-heading text-center wow fadeInDown" data-wow-delay=".25s" style="visibility: visible; animation-delay: 0.25s; animation-name: fadeInDown;">
                <span class="site-title-tagline"><i class="far fa-lightbulb-on"></i> Our Blog</span>
                <h2 class="site-title">Our Latest News <span class="text-gradient">And Blog</span></h2>
              </div>
            </div>
          </div>
          <div class="row g-4">
              @foreach($blogs as $blog)
            <div class="col-md-6 col-lg-4">
              <div class="blog-item wow fadeInUp" data-wow-delay=".25s" style="visibility: visible; animation-delay: 0.25s; animation-name: fadeInUp;">
                <!--<div class="blog-date">Aug 20, 2025</div>-->
                <div class="blog-img">
                  <img src="{{asset('assets/images/blogs')}}/{{$blog->image}}" alt="Thumb">
                </div>
                
                <div class="blog-info">
                  <h4 class="blog-title">
                    <a href="{{route('user.blog.details',$blog->slug)}}">{{$blog->name}}</a>
                  </h4>
                  <a class="theme-btn" href="{{route('user.blog.details',$blog->slug)}}">Read More<i class="fas fa-arrow-right"></i></a>
                </div>
              </div>
            </div>
            @endforeach
          </div>
          
        </div>
      </div>
@endsection
