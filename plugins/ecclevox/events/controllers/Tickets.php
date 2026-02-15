<?php namespace Ecclevox\Events\Controllers;

use Backend\Behaviors\ImportExportController;
use BackendMenu;
use Backend\Classes\Controller;
use Ecclevox\Events\Models\Ticket;
use October\Rain\Support\Facades\Event;

/**
 * Tickets Backend Controller
 *
 * @link https://docs.octobercms.com/3.x/extend/system/controllers.html
 */
class Tickets extends Controller
{
    public $implement = [
        \Backend\Behaviors\FormController::class,
        \Backend\Behaviors\ListController::class,
        ImportExportController::class,
    ];

    /**
     * @var string formConfig file
     */
    public $formConfig = 'config_form.yaml';

    /**
     * @var string listConfig file
     */
    public $listConfig = 'config_list.yaml';

    public $importExportConfig = 'config_import_export.yaml';

    /**
     * @var array required permissions
     */
    public $requiredPermissions = ['ecclevox.events.tickets'];

    /**
     * __construct the controller
     */
    public function __construct()
    {
        parent::__construct();

        BackendMenu::setContext('Ecclevox.Events', 'events', 'tickets');
    }

    // we're not interested in draft/on-hold tickets
    public function listExtendQuery($query)
    {
        $query->where('status', '<>', Ticket::STATUS_DRAFT);
    }


}

Event::listen('backend.list.extendColumns', function($list) {
    if (
        !$list->getController() instanceof Tickets ||
        !$list->getModel() instanceof Ticket
    ) return;

//    var_dump($list->getScopes());

});
