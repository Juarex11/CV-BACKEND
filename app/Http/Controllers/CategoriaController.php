<?php

namespace App\Http\Controllers;

use App\Models\Categoria;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class CategoriaController extends Controller
{
    // ================== LISTAR TODAS ==================
    public function index()
    {
        return response()->json(Categoria::all(), 200);
    }

    // ================== CREAR ==================
    public function store(Request $request)
    {
        $request->validate([
            'nombre' => 'required|string|max:255',
            'descripcion' => 'nullable|string',
            'estado' => 'required|boolean',
            'imagen' => 'nullable|image|mimes:jpeg,png,jpg|max:2048'
        ]);

        $categoria = new Categoria();
        $categoria->nombre = $request->nombre;
        $categoria->descripcion = $request->descripcion;
        $categoria->estado = $request->estado;

        // --- Manejo de imagen ---
        if ($request->hasFile('imagen')) {
            $file = $request->file('imagen');

            // Generar nombre limpio y único
            $nombreLimpio = Str::slug($request->nombre, '_');
            $timestamp = now()->format('Ymd_His');
            $extension = $file->getClientOriginalExtension();
            $nombreArchivo = "{$nombreLimpio}_{$timestamp}.{$extension}";

            // Ruta destino dentro de storage
            $rutaDestino = base_path('storage/app/public/images/categorias');

            // Crear carpeta si no existe
            if (!file_exists($rutaDestino)) {
                mkdir($rutaDestino, 0777, true);
            }

            // Mover el archivo
            $file->move($rutaDestino, $nombreArchivo);

            // Guardar en la BD la ruta visible (a través del symlink)
            $categoria->imagen_url = "storage/images/categorias/" . $nombreArchivo;
        }

        $categoria->save();

        return response()->json([
            'message' => 'Categoría creada con éxito',
            'data' => $categoria
        ], 201);
    }

    // ================== MOSTRAR UNA ==================
    public function show($id_categoria)
    {
        $categoria = Categoria::find($id_categoria);

        if (!$categoria) {
            return response()->json(['message' => 'Categoría no encontrada'], 404);
        }

        return response()->json($categoria, 200);
    }

    // ================== ACTUALIZAR ==================
    public function update(Request $request, $id_categoria)
    {
        $categoria = Categoria::find($id_categoria);

        if (!$categoria) {
            return response()->json(['message' => 'Categoría no encontrada'], 404);
        }

        $request->validate([
            'nombre' => 'sometimes|string|max:255',
            'descripcion' => 'nullable|string',
            'estado' => 'sometimes|boolean',
            'imagen' => 'nullable|image|mimes:jpeg,png,jpg|max:2048'
        ]);

        if ($request->filled('nombre')) $categoria->nombre = $request->nombre;
        if ($request->filled('descripcion')) $categoria->descripcion = $request->descripcion;
        if ($request->has('estado')) $categoria->estado = $request->estado;

        // --- Actualizar imagen ---
        if ($request->hasFile('imagen')) {
            // Borrar imagen anterior
            if ($categoria->imagen_url && file_exists(base_path('public_html/' . $categoria->imagen_url))) {
                unlink(base_path('public_html/' . $categoria->imagen_url));
            }

            $file = $request->file('imagen');
            $nombreLimpio = Str::slug($request->nombre ?? $categoria->nombre, '_');
            $timestamp = now()->format('Ymd_His');
            $extension = $file->getClientOriginalExtension();
            $nombreArchivo = "{$nombreLimpio}_{$timestamp}.{$extension}";

            $rutaDestino = base_path('storage/app/public/images/categorias');

            if (!file_exists($rutaDestino)) {
                mkdir($rutaDestino, 0777, true);
            }

            $file->move($rutaDestino, $nombreArchivo);

            $categoria->imagen_url = "storage/images/categorias/" . $nombreArchivo;
        }

        $categoria->save();

        return response()->json([
            'message' => 'Categoría actualizada correctamente',
            'data' => $categoria
        ], 200);
    }

    // ================== ELIMINAR ==================
    public function destroy($id_categoria)
    {
        $categoria = Categoria::find($id_categoria);

        if (!$categoria) {
            return response()->json(['message' => 'Categoría no encontrada'], 404);
        }

        // Eliminar imagen física si existe
        if ($categoria->imagen_url && file_exists(base_path('public_html/' . $categoria->imagen_url))) {
            unlink(base_path('public_html/' . $categoria->imagen_url));
        }

        $categoria->delete();

        return response()->json(['message' => 'Categoría eliminada con éxito'], 200);
    }
}
