<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

class CreateRegistrationsTable extends Migration
{
    public function up()
    {
        Schema::create('ecclevox_events_registrations', function (Blueprint $table) {
            $table->engine = 'InnoDB';
            $table->increments('id');
            $table->timestamps();

            $table->integer('event_id')->unsigned()->index();
            $table->integer('person_id')->unsigned()->index();
            $table->unique(['event_id', 'person_id']);
            $table->string('email')->index()->nullable();
            $table->string('first_name')->nullable();
            $table->string('last_name')->nullable();
            $table->longText('registration')->nullable();
        });

        Schema::table('ecclevox_events_events', function (Blueprint $table) {
            $table->boolean('registration')->default(0);
            $table->date('registration_start')->index()->nullable();
            $table->date('registration_end')->index()->nullable();
            $table->string('website')->nullable();
        });

    }

    public function down()
    {
        Schema::dropIfExists('ecclevox_events_registrations');
        Schema::table('ecclevox_events_events', function (Blueprint $table) {
            $table->dropColumn('registration');
            $table->dropColumn('registration_start');
            $table->dropColumn('registration_end');
            $table->dropColumn('website');
        });
    }
}
