<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

class CreateEventMinistryTable extends Migration
{
    public function up()
    {
        Schema::create('ecclevox_event_ministry', function (Blueprint $table) {
            $table->engine = 'InnoDB';
//            $table->increments('id');
//            $table->timestamps();
$table->integer('event_id')->index()->unsigned();
$table->integer('ministry_id')->index()->unsigned();

        });

    }

    public function down()
    {
        Schema::dropIfExists('ecclevox_event_ministry');
    }
}
