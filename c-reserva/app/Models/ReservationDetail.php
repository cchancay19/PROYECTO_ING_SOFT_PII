<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Datebase\Eloquent\Factories\HasFactory;

class ReservationDetail extends Model
{
    //
        use HasFactory;

        //por si no se conecte con las tablas por el nombre en singular
        protected $table = 'reservations_details';

        protected $fillable = [
            'reservation_id',
            'transaction_id',
            'payer_id',
            'payer_email',
            'payment_status',
            'amount',
            'response_json',
        ];

    //relacion con el Modelo Reservation
        public function reservation(){
            return $this->belongsTo(Reservation::class);
        }
}
