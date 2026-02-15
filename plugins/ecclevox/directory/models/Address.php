<?php namespace Ecclevox\Directory\Models;

use Model;

/**
 * Address Model
 *
 * @link https://docs.octobercms.com/3.x/extend/system/models.html
 */
class Address extends Model
{
    use \October\Rain\Database\Traits\Validation;

    /**
     * @var string table name
     */
    public $table = 'ecclevox_directory_addresses';

    /**
     * @var array rules for validation
     */
    public $rules = [];

    public function getOnelineAttribute() {
        $address = $this->address1;

        if( !empty($this->address1) && !empty($this->address2) )
            $address .= ', ' . $this->address2 . ',';

        if( !empty( $this->city) )
            $address .= ' ' . $this->city;

        if( !empty( $this->postal ) )
            $address .= ' BC, ' . $this->postal;

        return trim($address);

    }
}
