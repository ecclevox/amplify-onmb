<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * EventLocations Migration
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
        Schema::table('ecclevox_events_events', function(Blueprint $table) {
            $table->string('location_name')->nullable();
            $table->string('location_address')->nullable();
        });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::table('ecclevox_events_events', function(Blueprint $table) {
            $table->dropColumn(['location_name', 'location_address']);
        });
    }
};
