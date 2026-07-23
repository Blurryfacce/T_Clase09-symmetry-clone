# T. Clase 09 — Native UI Re-Engineering & UX Analysis

**App clonada:** Symmetry: AI Gym Workout Log
**Tecnología:** Flutter (Dart) — sin WebViews, renderizado 100% con el motor
Skia de Flutter.

## Estructura

```
T_Clase09/
├── Documentacion/
│   └── 01_Analisis_Mercado_Color.md   # Fase A: mercado, color, auditoría de listas
├── Informe/
│   └── 02_Critica_y_Mejora.md         # Fase C: falla detectada + mejora implementada
└── app/                                # Fase B: proyecto Flutter (el clon)
    └── lib/
        ├── theme/        # Paleta y ThemeData (ver Documentacion/01_...)
        ├── models/       # Routine, Exercise, HistoryEntry
        ├── data/         # Generador de datos simulados (mock_data.dart)
        ├── widgets/       # RoutineCard, ExerciseTile, HistoryTile, RankBadge,
        │                   PressScale, StaggeredEntrance, ShimmerPlaceholder
        └── screens/      # RoutinesScreen, ExercisesScreen, HistoryScreen, MainShell
```

## Las 3 listas implementadas

| Lista | Widget | Volumen simulado | Patrón |
|---|---|---|---|
| Mis rutinas | `RoutinesScreen` (`ListView.builder`) | 40 rutinas | Tarjetas densas, scroll ocasional |
| Ejercicios (con ranking) | `ExercisesScreen` (`CustomScrollView` + `SliverList` + búsqueda/filtro pinned) | 320 ejercicios | Scroll intensivo, requiere búsqueda — ver Fase C |
| Historial | `HistoryScreen` (`ListView.builder`) | 150 sesiones | Feed cronológico |

## Performance y buenas prácticas de listas

- Todas las listas usan constructores perezosos (`ListView.builder` /
  `SliverChildBuilderDelegate`), por lo que solo se construyen los ítems
  visibles en viewport, sin importar que el dataset simulado tenga cientos
  de registros.
- Cada ítem tiene una `Key` estable (`ValueKey(id)`) para que Flutter pueda
  reciclar/reordenar elementos sin reconstruir subárboles innecesarios.
- El header de búsqueda de `ExercisesScreen` usa `SliverPersistentHeader`
  con extensión fija, evitando relayouts costosos durante el scroll.

## Micro-animaciones y estados

- **Entrada escalonada:** `StaggeredEntrance` anima fade + slide de cada
  ítem al aparecer.
- **Feedback táctil:** `PressScale` encoge levemente cualquier tarjeta al
  presionarla.
- **Estado de carga:** `ShimmerPlaceholder` simula el *skeleton loading*
  mientras "llegan" los datos.
- **Retroalimentación de logro:** `RankBadge` anima con `elasticOut` cuando
  un ejercicio sube de rango (parte de la mejora de Fase C).

## Cómo correr el proyecto

```bash
cd T_Clase09/app
flutter pub get
flutter run          # dispositivo/emulador
flutter analyze       # análisis estático
flutter test          # pruebas de widgets
```

## Fases del taller

- **Fase A** → `Documentacion/01_Analisis_Mercado_Color.md`
- **Fase B** → código en `app/`
- **Fase C** → `Informe/02_Critica_y_Mejora.md`
