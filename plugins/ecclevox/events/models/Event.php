<?php namespace Ecclevox\Events\Models;

use Ecclevox\Amplify\Models\Ministry;
use Model;
use October\Rain\Database\Traits\Sluggable;
use October\Rain\Database\Traits\SoftDelete;

/**
 * Event Model
 */
class Event extends Model
{
    use \October\Rain\Database\Traits\Validation;
    use Sluggable;
    use SoftDelete;

    /**
     * @var string The database table used by the model.
     */
    public $table = 'ecclevox_events_events';

    /**
     * @var array Guarded fields
     */
    protected $guarded = ['*'];

    /**
     * @var array Fillable fields
     */
    protected $fillable = [];

    /**
     * @var array Validation rules for attributes
     */
    public $rules = [];

    /**
     * @var array Attributes to be cast to native types
     */
    protected $casts = [];

    /**
     * @var array Attributes to be cast to JSON
     */
    protected $jsonable = ['sections', 'more_dates'];
    protected $dates = [
        'created_at',
        'updated_at',
        'deleted_at',
        'list_date',
        'list_end_date',
        'list_time',
        'list_end_time',
        'registration_start',
        'registration_end',
    ];


    /**
     * @var array Attributes to be appended to the API representation of the model (ex. toArray())
     */
    protected $appends = [];

    /**
     * @var array Attributes to be removed from the API representation of the model (ex. toArray())
     */
    protected $hidden = [];


    protected $slugs = ['slug' => 'title'];

    const SERIES_SINGLE = 'single'; // has one date
    const SERIES_SELECT = 'select'; // multiple dates, must pick one
    const SERIES_MULTIPLE = 'multiple'; // multiple dates, can pick one or more


    /**
     * @var array Relations
     */
//    public $hasOne = [
//        'schedule' => \Ecclevox\Events\Models\EventSchedule::class,
//    ];
    public $hasMany = [
//        'dates' => \Ecclevox\Events\Models\EventDate::class,
        'ticket_types' => [
            TicketType::class,
            'softDelete' => false,
            'replicate' => true,
        ],
//        'tickets' => [
//            Ticket::class,
//            'order' => 'ticket_type_id ASC',
//        ],
        'attendees' => [
            Ticket::class,
//            'scope' => 'notDraft',
            'softDelete' => true,
            'replicate' => false,
        ],
        'registrations' => [
            Registration::class,
//            'scope' => 'notDraft',
            'softDelete' => true,
            'replicate' => false,
        ],
        'event_dates' => EventDates::class,
    ];
//    public $hasManyThrough = [
//        'attendees' => [
//            Ticket::class,
//            'through' => Registration::class,
//        ],
//    ];
    public $belongsTo = [
        'registration_form' => RegistrationForm::class,
    ];

    public $belongsToMany = [
        'tags' => [ \Ecclevox\Events\Models\EventTag::class,
            'table' => 'event_event_tag',
        ],
        'people' => [ \Ecclevox\Amplify\Models\People::class,
            'table' => 'ecclevox_event_registrations',
            'pivot' => ['email', 'first_name', 'last_name', 'registration']
        ],
        'ministries' => [ Ministry::class,
            'table' => 'ecclevox_event_ministry',
        ],
    ];
    public $morphTo = [];
    public $morphOne = [];
    public $morphMany = [];
    public $attachOne = [
//        'cover' => \System\Models\File::class, // mediafinder instead
    ];
    public $attachMany = [];

    public function scopeFeatured($query) {
        return $query->whereFeatured(1);
    }

    public function scopeEnabled($query) {
        return $query->whereEnabled(1);
    }

    public function scopeCurrent($query) {

        return $query->where('enabled', '=', 1)
            ->where('list_date', '>=', date('Y-m-d', strtotime('yesterday')))
            ->orWhere('list_end_date', '>=', date('Y-m-d', strtotime('today')))
            ->orderBy('list_date', 'ASC');
    }


    public function getPrettyDateAttribute()
    {
        $pretty = '';
        
        if( $this->series_option == self::SERIES_SINGLE ) {
            if( !$this->list_date ) return '';
            $pretty = $this->list_date->format('l, M d, Y');

            if( $this->list_end_date )
                $pretty = $this->list_date->format('l, M d') . '-' .
                    $this->list_end_date->format( 'M d, Y');

            if( $this->list_time ) {
                $pretty .= ' <span>' . $this->list_time->format('g:ia');

                if ($this->list_end_time)
                    $pretty .= '-' . $this->list_end_time->format('g:ia') . '</span>';
            }
        }
        else if( in_array($this->series_option, [self::SERIES_SELECT, self::SERIES_MULTIPLE]) ) {
            $dates = [];
            foreach( $this->event_dates as $option )
//                $dates[] = $option;
                $dates[] = '<div  class="mb-2">' .
                    ($option->label ? "{$option->label}<br />" : '') .
                    '<span>' . $option->date . '</span>' .
                    ($option->time ? "<span>{$option->time}</span>" : '') .
                    '</div>';


            $pretty = implode(' ', $dates);
        }

        return $pretty;
    }


    public function getRegistrationOpenAttribute()
    {
        if( !$this->registration )
            return false;

        if( !empty($this->registratrion_start) && !$this->registratrion_start->isPast() )
            return false;

        if( !empty($this->registration_end) && $this->registration_end->isPast() )
            return false;

        return true;
    }
    public function getRemainingAttribute()
    {
        if( $this->sold_out )
            return 'sold out';
        $remaining = 0;

        $capacityFlag = false; // if no tickets care about capacity, this is all N/A

        foreach( $this->ticket_types as $ticket_type ){
            $x = $ticket_type->remaining;

            if( !is_null($x) ){
                $capacityFlag = true;
                $remaining += intval($x);
            }
        }

        if( !$capacityFlag && !$this->capacity )
            return '';

        if( $this->capacity )
            $remaining = min([$remaining, $this->capacity]);

        return $remaining . ' tickets left';
    }

    // return setions with url fragments
    public function getSectionUrlsAttribute()
    {
        $sections = [];
        if( !empty($this->sections) ) foreach( $this->sections as $i => $section )
        {
            $slug = strtolower(urlencode($section['title']));
            if( isset($sections[ $slug ]) )
                $slug = "{$slug}-{$i}";

            $sections[ $slug ] = $section;

            // inject preference from event into each section
            $sections[ $slug ]['narrow'] = $this->section_narrow;
            $sections[ $slug ]['hcenter'] = $this->section_hcenter;
        }

        return $sections;
    }
}
