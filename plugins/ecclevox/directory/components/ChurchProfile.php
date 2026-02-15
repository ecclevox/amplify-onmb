<?php namespace Ecclevox\Directory\Components;

use Cms\Classes\ComponentBase;
use Ecclevox\Directory\Models\Church;

/**
 * ChurchProfile Component
 *
 * @link https://docs.octobercms.com/3.x/extend/cms-components.html
 */
class ChurchProfile extends ComponentBase
{
    private $_churchModel = false;

    public function componentDetails()
    {
        return [
            'name' => 'ChurchProfile Component',
            'description' => 'Single Church Presentation'
        ];
    }

    /**
     * @link https://docs.octobercms.com/3.x/element/inspector-types.html
     */
    public function defineProperties()
    {
        return [
            'slug' => [
                'title' => 'Church Slug',
                'type' => 'string'
            ]
        ];
    }

    public function onRun()
    {
        $this->_churchModel = Church::whereSlug($this->property('slug'))->whereShown(true)->first();
    }

    public function church()
    {
        return $this->_churchModel;
    }

    public function profile_photo()
    {
        if( $this->_churchModel->photo_people )
            return $this->_churchModel->photo_people;

        if( $this->_churchModel->photo )
            return $this->_churchModel->photo;

        return false;
    }


}
