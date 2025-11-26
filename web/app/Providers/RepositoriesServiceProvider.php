<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class RepositoriesServiceProvider extends ServiceProvider
{
    /**
     * Register services.
     *
     * @return void
     */
    public function register()
    {
        $this->app->bind(
            \App\Contracts\HaifuButsuContract::class,
            \App\Repositories\HaifuButsuRepository::class
        );
        $this->app->bind(
            \App\Contracts\LoginContract::class,
            \App\Repositories\LoginRepository::class
        );
        $this->app->bind(
            \App\Contracts\HaifuJissekiContract::class,
            \App\Repositories\HaifuJissekiRepository::class
        );
    }
}
