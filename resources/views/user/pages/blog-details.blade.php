@extends('user.layouts.app')
@section('meta_section')

<title>{{$blog->title}}</title>
 <meta name="title" content="@if($blog){{$blog->meta_title}}@endif"/>
  <meta name="description" content="@if($blog){{$blog->meta_description}}@endif"/>
 <meta name="keywords" content="@if($blog){{$blog->meta_keywords}}@endif"/>
 <meta name="tags" content="@if($blog){{$blog->meta_tags}}@endif"/>
@endsection
@section('content')
<div class="site-breadcrumb"  style="background: url({{asset('assets/images/course-banner.png')}})">
    <div class="container">
      <h2 class="breadcrumb-title">{{$blog->name}}</h2>
      <ul class="breadcrumb-menu">
        <li><a href="index.html">Home</a></li>
        <li class="active">{{$blog->slug}}</li>
      </ul>
    </div>
</div>
<div class="blog-single py-120">
        <div class="container">
          <div class="row g-4">
            <div class="col-lg-8">
              <div class="blog-single-wrap">
                <div class="blog-single-content">
                  <div class="blog-thumb-img">
                    <img src="{{asset('assets/images/blogs')}}/{{$blog->image}}" alt="thumb">
                  </div>
                  <div class="blog-info">
                    <!--<div class="blog-meta">-->
                    <!--  <div class="blog-meta-left">-->
                    <!--    <ul>-->
                    <!--      <li><i class="far fa-user-tie-hair"></i><a href="#">Jean R Gunter</a></li>-->
                    <!--      <li><i class="far fa-comments"></i>3.2k Comments</li>-->
                    <!--      <li><i class="far fa-thumbs-up"></i>1.4k Like</li>-->
                    <!--    </ul>-->
                    <!--  </div>-->
                    <!--  <div class="blog-meta-right">-->
                    <!--    <a href="#" class="share-link"><i class="far fa-share-alt"></i>Share</a>-->
                    <!--  </div>-->
                    <!--</div>-->
                    <div class="blog-details">
                      <h3 class="blog-details-title mb-20">{{$blog->name}}</h3>
                      {!! $blog->description !!}
                    </div>
                    <!--<div class="blog-author">-->
                    <!--  <div class="blog-author-img">-->
                    <!--    <img src="assets/img/blog/author.jpg" alt="">-->
                    <!--  </div>-->
                    <!--  <div class="author-info">-->
                    <!--    <h6>Author</h6>-->
                    <!--    <h3 class="author-name">Shelly Frederick</h3>-->
                    <!--    <p>-->
                    <!--      It is a long established fact that a reader will be distracted by the abcd readable content of a page when looking-->
                    <!--      at its layout that more less.-->
                    <!--    </p>-->
                    <!--    <div class="author-social">-->
                    <!--      <a href="#"><i class="fab fa-facebook-f"></i></a>-->
                    <!--      <a href="#"><i class="fab fa-x-twitter"></i></a>-->
                    <!--      <a href="#"><i class="fab fa-instagram"></i></a>-->
                    <!--      <a href="#"><i class="fab fa-whatsapp"></i></a>-->
                    <!--      <a href="#"><i class="fab fa-youtube"></i></a>-->
                    <!--    </div>-->
                    <!--  </div>-->
                    <!--</div>-->
                  </div>
                  <!--<div class="blog-comment">-->
                  <!--  <h3>Comments (20)</h3>-->
                  <!--  <div class="blog-comment-wrap">-->
                  <!--    <div class="blog-comment-item">-->
                  <!--      <img src="assets/img/blog/com-1.jpg" alt="thumb">-->
                  <!--      <div class="blog-comment-content">-->
                  <!--        <h5>Rosa Fossum</h5>-->
                  <!--        <span><i class="far fa-clock"></i> Aug 23, 2025</span>-->
                  <!--        <p>-->
                  <!--          There are many variations of passages the majority have suffered in some injected humour or randomised words-->
                  <!--          which don't look even slightly believable.-->
                  <!--        </p>-->
                  <!--        <a href="#"><i class="far fa-reply"></i> Reply</a>-->
                  <!--      </div>-->
                  <!--    </div>-->
                  <!--    <div class="blog-comment-item reply">-->
                  <!--      <img src="assets/img/blog/com-2.jpg" alt="thumb">-->
                  <!--      <div class="blog-comment-content">-->
                  <!--        <h5>Timothy Stone</h5>-->
                  <!--        <span><i class="far fa-clock"></i> Aug 23, 2025</span>-->
                  <!--        <p>-->
                  <!--          There are many variations of passages the majority have suffered in some injected humour or randomised words-->
                  <!--          which don't look even slightly believable.-->
                  <!--        </p>-->
                  <!--        <a href="#"><i class="far fa-reply"></i> Reply</a>-->
                  <!--      </div>-->
                  <!--    </div>-->
                  <!--    <div class="blog-comment-item">-->
                  <!--      <img src="assets/img/blog/com-3.jpg" alt="thumb">-->
                  <!--      <div class="blog-comment-content">-->
                  <!--        <h5>Stacey Anthony</h5>-->
                  <!--        <span><i class="far fa-clock"></i> Aug 23, 2025</span>-->
                  <!--        <p>-->
                  <!--          There are many variations of passages the majority have suffered in some injected humour or randomised words-->
                  <!--          which don't look even slightly believable.-->
                  <!--        </p>-->
                  <!--        <a href="#"><i class="far fa-reply"></i> Reply</a>-->
                  <!--      </div>-->
                  <!--    </div>-->
                  <!--  </div>-->
                  <!--  <div class="blog-comment-form">-->
                  <!--    <h3>Leave A Comment</h3>-->
                  <!--    <form action="#">-->
                  <!--      <div class="row">-->
                  <!--        <div class="col-md-6">-->
                  <!--          <div class="form-group">-->
                  <!--            <div class="form-icon">-->
                  <!--              <i class="far fa-user-tie"></i>-->
                  <!--              <input type="text" class="form-control" name="name" placeholder="Your Name*" required="">-->
                  <!--            </div>-->
                  <!--          </div>-->
                  <!--        </div>-->
                  <!--        <div class="col-md-6">-->
                  <!--          <div class="form-group">-->
                  <!--            <div class="form-icon">-->
                  <!--              <i class="far fa-envelope"></i>-->
                  <!--              <input type="email" class="form-control" name="email" placeholder="Your Email*" required="">-->
                  <!--            </div>-->
                  <!--          </div>-->
                  <!--        </div>-->
                  <!--        <div class="col-md-12">-->
                  <!--          <div class="form-group">-->
                  <!--            <div class="form-icon">-->
                  <!--              <i class="far fa-pen"></i>-->
                  <!--              <textarea name="message" cols="30" rows="5" class="form-control" placeholder="Your Comment*" required=""></textarea>-->
                  <!--            </div>-->
                  <!--          </div>-->
                  <!--          <button type="submit" class="theme-btn">Post Comment <i class="far fa-paper-plane"></i></button>-->
                  <!--        </div>-->
                  <!--      </div>-->
                  <!--    </form>-->
                  <!--  </div>-->
                  <!--</div>-->
                </div>
              </div>
            </div>
            <div class="col-lg-4">
              <aside class="blog-sidebar">
                <!-- search-->
                <div class="widget search">
                  <h5 class="widget-title">Search</h5>
                  <div class="search-form">
                    <form action="#">
                      <div class="form-group">
                        <input type="text" class="form-control" placeholder="Search Here...">
                        <button type="submit"><i class="far fa-search"></i></button>
                      </div>
                    </form>
                  </div>
                </div>

                <!-- category -->
                <!--<div class="widget category">-->
                <!--  <h5 class="widget-title">Category</h5>-->
                <!--  <div class="category-list">-->
                <!--    <a href="#"><i class="far fa-arrow-right"></i>Digital Marketing<span>(10)</span></a>-->
                <!--    <a href="#"><i class="far fa-arrow-right"></i>Online Education<span>(15)</span></a>-->
                <!--    <a href="#"><i class="far fa-arrow-right"></i>Video And Tips<span>(20)</span></a>-->
                <!--    <a href="#"><i class="far fa-arrow-right"></i>UI/UX Design<span>(30)</span></a>-->
                <!--    <a href="#"><i class="far fa-arrow-right"></i>Web Development<span>(25)</span></a>-->
                <!--  </div>-->
                <!--</div>-->

                <!-- recent post -->
                <div class="widget recent-post">
                  <h5 class="widget-title">Recent Post</h5>
                  @foreach($blogs as $blogItem)
                  <div class="recent-post-item">
                    <div class="recent-post-img">
                      <img src="{{asset('assets/images/blogs')}}/{{$blogItem->image}}" alt="thumb">
                    </div>
                    <div class="recent-post-info">
                      <h6><a href="{{route('user.blog.details',$blog->slug)}}">{{$blogItem->name}}</a></h6>
                      <!--<span><i class="far fa-clock"></i>Aug 23, 2025</span>-->
                    </div>
                  </div>
                  @endforeach
                </div>

               
              </aside>
            </div>
          </div>
        </div>
      </div>
@endsection