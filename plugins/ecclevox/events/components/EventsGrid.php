<?php namespace Ecclevox\Events\Components;

use Cms\Classes\ComponentBase;
use Ecclevox\Events\Models\Event;

class EventsGrid extends ComponentBase
{
    public function componentDetails()
    {
        return [
            'name'        => 'EventsGrid Component',
            'description' => 'No description provided yet...'
        ];
    }

    public function defineProperties()
    {
        return [];
    }

    public function events()
    {
        return Event::current()->get();
    }
}
