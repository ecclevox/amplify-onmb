<?php namespace Ecclevox\Directory\Components;

use Cms\Classes\ComponentBase;
use Ecclevox\Directory\Models\Church;

/**
 * ChurchDirectory Component
 *
 * @link https://docs.octobercms.com/3.x/extend/cms-components.html
 */
class ChurchDirectory extends ComponentBase
{
    public $churches;

    public function componentDetails()
    {
        return [
            'name' => 'ChurchDirectory Component',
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




    public function mappable()
    {
        $mappable = [];
        foreach( $this->churches as $church )
            if( $church->lat && $church->long )
                $mappable[] = $church;

        return $mappable;
//        return Church::where('lat', '<>', '')->where('long', '<>', '')->get();
    }

    public function onRun()
    {
        $this->addJs('/plugins/ecclevox/directory/assets/javascript/map.js');

        $this->churches = Church::orderBy('name', 'ASC')->get();
    }

    public function onSearch()
    {
        $query = '%' . trim(input('query')) . '%';
        $this->churches = Church::select('ecclevox_directory_churches.*')
            ->join('ecclevox_directory_addresses', 'ecclevox_directory_addresses.church_id', '=', 'ecclevox_directory_churches.id')
            ->where('ecclevox_directory_churches.name', 'LIKE', $query)
            ->orWhere('ecclevox_directory_churches.short', 'LIKE', $query)
            ->orWhere('ecclevox_directory_addresses.city', 'LIKE', $query)
            ->orderBy('ecclevox_directory_churches.name', 'ASC')
            ->get();

        return [
            '#churchdirectorylist' => $this->renderPartial('@list'),
            '#churchdirectoryjson' => $this->renderPartial('@json'),
        ];
    }
}
