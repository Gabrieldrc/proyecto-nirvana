# Reglas Globales del Proyecto - Godot 4.6.1

## Arquitectura
1. **Composición sobre Herencia**: No usar scripts gigantes. Usar Nodos Componentes en 'src/components/'.
2. **Data-Driven**: Prohibido hardcodear valores (velocidad, daño). Usar Custom Resources (.tres).
3. **Comunicación**: 
   - Hacia abajo (Padre a Hijo): Llamada de función.
   - Hacia arriba (Hijo a Padre): Señales (Signals).
   - Entre Hermanos: A través del padre o mediante señales.

## Estándar de Código
- PascalCase para Nodos y Escenas.
- snake_case para variables y funciones.
- Tipado fuerte siempre: 'var speed: float = 0.0'.