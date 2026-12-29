<footer class="footer-area">
      
      <div class="footer-widget">
        <div class="container">
          <div class="footer-widget-wrap pt-40 pb-40">
            <div class="row g-4">
              <div class="col-lg-5">
                <div class="footer-widget-box about-us">
                  <a href="{{route('user.home')}}" class="footer-logo">
                    <img src="@if($settings){{asset('assets/settings/logo/')}}/{{$settings->footer_logo}}@endif" alt="" />
                  </a>
                  <p class="mb-3">
                    @if($settings){{$settings->about}}@endif
                  </p>

                  <div class="footer-newsletter">
                    <h6>Subscribe Our Newsletter</h6>
                    <div class="newsletter-form">
                      <form action="#">
                        <div class="form-group">
                          <div class="form-icon">
                            <i class="far fa-envelopes"></i>
                            <input type="email" class="form-control" placeholder="Your Email" />
                            <button class="theme-btn" type="submit">Subscribe <span class="far fa-paper-plane"></span></button>
                          </div>
                        </div>
                      </form>
                    </div>
                  </div>
                </div>
              </div>
              <div class="col-6 col-lg-2">
                <div class="footer-widget-box list">
                  <h4 class="footer-widget-title">Company</h4>
                  <ul class="footer-list">
                    <li>
                      <a href="{{route('user.about')}}"><i class="far fa-angle-double-right"></i>About Us</a>
                    </li>
                    <li>
                      <a href="{{route('user.faq')}}"><i class="far fa-angle-double-right"></i>FAQs</a>
                    </li>
                    <li>
                      <a href="{{route('user.contact')}}"><i class="far fa-angle-double-right"></i>Contact Us</a>
                    </li>
                    <li>
                      <a href="sitemap.xml" target="_blank"><i class="far fa-angle-double-right"></i>Sitemap XML</a>
                    </li>
                     <li>
                      <a href="{{route('sitemap.html')}}" target="_blank"><i class="far fa-angle-double-right"></i>Sitemap Html</a>
                    </li>
                  </ul>
                </div>
              </div>
              <div class="col-6 col-lg-2">
                <div class="footer-widget-box list">
                  <h4 class="footer-widget-title">Informations</h4>
                  <ul class="footer-list">
                    @php
                        $policies = \App\Models\Policy::all();
                    @endphp
                    @foreach($policies as $policy)
                    <li>
                      <a href="{{route('user.policy', $policy->slug)}}"><i class="far fa-angle-double-right"></i>{{$policy->title}}</a>
                    </li>
                    @endforeach
                  </ul>
                </div>
              </div>
              <div class="col-lg-3">
                <div class="footer-widget-box">
                  <h4 class="footer-widget-title">Get In Touch</h4>
                  <ul class="footer-contact">
                    <li>
                      <div class="icon">
                        <i class="far fa-location-dot"></i>
                      </div>
                      <div class="content">
                        <h6>Our Address</h6>
                        <p>@if($settings){{$settings->address}}@endif</p>
                      </div>
                    </li>
                    <li>
                      <div class="icon">
                        <i class="far fa-phone"></i>
                      </div>
                      <div class="content">
                        <h6>Call Us</h6>
                        <a href="tel:@if($settings){{$settings->phone}}@endif">@if($settings){{$settings->phone}}@endif</a>
                      </div>
                    </li>
                    <li>
                      <div class="icon">
                        <i class="far fa-envelope"></i>
                      </div>
                      <div class="content">
                        <h6>Mail Us</h6>
                        <a href="mailto:@if($settings){{$settings->email}}@endif"><span class="" >@if($settings){{$settings->email}}@endif</span></a>
                      </div>
                    </li>
                    <li>
                        <a href="https://www.trustpilot.com/review/dotbitz.com" target="_blank"><img src="{{asset('assets/images/trustpilot-copy.jpg')}}" style="width:200px"/></a>
                    </li>
                  </ul>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div class="container">
        <div class="copyright">
          <div class="row">
            <div class="col-md-6 align-self-center">
              <p class="copyright-text">&copy; Copyright <span id="date"></span> <a href="#"> Dotbitz </a> All Rights Reserved.</p>
              
            </div>
            
            
            <div class="col-md-6 align-self-center">
                
              <ul class="footer-social">
                <li>
                  <a href="@if($settings){{$settings->facebook}}@endif"><i class="fab fa-facebook-f"></i></a>
                </li>
                <li>
                  <a href="@if($settings){{$settings->instagram}}@endif"><i class="fab fa-instagram"></i></a>
                </li>
                <li>
                  <a href="@if($settings){{$settings->pinterest}}@endif"><i class="fab fa-pinterest"></i></a>
                </li>
                <!--<li>-->
                  <a href="@if($settings){{$settings->linkedin}}@endif"><i class="fab fa-linked-in"></i></a>
                <!--</li>-->
              </ul>
            </div>
          </div>
        </div>
      </div>
    </footer>
