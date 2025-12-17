<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Negocio extends Model
{
    use HasFactory;

    protected $table = "negocio";
    protected $primaryKey = "id_negocio";
    public $timestamps = false;

    protected $fillable = [
        'nombre',
        'descripcion',
        'celular',
        'direccion',
        'foto_url',
        'costo_delivery',
        'estado'
    ];

    public function productos()
    {
        return $this->hasMany(Producto::class, 'id_negocio');
    }
}
