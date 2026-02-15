<?php namespace Ecclevox\Events\Models;

use Model;
use October\Rain\Database\Traits\SoftDelete;

/**
 * TicketType Model
 *
 * @link https://docs.octobercms.com/3.x/extend/system/models.html
 */
class TicketType extends Model
{
    use \October\Rain\Database\Traits\Validation;
    use SoftDelete;

    /**
     * @var string table name
     */
    public $table = 'ecclevox_events_ticket_types';

    /**
     * @var array rules for validation
     */
    public $rules = [];

    protected $dates = ['created_at', 'updated_at', 'deleted_at'];

    public $belongsTo = [
        'event' => Event::class,
        'registration_form' => RegistrationForm::class,
    ];

//    public $hasOne = [
//        'registration_form' => RegistrationForm::class
//    ];

    public $hasMany = [
        'tickets' => Ticket::class,
    ];

    public function getPrettyPriceAttribute()
    {
//        if( empty($this->price) )
//            return '';

        if( intval($this->price) == 0 )
            return 'FREE';

        return '$' .
            number_format($this->price, 0);
    }
    public function getRemainingAttribute()
    {
        if( empty($this->capacity) || $this->capacity == 0 )
            return null;

        if( empty($this->reserved) )
            return intval($this->capacity);

        $available = (intval($this->capacity) - intval($this->reserved));

        if( $this->event->capacity )
            $available = min([$available, $this->event->capacity]);

        return ($available >= 0) ? $available : 0;
    }
}
