<?php

namespace App\Http\Controllers;

use App\Models\Producto;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class ProductoController extends Controller
{
    // ================== LISTAR TODOS ==================
public function index()
{
    // Cargamos los productos junto con los datos del negocio
    $productos = Producto::with('negocio')->get();

    // Retornar los productos con los datos de negocio
    return response()->json($productos, 200);
}
    // ================== CREAR ==================
    public function store(Request $request)
    {
        $request->validate([
            'nombre' => 'required|string|max:100',
            'descripcion' => 'nullable|string|max:200',
            'precio' => 'required|numeric',
            'id_categoria' => 'required|integer',
            'estado' => 'required|boolean',
            'imagen' => 'nullable|image|mimes:jpeg,png,jpg|max:2048'
        ]);

        $producto = new Producto();
        $producto->nombre = $request->nombre;
        $producto->descripcion = $request->descripcion;
        $producto->precio = $request->precio;
        $producto->id_categoria = $request->id_categoria;
        $producto->estado = $request->estado;

        // --- Manejo de imagen ---
        if ($request->hasFile('imagen')) {
            $file = $request->file('imagen');

            // Generar nombre limpio y único
            $nombreLimpio = Str::slug($request->nombre, '_');
            $timestamp = now()->format('Ymd_His');
            $extension = $file->getClientOriginalExtension();
            $nombreArchivo = "{$nombreLimpio}_{$timestamp}.{$extension}";

            // Ruta destino dentro de storage
            $rutaDestino = base_path('storage/app/public/images/productos');

            // Crear carpeta si no existe
            if (!file_exists($rutaDestino)) {
                mkdir($rutaDestino, 0777, true);
            }

            // Mover el archivo
            $file->move($rutaDestino, $nombreArchivo);

            // Guardar en la BD la ruta visible (a través del symlink)
            $producto->imagen_url = "storage/images/productos/" . $nombreArchivo;
        }

        $producto->save();

        return response()->json([
            'message' => 'Producto creado con éxito',
            'data' => $producto
        ], 201);
    }

    // ================== MOSTRAR UNO ==================
    public function show($id_producto)
    {
        $producto = Producto::find($id_producto);

        if (!$producto) {
            return response()->json(['message' => 'Producto no encontrado'], 404);
        }

        return response()->json($producto, 200);
    }

    // ================== ACTUALIZAR ==================
    public function update(Request $request, $id_producto)
    {
        $producto = Producto::find($id_producto);

        if (!$producto) {
            return response()->json(['message' => 'Producto no encontrado'], 404);
        }

        $request->validate([
            'nombre' => 'sometimes|string|max:100',
            'descripcion' => 'nullable|string|max:200',
            'precio' => 'sometimes|numeric',
            'id_categoria' => 'sometimes|integer',
            'estado' => 'sometimes|boolean',
            'imagen' => 'nullable|image|mimes:jpeg,png,jpg|max:2048'
        ]);

        if ($request->filled('nombre')) $producto->nombre = $request->nombre;
        if ($request->filled('descripcion')) $producto->descripcion = $request->descripcion;
        if ($request->filled('precio')) $producto->precio = $request->precio;
        if ($request->has('id_categoria')) $producto->id_categoria = $request->id_categoria;
        if ($request->has('estado')) $producto->estado = $request->estado;

        // --- Actualizar imagen ---
        if ($request->hasFile('imagen')) {
            // Borrar imagen anterior
            if ($producto->imagen_url && file_exists(base_path('public_html/' . $producto->imagen_url))) {
                unlink(base_path('public_html/' . $producto->imagen_url));
            }

            $file = $request->file('imagen');
            $nombreLimpio = Str::slug($request->nombre ?? $producto->nombre, '_');
            $timestamp = now()->format('Ymd_His');
            $extension = $file->getClientOriginalExtension();
            $nombreArchivo = "{$nombreLimpio}_{$timestamp}.{$extension}";

            $rutaDestino = base_path('storage/app/public/images/productos');

            if (!file_exists($rutaDestino)) {
                mkdir($rutaDestino, 0777, true);
            }

            $file->move($rutaDestino, $nombreArchivo);

            $producto->imagen_url = "storage/images/productos/" . $nombreArchivo;
        }

        $producto->save();

        return response()->json([
            'message' => 'Producto actualizado correctamente',
            'data' => $producto
        ], 200);
    }

    // ================== ELIMINAR ==================
    public function destroy($id_producto)
    {
        $producto = Producto::find($id_producto);

        if (!$producto) {
            return response()->json(['message' => 'Producto no encontrado'], 404);
        }

        // Eliminar imagen física si existe
        if ($producto->imagen_url && file_exists(base_path('public_html/' . $producto->imagen_url))) {
            unlink(base_path('public_html/' . $producto->imagen_url));
        }

        $producto->delete();

        return response()->json(['message' => 'Producto eliminado con éxito'], 200);
    }

    public function productosLibres()
{
    return response()->json(
        Producto::whereNull('id_negocio')->get(),
        200
    );
}
public function quitarDelNegocio($id)
{
    $producto = Producto::find($id);

    if (!$producto) {
        return response()->json(['message' => 'Producto no encontrado'], 404);
    }

    $producto->id_negocio = null;
    $producto->save();

    return response()->json([
        'message' => 'Producto removido del negocio',
        'data' => $producto
    ], 200);
}
}
