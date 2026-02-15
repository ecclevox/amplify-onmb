<?php namespace Ecclevox\Events\Models;

use Model;

/**
 * EventDate Model
 *
 * @link https://docs.octobercms.com/3.x/extend/system/models.html
 */
class EventDate extends Model
{

    /**
     * @var string table name
     */
    public $table = 'ecclevox_events_event_dates';

    protected $fillable = ['*'];
    protected $dates = ['date']; //,'time', 'time_end'];

    public $belongsToMany = [
        'tickets' => [Ticket::class],
    ];

    public function getShortAttribute()
    {
        $short = '';

        if( $this->label )
            $short .= "{$this->label}: ";

        $short .= $this->date->format('l, M d');

        if( $this->time )
            $short .= ', ' . $this->time;

//        if( $this->time && $this->time_end )
//            $short .= '-' . $this->time->format('H:ia');

        return $short;
    }
}
