<?php namespace Ecclevox\Events;

use Backend;
use System\Classes\PluginBase;

/**
 * Events Plugin Information File
 */
class Plugin extends PluginBase
{
    /**
     * Returns information about this plugin.
     *
     * @return array
     */
    public function pluginDetails()
    {
        return [
            'name'        => 'Events',
            'description' => 'No description provided yet...',
            'author'      => 'Ecclevox',
            'icon'        => 'icon-leaf'
        ];
    }

    /**
     * Register method, called when the plugin is first registered.
     *
     * @return void
     */
    public function register()
    {

    }

    /**
     * Boot method, called right before the request route.
     *
     * @return array
     */
    public function boot()
    {

    }

    /**
     * Registers any front-end components implemented in this plugin.
     *
     * @return array
     */
    public function registerComponents()
    {
        return [
            'Ecclevox\Events\Components\EventsCalendar' => 'eventsCalendar',
            'Ecclevox\Events\Components\EventsGrid' => 'eventsGrid',
            'Ecclevox\Events\Components\EventsList' => 'eventsList',
            'Ecclevox\Events\Components\FeaturedEvent' => 'featuredEvent',
            'Ecclevox\Events\Components\Tease' => 'eventsTease',
        ];
    }

    /**
     * Registers any back-end permissions used by this plugin.
     *
     * @return array
     */
    public function registerPermissions()
    {
        return [
            'ecclevox.events.manage' => [
                'tab' => 'Events',
                'label' => 'Manage Events Content'
            ],
        ];
    }

    /**
     * Registers back-end navigation items for this plugin.
     *
     * @return array
     */
    public function registerNavigation()
    {
        return [
            'events' => [
                'label'       => 'Events',
                'url'         => Backend::url('ecclevox/events/events'),
                'icon'        => 'icon-calendar',
                'permissions' => ['ecclevox.events.*'],
                'order'       => 500,


                'sideMenu' => [
                    'events' => [
                        'label'       => 'Events',
                        'icon'        => 'icon-clendar',
                        'url'         => Backend::url('ecclevox/events/events'),
                        'permissions' => ['ecclevox.events.*'],
                    ],
                    'registrationforms' => [
                        'label'       => 'Registration Forms',
                        'icon'        => 'icon-checklist',
                        'url'         => Backend::url('ecclevox/events/registrationforms'),
                        'permissions' => ['ecclevox.events.manage'],
                    ],
                ],
            ],
        ];
    }

    public function registerMailTemplates()
    {
        return [
            'ecclevox.events:registered' => 'ecclevox.events::mail.registered',
        ];
    }
}
