<?php namespace Ecclevox\Events\Controllers;

use BackendMenu;
use Backend\Classes\Controller;
use Ecclevox\Events\Models\Registration;

/**
 * Registrations Backend Controller
 *
 * @link https://docs.octobercms.com/3.x/extend/system/controllers.html
 */
class Registrations extends Controller
{
    public $implement = [
        \Backend\Behaviors\FormController::class,
        \Backend\Behaviors\ListController::class,
    ];

    /**
     * @var string formConfig file
     */
    public $formConfig = 'config_form.yaml';

    /**
     * @var string listConfig file
     */
    public $listConfig = 'config_list.yaml';

    /**
     * @var array required permissions
     */
    public $requiredPermissions = ['ecclevox.events.registrations'];

    /**
     * __construct the controller
     */
    public function __construct()
    {
        parent::__construct();

        BackendMenu::setContext('Ecclevox.Events', 'events', 'registrations');
    }

    // we're not interested in draft/on-hold tickets
    public function listExtendQuery($query)
    {
        $query->where('status', '<>', Registration::STATUS_DRAFT);
    }
}
