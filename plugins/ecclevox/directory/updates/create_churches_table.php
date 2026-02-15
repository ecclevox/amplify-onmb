<?php namespace Ecclevox\Directory\Updates;

use Schema;
use October\Rain\Database\Schema\Blueprint;
use October\Rain\Database\Updates\Migration;

/**
 * CreateChurchesTable Migration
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
        Schema::create('ecclevox_directory_churches', function(Blueprint $table) {
            $table->id();
            $table->timestamps();
            $table->integer('sort_order')->unsigned()->nullable()->index();
            $table->string('name')->nullable()->index();
            $table->string('slug')->nullable()->index();

            $table->string('short')->nullable()->index();

            $table->text('intro')->nullable();
            $table->string('url')->nullable();

            $table->string('addresses_heading')->nullable();

            $table->decimal('lat', 9, 6)->nullable()->index();
            $table->decimal('long', 9, 6)->nullable()->index();
            $table->boolean('shown')->default(1)->index();
        });
    }

    /**
     * down reverses the migration
     */
    public function down()
    {
        Schema::dropIfExists('ecclevox_directory_churches');
    }
};
