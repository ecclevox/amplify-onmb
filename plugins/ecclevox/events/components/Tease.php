<?php namespace Ecclevox\Events\Components;

use Cms\Classes\ComponentBase;
use Ecclevox\Events\Models\Event;

/**
 * Tease Component
 *
 * @link https://docs.octobercms.com/3.x/extend/cms-components.html
 */
class Tease extends ComponentBase
{
    public function componentDetails()
    {
        return [
            'name' => 'Minimal Events List',
        ];
    }

    /**
     * @link https://docs.octobercms.com/3.x/element/inspector-types.html
     */
    public function defineProperties()
    {
        return [
            'skipEvent' => [
                'title' => 'Omit this Event',
            ],
            'filterMinistry' => [
                'title' => 'Filter to Ministry',
            ],
        ];
    }

    public function events()
    {
        $events = Event::current();

        if( $skip = $this->property('skipEvent') )
            $events = $events->where('slug', '<>', $skip);

        if( $ministry = $this->property('filterMinistry') )
            $events = $events->whereRelation('ministries', 'id', $ministry);

        return $events->limit(3)->get();
    }
}
