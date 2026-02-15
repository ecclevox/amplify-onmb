<?php namespace Ecclevox\Events\Components;

use Cms\Classes\ComponentBase;
use \Ecclevox\Events\Models\Event;

class FeaturedEvent extends ComponentBase
{
    public function componentDetails()
    {
        return [
            'name'        => 'FeaturedEvent Component',
            'description' => 'No description provided yet...'
        ];
    }

    public function defineProperties()
    {
        return [];
    }

    public function event()
    {
        return Event::current()->featured()->first();
    }
}
