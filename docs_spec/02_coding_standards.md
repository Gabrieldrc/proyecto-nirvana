# Estándares de Desarrollo y Estabilidad

## Prevención de Corrupción de Escenas
1. **UIDs**: No modifiques manualmente los IDs de los archivos .tscn a menos que sea necesario.
2. **Dependencias**: Si eliminas un script, asegúrate de desvincularlo de cualquier nodo antes de borrar el archivo físico.
3. **Instancias**: Prefiere instanciar escenas hijas en lugar de duplicar nodos complejos.

## Programación
- **Tipado Fuerte**: Es obligatorio. 'var speed: float = 10.0' en lugar de 'var speed = 10'.
- **Señales**: Usar el nuevo sistema de Godot 4: 'signal_name.emit(valor)'.
- **Export**: Usar '@export' para que el Game Designer pueda editar valores desde el inspector de Godot.