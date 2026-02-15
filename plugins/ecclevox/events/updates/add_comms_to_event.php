<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * AddCommsToEvent Migration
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
            $table->text('afterregistration')->nullable();
            $table->date('afterregistrationemail')->nullable();

            $table->date('beforedate')->nullable();
            $table->text('beforeemail')->nullable();

            $table->date('afterdate')->nullable();
            $table->text('afteremail')->nullable();


        });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::table('ecclevox_events_events', function(Blueprint $table) {
            $table->dropColumn(['afterregistration', 'afteremail']);
        });
    }
};
