<?php namespace Ecclevox\Events\Models;

use Model;
use October\Rain\Database\Builder;
use October\Rain\Database\Traits\SoftDelete;

/**
 * Ticket Model
 *
 * @link https://docs.octobercms.com/3.x/extend/system/models.html
 */
class Ticket extends Model
{
    use \October\Rain\Database\Traits\Validation;
    use SoftDelete;

    /**
     * @var string table name
     */
    public $table = 'ecclevox_events_tickets';


    /**
     * @var array rules for validation
     */
    public $rules = [];

    public $fillable = ['ticket_type_id', 'registration_id', 'event_id', 'registration_form_id', 'status',
        'address1', 'address2', 'city', 'postal', 'phone', 'email', 'registration'];
    public $jsonable = ['registration'];
    protected $dates = ['created_at', 'updated_at', 'deleted_at'];


    const STATUS_DRAFT = 'draft';
    const STATUS_PAYMENT = 'payment';
    const STATUS_VALID = 'valid';
    const STATUS_USED = 'used';


    public $belongsTo = [
        'type' => [
            TicketType::class,
            'key' => 'ticket_type_id',
        ],
        'form' => [
            RegistrationForm::class,
            'key' => 'registration_form_id',
        ],
        'event' => [
            Event::class,
        ],
        'transaction' => [
            Registration::class,
            'key' => 'registration_id',
        ],
    ];

    public $belongsToMany = [
        'event_dates' => [EventDate::class],
    ];


    public function scopeNotDraft(Builder $query): void
    {
        $query->where('status', '<>', self::STATUS_DRAFT);
    }

    public function scopeValid(Builder $query): void
    {
        $query->where('status', 'IN', '("' . implode('","', [self::STATUS_VALID, self::STATUS_USED]) . '")');
    }

    public function getStatusOptions()
    {
        return [
            self::STATUS_DRAFT => 'Draft',
            self::STATUS_VALID => 'Valid (Paid)',
            self::STATUS_USED => 'Used',
        ];
    }

    public function getEventOptions()
    {
//        return Event::lists('title', 'id');
        return Event::where('list_date', '>=', date('Y-m-d', strtotime('30 days ago')))->lists('title', 'id');
    }

    public function getTypeOptions($scopes=null)
    {
        if( !empty($scopes['event']->value) ) {
            return TicketType::where('event_id', '=', $scopes['event']->value)->lists('name', 'id');
        }

        return [];
//        $event =$this->event_id;

//        if( $e = input("Ticket[event]") )
//            $event = $e;

//        var_dump($scopes['label']);
//        $q = TicketType::where('event_id', $e);

//        if( !empty($scopes['event']->value) )
//            return ['All', 0] + TicketType::where('event_id', $scopes['event_id']->value)->lists('name', 'id');
//        else
//            return $q->lists('name', 'id');
    }



    public function getTotalAttribute()
    {
        return $this->type->price; // TODO: allwo add ons
    }

    public function willAttend( EventDate $date ){
        foreach( $this->event_dates as $selected )
            if( $selected->id == $date->id )
                return true;

        return false;
    }

    public function setRegistrationValue( $form, $index, $value )
    {
        $registration = $this->registration;

        if( !is_array($registration) )
            $registration = [];

//        if( is_array($value) )
//            $value = json_encode($value);

        $registration["{$form}.{$index}"] = $value;

        $this->registration = $registration;
    }

    public function getRegistrationValue( $form, $index )
    {
        $return = '';
        if( !isset($this->registration["{$form}.{$index}"]) )
            $return = '';
 else
        $return = $this->registration[ "{$form}.{$index}" ] ?: '';

        if( $return == '' ) {
            $return = isset($this->registration[$index -1]) ? $this->registration[$index -1] : '';
        }

        return $return;
    }
}
