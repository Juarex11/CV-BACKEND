<?php

namespace App\Http\Controllers;

use App\Models\RecursoEmpresa;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class RecursoEmpresaController extends Controller
{
    // ==============================
    // Mostrar recursos (solo el primero)
    // ==============================
    public function show()
    {
        $recurso = RecursoEmpresa::first();

        if (!$recurso) {
            return response()->json(['message' => 'No hay recursos registrados.'], 404);
        }

        return response()->json($recurso);
    }

    // ==============================
    // Crear o actualizar automáticamente
    // ==============================
    public function store(Request $request)
    {
        if ($request->_method === 'PUT') {
            return $this->updateAuto($request);
        }

        $request->validate([
            'logo_url' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            'portada_url' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:4096',
        ]);

        $rutaCarpeta = base_path('storage/app/public/images/empresa');
        if (!file_exists($rutaCarpeta)) mkdir($rutaCarpeta, 0777, true);

        $recurso = RecursoEmpresa::first() ?? new RecursoEmpresa();

        // ==============================
        // LOGO
        // ==============================
        if ($request->hasFile('logo_url')) {
            // Eliminar logo anterior
            if ($recurso->logo_url && file_exists(base_path('public_html/' . $recurso->logo_url))) {
                unlink(base_path('public_html/' . $recurso->logo_url));
            }

            $file = $request->file('logo_url');
            $nombreArchivo = 'logo_' . Str::slug(pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME), '_') . '_' . now()->format('Ymd_His') . '.' . $file->getClientOriginalExtension();

            $file->move($rutaCarpeta, $nombreArchivo);
            $recurso->logo_url = 'storage/images/empresa/' . $nombreArchivo;
        }

        // ==============================
        // PORTADA
        // ==============================
        if ($request->hasFile('portada_url')) {
            // Eliminar portada anterior
            if ($recurso->portada_url && file_exists(base_path('public_html/' . $recurso->portada_url))) {
                unlink(base_path('public_html/' . $recurso->portada_url));
            }

            $file = $request->file('portada_url');
            $nombreArchivo = 'portada_' . Str::slug(pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME), '_') . '_' . now()->format('Ymd_His') . '.' . $file->getClientOriginalExtension();

            $file->move($rutaCarpeta, $nombreArchivo);
            $recurso->portada_url = 'storage/images/empresa/' . $nombreArchivo;
        }

        $recurso->save();

        return response()->json([
            'message' => $recurso->wasRecentlyCreated
                ? 'Recursos creados correctamente.'
                : 'Recursos actualizados correctamente.',
            'recurso' => $recurso
        ]);
    }

    // ==============================
    // Actualizar automáticamente (sin pasar ID)
    // ==============================
    public function updateAuto(Request $request)
    {
        $recurso = RecursoEmpresa::first();

        if (!$recurso) {
            return response()->json(['message' => 'No hay registro para actualizar.'], 404);
        }

        $request->validate([
            'logo_url' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            'portada_url' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:4096',
        ]);

        $rutaCarpeta = base_path('storage/app/public/images/empresa');
        if (!file_exists($rutaCarpeta)) mkdir($rutaCarpeta, 0777, true);

        // LOGO
        if ($request->hasFile('logo_url')) {
            if ($recurso->logo_url && file_exists(base_path('public_html/' . $recurso->logo_url))) {
                unlink(base_path('public_html/' . $recurso->logo_url));
            }

            $file = $request->file('logo_url');
            $nombreArchivo = 'logo_' . Str::slug(pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME), '_') . '_' . now()->format('Ymd_His') . '.' . $file->getClientOriginalExtension();

            $file->move($rutaCarpeta, $nombreArchivo);
            $recurso->logo_url = 'storage/images/empresa/' . $nombreArchivo;
        }

        // PORTADA
        if ($request->hasFile('portada_url')) {
            if ($recurso->portada_url && file_exists(base_path('public_html/' . $recurso->portada_url))) {
                unlink(base_path('public_html/' . $recurso->portada_url));
            }

            $file = $request->file('portada_url');
            $nombreArchivo = 'portada_' . Str::slug(pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME), '_') . '_' . now()->format('Ymd_His') . '.' . $file->getClientOriginalExtension();

            $file->move($rutaCarpeta, $nombreArchivo);
            $recurso->portada_url = 'storage/images/empresa/' . $nombreArchivo;
        }

        $recurso->save();

        return response()->json([
            'message' => 'Recursos actualizados correctamente.',
            'recurso' => $recurso
        ]);
    }

    // ==============================
    // Actualizar por ID explícitamente
    // ==============================
    public function update(Request $request, $id)
    {
        $recurso = RecursoEmpresa::find($id);

        if (!$recurso) {
            return response()->json(['message' => 'Registro no encontrado.'], 404);
        }

        $request->validate([
            'logo_url' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            'portada_url' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:4096',
        ]);

        $rutaCarpeta = base_path('storage/app/public/images/empresa');
        if (!file_exists($rutaCarpeta)) mkdir($rutaCarpeta, 0777, true);

        // LOGO
        if ($request->hasFile('logo_url')) {
            if ($recurso->logo_url && file_exists(base_path('public_html/' . $recurso->logo_url))) {
                unlink(base_path('public_html/' . $recurso->logo_url));
            }

            $file = $request->file('logo_url');
            $nombreArchivo = 'logo_' . Str::slug(pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME), '_') . '_' . now()->format('Ymd_His') . '.' . $file->getClientOriginalExtension();

            $file->move($rutaCarpeta, $nombreArchivo);
            $recurso->logo_url = 'storage/images/empresa/' . $nombreArchivo;
        }

        // PORTADA
        if ($request->hasFile('portada_url')) {
            if ($recurso->portada_url && file_exists(base_path('public_html/' . $recurso->portada_url))) {
                unlink(base_path('public_html/' . $recurso->portada_url));
            }

            $file = $request->file('portada_url');
            $nombreArchivo = 'portada_' . Str::slug(pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME), '_') . '_' . now()->format('Ymd_His') . '.' . $file->getClientOriginalExtension();

            $file->move($rutaCarpeta, $nombreArchivo);
            $recurso->portada_url = 'storage/images/empresa/' . $nombreArchivo;
        }

        $recurso->save();

        return response()->json([
            'message' => 'Recursos actualizados correctamente.',
            'recurso' => $recurso
        ]);
    }
}

