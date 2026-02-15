<?php namespace Ecclevox\Directory\Components;

use Cms\Classes\ComponentBase;
use Ecclevox\Directory\Models\Church;

/**
 * ChurchSlider Component
 *
 * @link https://docs.octobercms.com/3.x/extend/cms-components.html
 */
class ChurchSlider extends ComponentBase
{
    public $churches;

    public function componentDetails()
    {
        return [
            'name' => 'ChurchSlider Component',
            'description' => 'No description provided yet...'
        ];
    }

    /**
     * @link https://docs.octobercms.com/3.x/element/inspector-types.html
     */
    public function defineProperties()
    {
        return [];
    }



    public function onRun()
    {
        $this->addJs('/plugins/ecclevox/directory/assets/javascript/slick.js');
        $this->addCss('/plugins/ecclevox/directory/assets/css/slick.css');
        $this->addCss('/plugins/ecclevox/directory/assets/css/slick-theme.css');

        $this->churches = Church::orderBy('name', 'ASC')->get();
    }

}
