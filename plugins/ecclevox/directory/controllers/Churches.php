<?php namespace Ecclevox\Directory\Controllers;

use Backend\Behaviors\RelationController;
use BackendMenu;
use Backend\Classes\Controller;
use Ecclevox\Directory\Models\Church;
use Geocoder\Laravel\Facades\Geocoder;
use Geocoder\Query\GeocodeQuery;
use GuzzleHttp\Client;

/**
 * Churches Backend Controller
 *
 * @link https://docs.octobercms.com/3.x/extend/system/controllers.html
 */
class Churches extends Controller
{
    public $implement = [
        \Backend\Behaviors\FormController::class,
        \Backend\Behaviors\ListController::class,
        RelationController::class,
    ];

    /**
     * @var string formConfig file
     */
    public $formConfig = 'config_form.yaml';

    /**
     * @var string listConfig file
     */
    public $listConfig = 'config_list.yaml';

    public $relationConfig = 'config_relation.yaml';

    /**
     * @var array required permissions
     */
    public $requiredPermissions = ['ecclevox.directory.churches'];

    /**
     * __construct the controller
     */
    public function __construct()
    {
        parent::__construct();

        BackendMenu::setContext('Ecclevox.Directory', 'directory', 'churches');
    }

    public function update($recordId, $context = null)
    {
        $church = Church::findOrFail($recordId);
        $guzzle = new Client();
        $geocoder = new \Spatie\Geocoder\Geocoder($guzzle);
        $geocoder->setApiKey(config('geocoder.key'));
        $geocoder->setCountry('CA');

        if( empty($church->lat) || empty($church->long) ) {
            foreach( $church->addresses as $address ) {
//                echo $address->oneline;
                $geo = $geocoder->getCoordinatesForAddress($address->oneline);//app('geocoder')->geocode('Vancouver, BC')->dump('geojson');
//                $geo = Geocoder::geocodeQuery(GeocodeQuery::create('10 rue Gambetta, Paris, France'));
//                $dump = new \Geocoder\Dumper\GeoArray();
//                $dump->dump($geo);
//                foreach($geo as $g) var_dump($g);
                if( is_array($geo) && isset($geo['lat']) && isset($geo['lng']) ){
                    $church->lat = $geo['lat'];
                    $church->long = $geo['lng'];
                    $church->save();
                    break;
                }
                else var_dump($geo) && die;
            }
        }


        // Call the FormController behavior update() method
        return $this->asExtension('FormController')->update($recordId, $context);
    }
}
