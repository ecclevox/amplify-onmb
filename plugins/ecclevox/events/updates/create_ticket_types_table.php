<?php namespace Ecclevox\Events\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * CreateTicketTypesTable Migration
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
        Schema::create('ecclevox_events_ticket_types', function (Blueprint $table) {
            $table->id();
            $table->timestamps();
            $table->integer('event_id')->unsigned()->nullable()->index();
//            $table->integer('registration_form_id')->unsigned()->nullable();
            $table->string('name')->nullable()->index();
            $table->double('price', 8, 2)->default(0)->unsigned();
            $table->date('open')->nullable()->index();
            $table->date('close')->nullable()->index();
            $table->smallInteger('max_per_registration')->unsigned()->nullable();
            $table->string('unlock_code')->nullable();
            $table->smallInteger('capacity')->unsigned()->nullable();
            $table->smallInteger('remaining')->unsigned()->nullable();
        });

        Schema::create('ecclevox_events_tickets', function (Blueprint $table) {
            $table->id();
            $table->timestamps();
            $table->integer('ticket_type_id')->unsigned()->nullable()->index();
            $table->integer('registration_id')->unsigned()->nullable()->index();
            $table->string('name_first')->nullable();
            $table->string('name_last')->nullable();
            $table->string('name')->nullable();
            $table->string('name_title')->nullable();
            $table->string('email')->nullable();
            $table->string('phone')->nullable();
            $table->string('address1')->nullable();
            $table->string('address2')->nullable();
            $table->string('city')->nullable();
            $table->string('province')->nullable();
            $table->string('postal')->nullable();
            $table->string('registration')->nullable();
            $table->integer('registration_form_id')->nullable();
            $table->string('email_trail')->nullable();
        });


            Schema::table('ecclevox_events_registrations', function (Blueprint $table) {
//            $table->integer('ticket_type')->unsigned()->nullable()->index();
                $table->string('payment_status')->nullable()->index();
                $table->string('payment_data')->nullable()->index();
                $table->string('payment_total')->nullable();
                $table->string('payment_items')->nullable();
                $table->string('email_trail')->nullable();
            });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::dropIfExists('ecclevox_events_ticket_types');
        Schema::table('ecclevox_events_registrations', function (Blueprint $table) {
            $table->dropColumn(['payment_status', 'payment_data', 'payment_total', 'payment_items', 'email_trail']);
        });
    }
};
