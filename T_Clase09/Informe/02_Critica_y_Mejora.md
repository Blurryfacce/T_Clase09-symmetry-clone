# Fase C — Análisis Crítico y Propuesta de Mejora

## 1. Falla detectada en la app original

**Problema:** el catálogo de ejercicios de Symmetry supera los **300
ítems**. Para localizar un ejercicio puntual (p. ej. "Peso muerto rumano")
el usuario debe recorrer una lista larga o entrar a una pantalla de
búsqueda separada de la lista principal, perdiendo el contexto visual del
catálogo y el filtro por grupo muscular. Es el mismo patrón de fricción
descrito en el ejemplo de Spotify del taller: *"la búsqueda a veces
requiere demasiados taps"*.

Además, cuando un ejercicio sube de rango (bronce → plata → oro...), la
app no da una **retroalimentación visual inmediata** dentro de la propia
lista — el usuario solo lo nota si entra al detalle del ejercicio, lo cual
reduce el efecto motivacional de la mecánica de gamificación (uno de los
pilares de marketing de la app).

## 2. Impacto en la experiencia de usuario

- **Navegación:** más taps = más fricción = menor probabilidad de que el
  usuario complete la acción de buscar un ejercicio a mitad de un
  entrenamiento (momento de baja paciencia).
- **Motivación:** la app vende la idea de "convertir el gimnasio en un
  juego" mediante rangos; si subir de rango no se *siente* en el momento,
  se pierde el refuerzo positivo inmediato que hace efectivas a las
  mecánicas de gamificación (principio de *feedback loop* corto).

## 3. Mejora implementada en el clon

Ambas fallas se resolvieron directamente en
`T_Clase09/app/lib/screens/exercises_screen.dart`:

1. **Búsqueda y filtros persistentes sobre la lista** (`SliverPersistentHeader`
   con `pinned: true`): la barra de búsqueda y los `ChoiceChip` de grupo
   muscular quedan fijos en la parte superior mientras se hace scroll sobre
   el `SliverList` de resultados. El usuario filtra sin salir de la
   pantalla ni perder la posición — de "abrir pantalla de búsqueda → escribir
   → volver" pasamos a "escribir directamente sobre la lista visible", en
   una sola interacción.
2. **Retroalimentación visual instantánea de rango** (`RankBadge` +
   `ExerciseTile`): cuando un ejercicio cruza el umbral de un nuevo rango
   (`justRankedUp`), su tarjeta recibe un borde con el color del rango y la
   insignia se anima con un `TweenAnimationBuilder` (efecto *pop* tipo
   `Curves.elasticOut`), visible directamente en el listado, sin necesidad
   de abrir el detalle del ejercicio.

## 4. Sustento técnico

- El filtro combina `_query` (texto) y `_selectedGroup` (chip) sobre la
  lista ya cargada en memoria — operación `O(n)` sobre datos ya
  descargados, sin llamadas de red adicionales, por lo que el filtrado se
  siente instantáneo incluso con 320 ejercicios.
- El header persistente usa `SliverPersistentHeaderDelegate` con
  `minExtent == maxExtent` fijos, evitando relayouts costosos durante el
  scroll (clave para mantener el objetivo de 60 FPS del taller).
- La animación de rango es de una sola vez (`TweenAnimationBuilder`, no un
  controller que se repite indefinidamente), por lo que no añade carga
  continua a la CPU/GPU mientras se hace scroll.

## 5. Resultado

Con este cambio, encontrar un ejercicio por nombre o grupo muscular pasa de
~3 pasos (abrir búsqueda → escribir → cerrar teclado/volver) a **1 paso**
(escribir directamente sobre la lista), y el momento de "subir de rango" —
el gancho motivacional central de Symmetry — se refuerza visualmente en el
mismo instante en que el usuario ve la lista, sin taps adicionales.
