<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * EventsSectionFormatting Migration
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
            $table->boolean('section_narrow')->default(false);
            $table->boolean('section_hcenter')->default(false);
        });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::table('ecclevox_events_events', function(Blueprint $table) {
            $table->dropColums(['section_narrow', 'section_hcenter']);
        });
    }
};
