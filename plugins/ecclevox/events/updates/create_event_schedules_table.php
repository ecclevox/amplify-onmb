<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

class CreateEventSchedulesTable extends Migration
{
    public function up()
    {
        Schema::create('ecclevox_events_event_schedules', function (Blueprint $table) {
            $table->engine = 'InnoDB';
            $table->increments('id');
            $table->timestamps();

            $table->integer('event_id')->unsigned()->index();
            $table->json('sundays');
            $table->json('mondays');
            $table->json('tuesdays');
            $table->json('wednesdays');
            $table->json('thursdays');
            $table->json('fridays');
            $table->json('saturdays');

            $table->date('not_before');
            $table->date('not_after');
        });
    }

    public function down()
    {
        Schema::dropIfExists('ecclevox_events_event_schedules');
    }
}
