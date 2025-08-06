<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
//libreria SoftDeletes - eliminacion lógica para tabla usuario
use Illuminate\Database\Eloquent\SoftDeletes;

class User extends Authenticatable
{
    /** @use HasFactory<\Database\Factories\UserFactory> */
    use HasFactory, Notifiable, SoftDeletes;

    /**
     * The attributes that are mass assignable.
     *
     * @var list<string>
     */

        //por si no se conecte con las tablas por el nombre en singular
        protected $table = 'users';

    protected $dates = ['deleted_at'];

    //Campos que son rellenables
    protected $fillable = [
        'nombres',
        'apellidos',
        'telefono',
        'foto',
        'email',
        'password',
        'rol_id',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var list<string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }

    //Relaciones con los otros Modelos
    public function role(){
        return $this->belongsTo(Role::class, 'rol_id');
    }

    public function reservations(){
        return $this->hasMany(Reservation::class);
    }

    public function consultantReservations(){
        return $this->hasMany(Reservation::class,'consultant_id');
    }
}
