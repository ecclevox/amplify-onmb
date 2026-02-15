<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * EventsPayment Migration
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
            $table->boolean('payment')->default(false)->nullable();
            $table->integer('cost_per_registrant')->nullable();
            $table->integer('cost_per_guest')->nullable();
        });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::table('ecclevox_events_events', function(Blueprint $table) {
            $table->dropColumn('payment');
            $table->dropColumn('cost_per_registrant');
            $table->dropColumn('cost_per_guest');
        });
    }
};
