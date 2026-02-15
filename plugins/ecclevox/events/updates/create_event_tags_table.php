<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

class CreateEventTagsTable extends Migration
{
    public function up()
    {
        Schema::create('ecclevox_events_event_tags', function (Blueprint $table) {
            $table->engine = 'InnoDB';
            $table->increments('id');
            $table->timestamps();

            $table->string('tag')->unique();
            $table->string('slug')->unique();
        });

        Schema::create('event_event_tag', function (Blueprint $table) {
            $table->integer('event_id')->index()->unsigned();
            $table->integer('event_tag_id')->index()->unsigned();
            $table->unique(['event_id', 'event_tag_id']);
        });
    }

    public function down()
    {
        Schema::dropIfExists('ecclevox_events_event_tags');
        Schema::dropIfExists('event_event_tag');
    }
}
