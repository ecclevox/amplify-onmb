<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * SoftDeletes Migration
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
            $table->softDeletes();
        });
        Schema::table('ecclevox_events_registrations', function(Blueprint $table) {
            $table->softDeletes();
        });
        Schema::table('ecclevox_events_tickets', function(Blueprint $table) {
            $table->softDeletes();
        });
        Schema::table('ecclevox_events_registration_forms', function(Blueprint $table) {
            $table->softDeletes();
        });
        Schema::table('ecclevox_events_ticket_types', function(Blueprint $table) {
            $table->softDeletes();
        });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::table('ecclevox_events_events', function(Blueprint $table) {
            $table->dropSoftDeletes();
        });
        Schema::table('ecclevox_events_registrations', function(Blueprint $table) {
            $table->dropSoftDeletes();
        });
        Schema::table('ecclevox_events_tickets', function(Blueprint $table) {
            $table->dropSoftDeletes();
        });
        Schema::table('ecclevox_events_registration_forms', function(Blueprint $table) {
            $table->dropSoftDeletes();
        });
        Schema::table('ecclevox_events_ticket_types', function(Blueprint $table) {
            $table->dropSoftDeletes();
        });
    }
};
