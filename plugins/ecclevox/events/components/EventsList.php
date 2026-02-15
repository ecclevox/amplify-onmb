<?php namespace Ecclevox\Events\Components;

use Cms\Classes\ComponentBase;
use Ecclevox\Events\Models\Event;

/**
 * EventsList Component
 */
class EventsList extends ComponentBase
{
    public function componentDetails()
    {
        return [
            'name' => 'EventsList Component',
            'description' => 'Upcoming Events in a stacked list'
        ];
    }

    public function defineProperties()
    {
        return [
            'skipEvent' => [
                'title' => 'Omit this Event',
            ]
        ];
    }


    public function events()
    {
        $events = Event::current();

        if( $skip = $this->property('skipEvent') )
            $events = $events->where('slug', '<>', $skip);

        return $events->whereEnabled(1)->get();
    }
}
