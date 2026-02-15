<?php namespace Ecclevox\Directory\Models;

use Model;
use System\Models\File;

/**
 * Church Model
 *
 * @link https://docs.octobercms.com/3.x/extend/system/models.html
 */
class Church extends Model
{
    use \October\Rain\Database\Traits\Validation;

    /**
     * @var string table name
     */
    public $table = 'ecclevox_directory_churches';

    /**
     * @var array rules for validation
     */
    public $rules = [];

    public $hasMany = [
        'addresses' => Address::class,
    ];

    public $attachOne = [
        'photo' => File::class,
        'photo_people' => File::class,
        'logo' => File::class,
    ];

    // if no one line provided, use first line of intro
    public function getSentenceAttribute()
    {
        if( !empty($this->sentence) )
            return $this->sentence;

        if( empty($this->intro) )
            return '';

        if( $end = strpos($this->intro, '. ') )
            return substr(strip_tags($this->intro), 0, $end);

        return $this->intro;
    }

    public function getIntroPAttribute()
    {
        if( empty($this->intro) )
            return '';

        if( strpos($this->intro, '<p>') === false )
            return "<p>{$this->intro}</p>";

        return $this->intro;
    }

    public function getCityAttribute()
    {
        foreach( $this->addresses as $address )
            if( !empty($address->city) )
                return $address->city;

        return '';
    }

    public function getAddressAttribute()
    {
        foreach( $this->addresses as $address )
            return $address;

        return null;
    }

}
