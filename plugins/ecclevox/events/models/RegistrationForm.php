<?php namespace Ecclevox\Events\Models;

use Model;
use October\Rain\Database\Traits\SoftDelete;

/**
 * RegistrationForm Model
 *
 * @link https://docs.octobercms.com/3.x/extend/system/models.html
 */
class RegistrationForm extends Model
{
    use \October\Rain\Database\Traits\Validation;
    use SoftDelete;

    /**
     * @var string table name
     */
    public $table = 'ecclevox_events_registration_forms';

    /**
     * @var array rules for validation
     */
    public $rules = [];

    public $jsonable = ['single_fields', 'every_fields'];
    protected $dates = ['created_at', 'updated_at', 'deleted_at'];


    public $hasMany = [
        'events' => Event::class
//        'ticket_types' => TicketType::class,
    ];
}
