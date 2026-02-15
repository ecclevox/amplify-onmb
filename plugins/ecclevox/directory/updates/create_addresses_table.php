<?php namespace Ecclevox\Directory\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * CreateAddressesTable Migration
 *
 * @link https://docs.octobercms.com/3.x/extend/database/structure.html
 */
return new class extends Migration
{
    /**
     * up builds the migration
     */
    public function up()
    {
        Schema::create('ecclevox_directory_addresses', function(Blueprint $table) {
            $table->id();
            $table->timestamps();
            $table->integer('sort_order')->unsigned()->nullable()->index();
            $table->string('address1')->nullable();
            $table->string('address2')->nullable();
            $table->string('city')->nullable()->index();
            $table->string('postal')->nullable();
            $table->integer('church_id')->unsigned()->index();

            $table->string('name')->nullable();
            $table->string('meetings')->nullable();
        });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::dropIfExists('ecclevox_directory_addresses');
    }
};
