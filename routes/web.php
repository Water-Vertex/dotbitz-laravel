<?php

use App\Http\Controllers\User\HomeController;
use App\Http\Controllers\Api\ReviewController;
use App\Http\Controllers\Api\SitemapController;
use Illuminate\Support\Facades\Route;


Route::get('/', [HomeController::class, 'index'])->name('user.home');

Route::get('/about-us', [HomeController::class, 'about'])->name('user.about');
Route::get('/contact-us', [HomeController::class, 'contact'])->name('user.contact');
Route::post('/contact-us', [HomeController::class, 'storeContact'])->name('contact.store');
Route::get('/faq', [HomeController::class, 'faq'])->name('user.faq');
Route::get('/blogs', [HomeController::class, 'Blogs'])->name('user.blogs');
Route::get('/blog/{slug}', [HomeController::class, 'blogDetail'])->name('user.blog.details');
Route::get('/courses', [HomeController::class, 'courses'])->name('user.courses');
Route::get('/course/{slug}', [HomeController::class, 'courseDetails'])->name('user.course.details');
Route::post('/store-appointment', [HomeController::class, 'storeAppointment'])->name('appointment.store');
Route::post('/store-assessment', [HomeController::class, 'storeAssessmentQuery'])->name('assessment.store');
Route::view('/privacy-policy','user.pages.privacy-policy')->name('privacy-policy');
Route::view('/terms-of-service','user.pages.terms-of-service')->name('terms-of-service');
Route::view('/cookie-policy','user.pages.cookie-policy')->name('cookie-policy');
Route::get('/policy/{slug}', [HomeController::class, 'Policy'])->name('user.policy');
Route::get('/book-assessment/{id}', [HomeController::class, 'BookAssessment'])->name('user.book-assessment');
Route::get('/book-free-appointment', [HomeController::class, 'BookFreeAppointment'])->name('user.book-free-appointment');
Route::get('/pre-registration', [HomeController::class, 'PreRegistration'])->name('user.pre-registration');
Route::post('/store-pre-register', [HomeController::class, 'StorePreRegister'])->name('user.store-pre-register');
Route::get('/thank-you-for-requesting-free-assessment', [HomeController::class, 'AssessmentThankyou'])->name('user.assessment-thankyou');
Route::get('/thank-you-for-requesting-free-appointment', [HomeController::class, 'AppointmentThankyou'])->name('user.appointment-thankyou');
Route::get('/thank-you-for-contact', [HomeController::class, 'ContactThankyou'])->name('user.contact-thankyou');
Route::get('/thank-you-for-requesting-pre-registration', [HomeController::class, 'PreRegisThankyou'])->name('user.pre-regis-thankyou');
Route::get('/sitemap.xml', [SitemapController::class, 'viewXml'])->name('sitemap.xml');
Route::get('/sitemap', [HomeController::class, 'sitemap'])->name('sitemap.html');
Route::get('/reviews', [ReviewController::class, 'publicReviews']); 
Route::get('/{slug}', [HomeController::class, 'seoPage'])->name('user.seo.page');


