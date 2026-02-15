<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * UpdateEventsTable Migration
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
            $table->boolean('registration_multiple')->default(false)->nullable();
            $table->smallInteger('registration_multiple_limit')->nullable();
        });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::table('ecclevox_events_events', function(Blueprint $table) {
            $table->dropColumn('registration_multiple');
            $table->dropColumn('registration_multiple_limit');
        });
    }
};
