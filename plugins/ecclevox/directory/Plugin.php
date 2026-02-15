<?php namespace Ecclevox\Directory;

use Backend;
use Ecclevox\Directory\Models\Church;
use System\Classes\PluginBase;

/**
 * Plugin Information File
 *
 * @link https://docs.octobercms.com/3.x/extend/system/plugins.html
 */
class Plugin extends PluginBase
{
    /**
     * pluginDetails about this plugin.
     */
    public function pluginDetails()
    {
        return [
            'name' => 'Directory',
            'author' => 'Ecclevox',
            'icon' => 'icon-leaf'
        ];
    }

    /**
     * register method, called when the plugin is first registered.
     */
    public function register()
    {
        //
    }

    /**
     * boot method, called right before the request route.
     */
    public function boot()
    {
        //
    }

    /**
     * registerComponents used by the frontend.
     */
    public function registerComponents()
    {
        return [
            'Ecclevox\Directory\Components\ChurchDirectory' => 'churchDirectory',
            'Ecclevox\Directory\Components\ChurchProfile' => 'churchProfile',
            \Ecclevox\Directory\Components\ChurchSlider::class => 'churchSlider'
        ];
    }

    /**
     * registerPermissions used by the backend.
     */
    public function registerPermissions()
    {
        return [
            'ecclevox.directory.churches' => [
                'tab' => 'Directory',
                'label' => 'Manage Church Data'
            ],
        ];
    }

    /**
     * registerNavigation used by the backend.
     */
    public function registerNavigation()
    {
        return [
            'directory' => [
                'label' => 'Churches',
                'url' => Backend::url('ecclevox/directory/churches'),
                'icon' => 'icon-leaf',
                'permissions' => ['ecclevox.directory.churches'],
                'order' => 500,
            ],
        ];
    }
}
