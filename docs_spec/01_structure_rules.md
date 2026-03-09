# Guía de Organización de Archivos - Godot 4.6.1

La IA DEBE seguir estas reglas de ubicación para evitar inconsistencias y archivos huérfanos.

## Reglas de Oro
1. **Encapsulación Total**: La escena (.tscn) y su script principal (.gd) DEBEN vivir en la misma carpeta. Ejemplo: 'src/actors/player/player.tscn' y 'src/actors/player/player.gd'.
2. **Localidad de Datos**: Los recursos (.tres) específicos de una entidad viven en una subcarpeta 'resources' dentro de la carpeta del actor. Ejemplo: 'src/actors/player/resources/stats.tres'.
3. **Componentes Puros**: Los componentes en 'src/components/' NO deben tener lógica de negocio del juego, solo funcionalidad atómica (ej. "Mover", "Detectar", "Salud").

## Mapa de Directorios
- **assets/**: Solo archivos crudos (PNG, WAV, OGG, GLB). No guardar .tscn aquí.
- **src/actors/**: Entidades con vida (Player, Enemies, NPCs). Cada uno en su carpeta propia.
- **src/components/**: Nodos reusables para composición. Organizados por categoría (motion, combat, etc.).
- **src/objects/**: Elementos interactivos que no son actores (Plataformas, ítems, trampas).
- **src/common/**: Scripts globales (Autoloads) y utilitarios puros.
- **resources/common/**: Recursos .tres que afectan a todo el juego (Ajustes, Inventario Global).

## Validación de Paths
- Antes de crear un archivo, verifica si el directorio padre ya existe.
- Si vas a mover un archivo, actualiza TODAS las referencias externas en archivos .tscn y .tres.