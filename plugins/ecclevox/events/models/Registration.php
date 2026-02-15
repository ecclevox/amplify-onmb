<?php namespace Ecclevox\Events\Models;

use Model;
use \GoldSpecDigital\LaravelEloquentUUID\Database\Eloquent\Uuid;
use October\Rain\Database\Builder;
use October\Rain\Database\Traits\SoftDelete;
use October\Rain\Support\Facades\Mail;

/**
 * Registration Model
 */
class Registration extends Model
{
    use \October\Rain\Database\Traits\Validation;
    use Uuid;
    use SoftDelete;

    /**
     * @var string The database table used by the model.
     */
    public $table = 'ecclevox_events_registrations';

    protected $keyType = 'string';
    public $incrementing = false;

    /**
     * @var array Guarded fields
     */
    protected $guarded = ['*'];

    /**
     * @var array Fillable fields
     */
    protected $fillable = ['event_id', 'email', 'first_name', 'last_name', 'status', 'payment_status'];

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
    protected $jsonable = ['payment_items'];
    protected $dates = ['created_at', 'updated_at', 'deleted_at'];

    /**
     * @var array Attributes to be appended to the API representation of the model (ex. toArray())
     */
    protected $appends = [];

    /**
     * @var array Attributes to be removed from the API representation of the model (ex. toArray())
     */
    protected $hidden = [];


    const STATUS_DRAFT = 'draft';
    const STATUS_PAYMENT = 'payment';
    const STATUS_PAID = 'paid';

    /**
     * @var array Relations
     */
    public $hasOne = [];
    public $hasMany = [
        'tickets' => Ticket::class,
    ];
    public $belongsTo = [
        'event' => Event::class,
    ];
    public $belongsToMany = [];
    public $morphTo = [];
    public $morphOne = [];
    public $morphMany = [];
    public $attachOne = [];
    public $attachMany = [];

    public function scopeNotDraft(Builder $query): void
    {
        $query->where('status', '<>', self::STATUS_DRAFT);
    }


    public function getEventOptions()
    {
//        return Event::lists('title', 'id');
        return Event::where('list_date', '>=', date('Y-m-d', strtotime('30 days ago')))->lists('title', 'id');
    }


    public function getTotalAttribute()
    {
        $total = 0;
        foreach( $this->tickets as $ticket )
            $total += intval($ticket->total);

        return $total;
    }

//    public function getEmailAttribute()
//    {
//        $ticket = $this->tickets->first();
//
//        return $ticket->email ?: '';
//    }
//
//    public function getFirstNameAttribute()
//    {
//        $ticket = $this->tickets->first();
//        return $ticket->first_name;
//    }
//
//    public function getLastNameAttribute()
//    {
//        $ticket = $this->tickets->first();
//        return $ticket->last_name;
//    }

    public function getNameAttribute()
    {
        return trim($this->first_name . ' ' . $this->last_name);
    }


    // process the fact that a payment has occurred
    public function paid( $gateway, $data=[] ) {
        $this->payment_status = 'paid';
        $this->payment_data = $data;

        $payment_items = [];
        foreach( $this->tickets as $ticket ) {
            $payment_items[] = [
                'qty' => 1,
                'item' => 'Ticket #' . $ticket->id . ' (' . $ticket->type->name . ')',
                'price' => $ticket->total,
            ];

            $ticket->status = 'valid';
            $ticket->save();
        }

        $this->payment_items = $payment_items;
        $this->status = self::STATUS_PAID;
        $this->save();

        // send email to each ticket holder
        foreach( $this->tickets as $ticket ) {
            Mail::send('ecclevox.events:registered', [
                'name' => $this->name,
                'eventName' => $this->event->title,
                'registrationLink' => env('APP_URL') . '/event-registration/' . $this->id,
                'afterRegistrationInfo' =>
                    $this->event->afteremail ?: '<p>Thank you for registering for ' . $this->event->title . '.</p>',
            ], function($message) use($ticket) {
                $message->to($ticket->email, $ticket->name_first . ' ' . $ticket->name_last );
                $message->subject('Your Registration For ' . $ticket->event->title);
            });
        }

    }

}
