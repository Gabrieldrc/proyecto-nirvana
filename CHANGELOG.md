# Changelog

Repositorio: [https://github.com/Gabrieldrc/proyecto-nirvana](https://github.com/Gabrieldrc/proyecto-nirvana)

## [0.1.0] - 2026-03-09

### Añadido
- **US-01: Locomoción del Jugador** - Implementación completa según especificaciones técnicas.
  - Arquitectura: `CharacterBody2D` con `VelocityComponent` para composición sobre herencia.
  - Input: Uso de `InputMap` de Godot con acciones `move_left` (A/←), `move_right` (D/→), `jump` (Espacio). No se hardcodean teclas.
  - Datos: `PlayerMovementData` (Resource) inyectado al componente de velocidad, con `@export` para `walk_speed`, `run_multiplier`, `jump_force`, `gravity_scale`, `acceleration`, `friction`.
  - Componentes creados:
    - `VelocityComponent` (puro, en `src/components/motion/`): Maneja aceleración, fricción, gravedad y salto.
    - `PlayerMovementData` (Resource, en `src/actors/player/resources/`).
  - Actor Player: `CharacterBody2D` en `src/actors/player/`, coordina el componente vía llamadas directas (padre→hijo).
  - Estructura de archivos: Siguiendo reglas de encapsulación total y localidad de datos.
  - Estándares de código: Tipado fuerte, snake_case, PascalCase para nodos.
  - Actualización de `project.godot` con acciones de InputMap.
