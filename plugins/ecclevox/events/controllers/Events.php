<?php namespace Ecclevox\Events\Controllers;

use BackendMenu;
use Backend\Classes\Controller;
use Ecclevox\Events\Models\Event;
use Ecclevox\Events\Models\Ticket;
use Illuminate\Support\Facades\Response;
use October\Rain\Support\Facades\Flash;

/**
 * Events Back-end Controller
 */
class Events extends Controller
{
    /**
     * @var array Behaviors that are implemented by this controller.
     */
    public $implement = [
        'Backend.Behaviors.FormController',
        'Backend.Behaviors.ListController',
        'Backend.Behaviors.RelationController',
    ];

    /**
     * @var string Configuration file for the `FormController` behavior.
     */
    public $formConfig = 'config_form.yaml';

    /**
     * @var string Configuration file for the `ListController` behavior.
     */
    public $listConfig = 'config_list.yaml';
    public $relationConfig = 'config_relation.yaml';

    public $requiredPermissions = ['ecclevox.events.manage'];

    public function __construct()
    {
        parent::__construct();

        BackendMenu::setContext('Ecclevox.Events', 'events', 'events');
    }

    public function onExportRegistrations()
    {
        $event = Event::findOrFail($this->params[0]);

        $temp = tempnam(sys_get_temp_dir(), 'amplify-events-');
        $handle = fopen($temp, 'w');

        fputcsv($handle, [
            'Registration ID',
            'Created',
            'Updated',
            'Email',
            'First Name',
            'Last Name',
            'Payment Status',
            'Total Amount',
            'Status'
        ]);

        foreach ($event->registrations as $registration) {
            fputcsv($handle, [
                $registration->id,
                $registration->created_at,
                $registration->updated_at,
                $registration->email,
                $registration->first_name,
                $registration->last_name,
                $registration->payment_status,
//                $registration->payment_data,
                $registration->payment_total,
                $registration->status,
            ]);
        }

        fclose($handle);

        return Response::download($temp, $event->slug . '-registrations.csv');

    }


    public function onExportTickets()
    {
        $event = Event::findOrFail($this->params[0]);

        $temp = tempnam(sys_get_temp_dir(), 'amplify-events-');
        $handle = fopen($temp, 'w');

        $form_columns = [
//            'Ticket ID',
            'Registration ID',
            'Created',
            'Updated',
            'Option',
            'Price',
            'First Name',
            'Last Name',
            'Email',
            'Status',
            'Address 1',
            'Address 2',
            'City',
            'Postal',
            'Phone',
            'Event Date'
        ];

        if( $event->registration_form && is_array($event->registration_form->single_fields) ) {
            foreach( $event->registration_form->single_fields as $question )
                $form_columns[] = $question['question'];
        }

        // we need to build a list of "extra" columns based on ticket extra forms used
        $moreColumns = [];
        $ticketFormColumnIndex = count($form_columns);
        $ticketFormColumnIndexes = [];
        foreach( $event->attendees as $ticket ) {
            if( $ticket->type->registration_form && $ticket->type->registration_form->single_fields )
                foreach( $ticket->type->registration_form->single_fields as $j => $question ) {
                    $jj = $j +1;
                    if( !isset( $moreColumns[ $ticket->type->registration_form->id . '.' . $jj ] ) )
                        $moreColumns[ $ticket->type->registration_form->id . '.' . $jj ] = $question['question'];

                    $ticketFormColumnIndexes[ $ticket->type->registration_form->id . '.' . $jj ] = $ticketFormColumnIndex;
                    $ticketFormColumnIndex++;
                }
        }


        fputcsv($handle, $form_columns + $moreColumns);

        foreach ($event->attendees as $ticket) {
            $row = [
                $ticket->transaction?->id,
                $ticket->created_at,
                $ticket->updated_at,
                $ticket->type->name,
                '$' . number_format($ticket->type->price, 0),
                $ticket->name_first,
                $ticket->name_last,
                $ticket->email,
                $ticket->status,
                $ticket->address1,
                $ticket->address2,
                $ticket->city,
                $ticket->postal,
                $ticket->phone,
                ( $ticket->event->series_option == 'select' ) ? $ticket->event_dates[0]->short : 'else',
            ];

            if( $event->registration_form && is_array($event->registration_form->single_fields) ) {
                foreach( $event->registration_form->single_fields as $i => $question ) {
                    $answer = $ticket->getRegistrationValue( $event->registration_form->id, ($i +1) );
                    $row[] = is_array($answer) ? implode(' | ', $answer) : $answer;
                }
//                    $row[] = (is_array($ticket->registration) && isset($ticket->registration[$i])) ?
//                        $ticket->registration[$i] : '';
            }

            $ticketFormValues = [];

            if( $ticket->type->registration_form && is_array($ticket->type->registration_form->single_fields) ) {
                foreach( $ticket->type->registration_form->single_fields as $i => $question ) {
                    $answer = $ticket->getRegistrationValue( $ticket->type->registration_form->id, ($i +1) );
                    $ticketFormValues[ $ticket->type->registration_form->id . '.' . ($i +1) ] =
                        is_array($answer) ? implode(' | ', $answer) : $answer;
//                    $row[] = is_array($answer) ? implode(' | ', $answer) : $answer;
                }
            }

            foreach( $ticketFormColumnIndexes as $ticketFormColumnIndex => $ticketFormColumn ) {
                $row[] = isset( $ticketFormValues[ $ticketFormColumnIndex ] ) ? $ticketFormValues[ $ticketFormColumnIndex ] : '';
            }

            fputcsv($handle, $row);
        }

        fclose($handle);

        return Response::download($temp, $event->slug . '-tickets.csv');

    }


    public function onReplicate() {
        $checked_items_ids = input('checked');

        foreach ($checked_items_ids as $id)
        {
            $original = Event::findOrFail($id);
            $replica = $original->replicate();
            $replica->title = $original->title . ' (copy)';
            $replica->slug = $original->slug . '_copy';
            $replica->featured = false;
            $replica->enabled = false;
            $replica->save();
        }

        Flash::success('Event(s) Copied');
        return $this->listRefresh();
    }
}
