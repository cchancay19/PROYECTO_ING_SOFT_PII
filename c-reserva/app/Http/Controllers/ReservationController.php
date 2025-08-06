<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Reservation;
use Illuminate\Http\Request;

class ReservationController extends Controller
{
    public function index(){
        $reservations = Reservation::with(['user','consultant'])->get();
        return view('reservations.index',compact('reservations'));
    }

    public function create(){
        $users = User::where('rol_id', 3)->whereNull('deleted_at')->get();

        $consultants = User::where('rol_id', 2)->whereNull('deleted_at')->get();

        return view('reservations.create',compact('users','consultants'));
    }

    public function store(Request $request){
        $request->validate([
            'user_id' => 'required|exist:users,id',
            'consultand_id' => 'required|exists:users,id',
            'reservation_date' => 'required|date',
            'start_time' => 'required|date_format:H:i|after_or_equal:09:00|before_or_equal:16:00',
            'end_time' => 'required|date_format:H:i|before_or_equal:16:00',
            'reservation_status' => 'required|in:pendiente,confirmada,cancelada',
            'payment_status' => 'required|in:pendiente,pagado,fallido',
            'total_amount' => 'required|numeric|min:0',

        ]);

        $reservation = Reservation::create([
            'user_id' => $request -> user_id,
            'consultand_id' => $request -> consultand_id,
            'reservation_date' => $request -> reservation_date,
            'start_time' => $request -> start_time,
            'end_time' => $request -> end_time,
            'reservation_status' => $request -> reservation_status,
            'payment_status' => $request -> payment_status,
            'total_amount' => $request -> total_amount,
        ]);

        return redirect()->route('reservation.index')->with('success','Reserva creada correctamnte');

    }
}
