@extends('layouts.app')

@section('content')

                    <!-- start page title -->
                    <div class="row">
                        <div class="col-12">
                            <div class="page-title-box d-sm-flex align-items-center justify-content-between">
                                <h4 class="mb-sm-0">Listado de Reservas</h4>

                                <div class="page-title-right">
                                    <ol class="breadcrumb m-0">
                                        <li class="breadcrumb-item"><a href="javascript: void(0);">Reservas</a></li>
                                        <li class="breadcrumb-item active">Lista de Reservas</li>
                                    </ol>
                                </div>

                            </div>
                        </div>
                    </div>
                    <!-- end page title -->

                    <div class="row">
                        <div class="col-lg-12">
                            <div class="card">
                                <div class="card-header">
                                    <h5 class="card-title mb-0">Reservas</h5>
                                </div>
                                <div class="card-body">
                                    <a href="{{ route('reservations.create') }}" class="btn btn-primary waves-effect waves-light">Nueva Reserva</a>
                                    <br>
                                    <br>
                                    <table id="reservationsTable" class="table table-bordered dt-responsive nowrap table-striped align-middle" style="width:100%">
                                        <thead>
                                            <tr>
                                                <th>Usuario</th>
                                                <th>Consultor|empleado</th>
                                                <th>Fecha</th>
                                                <th>Hora inicio</th>
                                                <th>hora fin</th>
                                                <th>Estado del Pago</th>
                                                <th>Estado de la Reserva</th>
                                                <th>Acciones</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            @foreach($reservations as $reservation)
                                            <tr>
                                                <td>{{ $reservation -> user->nombres }} {{ $reservation -> user->apellidos }}</td>
                                                <td>{{ $reservation -> consultant->nombres }} {{ $reservation -> consultant->apellidos }}</td>
                                                <td>{{ $reservation -> reservation_date }}</td>
                                                <td>{{ $reservation -> start_time }}</td>
                                                <td>{{ $reservation -> end_time }}</td>
                                                <td>{{ $reservation -> payment_status }}</td>
                                                <td>{{ $reservation -> reservation_status }}</td>
                                                <td>
                                                    <a href="#" class="btn btn-warning btn-sm">Editar</a>
                                                    <button type="button" class="btn btn-danger ">Cancelar</button>

                                                </td>
                                            </tr>
                                            @endforeach
                                        </tbody>
                                    </table>

                                </div>
                            </div>
                        </div>
                    </div>
@endsection


@push('scripts')
    <script>
        $(document).ready(function(){
            $('#reservationsTable').DataTable();
        });
    </script>

@if(session('success'))
<script>
    Toastify({

     text: "{{ session('success') }}",
     duration: 2000,
     close: true,
     gravity: "top", // top or bottom
     position: "right", // left, center or right
     stopOnFocus: true, // Cuando se da clic se detiene la animación
     style: {
         background: "linear-gradient(to right, #00b09b, #96c93d)",
     },
     }).showToast();
</script>

@endif


@endpush

