<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Role;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
{
    //Devolver a todos los usuarios en una Vista
    public function index(){
        $usuarios = User::with('role')->get();
        return view('usuarios.index',compact('usuarios'));
    }

    public function create(){
        //Obtener los roles para el combo seleccionable
        $roles = Role::all();
        //devolver la vista de creación de usuarios con los roles disponibles
        return view('usuarios.create',compact('roles'));
    }

    public function store(Request $request){
      //  dd($request->all());
        $request->validate([

            'nombres' => 'required|string|max:255',
            'apellidos' => 'required|string|max:255',
            'telefono' => 'required|string|max:15',
            'email' => 'required|string|email|max:255|unique:users',
            'rol_id' => 'required|integer',
            'foto' => 'nullable|image|mimes:jpg,jpeg,png|max:2048',
        ]);

        $fotoPath = null;
        if($request->hasFile('foto')){
            $fotoPath = $request->file('foto')->store('fotos','public');
        }

        User::create([
            'nombres' => $request->nombres,
            'apellidos' => $request->apellidos,
            'telefono' => $request->telefono,
            'email' => $request->email,
            'rol_id' => $request->rol_id,
            'password' => Hash::make('password'),
            'foto' => $fotoPath,
        ]);

        return redirect()->route('usuarios.index')->with('success', 'Registro CREADO correctamente');
    }

    public function edit($id){
        $usuario = User::findOrFail($id);
        $roles = Role::all();

        return view('usuarios.edit',compact('usuario','roles'));
    }

    public function update(Request $request, $id){
        $request->validate([

            'nombres' => 'required|string|max:255',
            'apellidos' => 'required|string|max:255',
            'telefono' => 'required|string|max:15',
            'email' => 'required|string|email|max:255|unique:users,email,' .$id,
            'rol_id' => 'required|integer',
            'foto' => 'nullable|image|mimes:jpg,jpeg,png|max:2048',
        ]);

        $usuario = User::findOrFail($id);

        if($request->hasFile('foto')){
             $fotoPath = $request->file('foto')->store('fotos','public');
             $usuario->foto = $fotoPath;
        }

        $usuario->update([

            'nombres' => $request->nombres,
            'apellidos' => $request->apellidos,
            'telefono' => $request->telefono,
            'email' => $request->email,
            'rol_id' => $request->rol_id,
        ]);

         return redirect()->route('usuarios.index')->with('success', 'Registro ACTUALIZADO correctamente');
    }

    public function destroy($id){
        $usuario = User::findOrFail($id);
        $usuario->delete();

        return redirect()->route('usuarios.index')->with('success', 'Registro ELIMINADO correctamente');
    }

}
