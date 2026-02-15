<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * CreateRegistrationFormsTable Migration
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
            $table->integer('registration_form_id')->nullable()->index();
        });

        Schema::create('ecclevox_events_registration_forms', function(Blueprint $table) {
            $table->id();
            $table->timestamps();
            $table->string('name')->nullable();
            $table->string('single_name_option')->default('simple');
            $table->string('every_name_option')->default('simple');

            $table->string('single_address')->default(true);
            $table->string('every_address')->default(false);

//            $table->boolea('every_email')->default(false);
            $table->string('single_phone')->default('no');
            $table->string('every_phone')->default('no');

            $table->json('single_fields')->nullable();
            $table->json('every_fields')->nullable();

        });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::dropIfExists('ecclevox_events_registration_forms');

        Schema::table('ecclevox_events_events', function(Blueprint $table) {
            $table->dropColumn('registration_form_id');
        });
    }
};
