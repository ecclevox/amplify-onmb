<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

class CreateEventDatesTable extends Migration
{
    public function up()
    {
        Schema::create('ecclevox_events_event_dates', function (Blueprint $table) {
            $table->engine = 'InnoDB';
            $table->increments('id');

            $table->integer('event_id')->unsigned()->index();
            $table->date('date');
            $table->datetime('time');
            $table->json('times');
        });
    }

    public function down()
    {
        Schema::dropIfExists('ecclevox_events_event_dates');
    }
}
