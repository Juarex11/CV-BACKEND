<?php

namespace App\Http\Controllers;

use App\Models\Negocio;
use App\Models\Producto;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Storage;

class NegocioController extends Controller
{
    // ================== LISTAR ==================
    public function index()
    {
        return response()->json(
            Negocio::with('productos')->get(),
            200
        );
    }

    // ================== CREAR NEGOCIO ==================
    public function store(Request $request)
    {
        $request->validate([
            'nombre' => 'required|string|max:150',
            'descripcion' => 'nullable|string|max:255',
            'celular' => 'required|string|max:20',
            'direccion' => 'required|string|max:255',
            'costo_delivery' => 'required|numeric',
            'estado' => 'nullable|boolean',
            'foto' => 'nullable|image|mimes:jpg,jpeg,png|max:2048'
        ]);

        $negocio = new Negocio($request->except('foto'));

        if ($request->hasFile('foto')) {
            $nombre = Str::slug($request->nombre, '_') . '_' . time();
            $ruta = $request->file('foto')
                ->storeAs('images/negocios', "$nombre.jpg", 'public');

            $negocio->foto_url = 'storage/' . $ruta;
        }

        $negocio->save();

        return response()->json([
            'message' => 'Negocio creado correctamente',
            'data' => $negocio
        ], 201);
    }

    // ================== MOSTRAR ==================
    public function show($id)
    {
        $negocio = Negocio::with('productos')->find($id);

        if (!$negocio) {
            return response()->json(['message' => 'Negocio no encontrado'], 404);
        }

        return response()->json($negocio, 200);
    }

    // ================== ASIGNAR PRODUCTOS ==================
    public function asignarProductos(Request $request, $id)
    {
        $request->validate([
            'productos' => 'required|array',
            'productos.*' => 'exists:producto,id_producto'
        ]);

        $negocio = Negocio::find($id);

        if (!$negocio) {
            return response()->json(['message' => 'Negocio no encontrado'], 404);
        }

        Producto::whereIn('id_producto', $request->productos)
            ->whereNull('id_negocio') // SOLO PRODUCTOS LIBRES
            ->update(['id_negocio' => $negocio->id_negocio]);

        return response()->json([
            'message' => 'Productos asignados correctamente'
        ], 200);
    }

    // ================== ACTUALIZAR ==================
    public function update(Request $request, $id)
    {
        $negocio = Negocio::find($id);

        if (!$negocio) {
            return response()->json(['message' => 'Negocio no encontrado'], 404);
        }

        $negocio->fill($request->except('foto'));

        if ($request->hasFile('foto')) {
            if ($negocio->foto_url) {
                Storage::disk('public')->delete(
                    str_replace('storage/', '', $negocio->foto_url)
                );
            }

            $nombre = Str::slug($negocio->nombre, '_') . '_' . time();
            $ruta = $request->file('foto')
                ->storeAs('images/negocios', "$nombre.jpg", 'public');

            $negocio->foto_url = 'storage/' . $ruta;
        }

        $negocio->save();

        return response()->json([
            'message' => 'Negocio actualizado',
            'data' => $negocio
        ]);
    }

    // ================== ELIMINAR ==================
    public function destroy($id)
    {
        $negocio = Negocio::find($id);

        if (!$negocio) {
            return response()->json(['message' => 'Negocio no encontrado'], 404);
        }

        // Liberar productos
        Producto::where('id_negocio', $negocio->id_negocio)
            ->update(['id_negocio' => null]);

        if ($negocio->foto_url) {
            Storage::disk('public')->delete(
                str_replace('storage/', '', $negocio->foto_url)
            );
        }

        $negocio->delete();

        return response()->json(['message' => 'Negocio eliminado']);
    }
}
