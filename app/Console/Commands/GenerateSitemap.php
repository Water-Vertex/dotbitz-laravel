<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Http\Controllers\Api\SitemapController;

class GenerateSitemap extends Command
{
    protected $signature = 'sitemap:generate';
    protected $description = 'Generate sitemap.xml';

    public function handle()
    {
        $controller = new SitemapController();

        $reflection = new \ReflectionClass($controller);
        $method = $reflection->getMethod('buildXml');
        $method->setAccessible(true);

        $xml = $method->invoke($controller);

        file_put_contents(public_path('sitemap.xml'), $xml);

        $this->info('Sitemap generated successfully.');
    }
}