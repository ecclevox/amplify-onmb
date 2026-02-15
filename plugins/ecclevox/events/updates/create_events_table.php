<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

class CreateEventsTable extends Migration
{
    public function up()
    {
        Schema::create('ecclevox_events_events', function (Blueprint $table) {
            $table->engine = 'InnoDB';
            $table->increments('id');
            $table->timestamps();
            $table->string('slug');
            $table->string('title');
            $table->text('teaser')->nullable();
            $table->longText('description')->nullable();
            $table->date('list_date')->nullable();
            $table->string('list_time')->nullable();
            $table->boolean('featured')->default(true)->index();
            $table->boolean('enabled')->default(true)->index();
            $table->string('cover')->nullable();
        });

    }

    public function down()
    {
        Schema::dropIfExists('ecclevox_events_events');
    }
}
