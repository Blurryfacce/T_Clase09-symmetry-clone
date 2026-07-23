# Fase A — Análisis de Mercado y Psicología del Color

**App seleccionada:** Symmetry: AI Gym Workout Log (también publicada como
"Symmetry: Rutinas Gimnasio IA / Pro")
**Plataformas:** Android (`club.symmetry.application`) e iOS
**Categoría:** Salud y Fitness — entrenamiento de fuerza / bodybuilding

## 1. ¿Qué hace la app?

Symmetry reemplaza a un entrenador personal usando IA: analiza el cuerpo del
usuario a partir de una foto (*AI Body Scan*) para detectar grupos
musculares fuertes/débiles, genera rutinas 100% personalizadas, y convierte
el registro de entrenamientos en un sistema de progresión con más de 300
ejercicios "rankeables" (bronce → plata → oro → platino → diamante), estilo
videojuego. Incluye además una red social para compartir logros y
transformaciones físicas.

## 2. Definición de mercado

| Variable | Descripción |
|---|---|
| **Edad** | 18–35 años, con núcleo fuerte en 20–30. Coincide con la franja etaria más activa en gimnasios y más receptiva a apps con componentes de gamificación. |
| **Intereses** | Fitness, bodybuilding, calistenia, cultura "gym", seguimiento de progreso por datos/estadísticas, contenido fitness en redes sociales (Instagram/TikTok). |
| **Nivel socioeconómico** | Medio y medio-alto: requiere smartphone reciente (la IA de *body scan* necesita cámara/procesamiento decente) y, para desbloquear todo el potencial, constancia de asistencia a gimnasio (cuota mensual). |
| **Perfil psicográfico** | Usuarios "data-driven": quieren ver progreso cuantificado (PRs, volumen, rangos) más que solo "ir a entrenar". Responden bien a mecánicas de gamificación (rachas, niveles, logros) — el mismo público que usa Duolingo, Strava o apps de hábitos. |
| **Nivel de experiencia** | Desde principiante guiado por IA hasta intermedio/avanzado que quiere trackear sobrecarga progresiva con precisión. |

**Conclusión de mercado:** Symmetry apunta a un usuario joven, urbano,
familiarizado con apps freemium y gamificadas, que ve el entrenamiento como
un sistema medible y quiere sentirse "guiado" sin pagar un entrenador
personal tradicional.

## 3. Psicología del color

> Nota metodológica: la paleta exacta se aproximó a partir de material
> público (capturas de tienda, iconografía y reseñas), dado que el acceso a
> las tiendas de apps estuvo bloqueado por la política de red de este
> entorno. Los valores hexadecimales usados en el clon son una
> interpretación fiel del estilo "dark UI + acento energético" propio de
> apps de este género (Symmetry, Strava, Nike Training Club).

| Rol | Color | Hex | Justificación (teoría del color) |
|---|---|---|---|
| **Background** | Negro carbón | `#121212` | Un fondo casi negro reduce la fatiga visual en sesiones largas de registro (a menudo dentro del gimnasio, con luz variable), ahorra batería en pantallas OLED, y hace que cualquier acento de color "flote" y capture la atención inmediatamente — la misma lógica que usa Spotify con su negro `#191414`. |
| **Surface (tarjetas)** | Gris oscuro | `#1C1C1E` | Genera jerarquía y profundidad (elevación) sin salir del esquema oscuro, separando visualmente cada rutina/ejercicio del fondo. |
| **Primario / Acento** | Naranja-rojo energético | `#FF5A36` | El naranja-rojo es el color de **energía, urgencia y adrenalina** en psicología del color — asociado a esfuerzo físico, calor corporal y "fuego" (coincide con el ícono de racha/calorías). Se usa en CTAs, logros e insignias para dirigir la acción del usuario, igual que el verde neón de Spotify (`#1DB954`) comunica "play/acción" en su contexto. |
| **Secundario** | Verde éxito | `#2FD675` | El verde comunica **logro, progreso positivo y "check completado"** — se reserva para confirmaciones (entrenamiento finalizado, barra de progreso) para no competir con el naranja como color de acción principal. |
| **Rangos (gamificación)** | Bronce/Plata/Oro/Platino/Diamante | `#CD7F32` `#C0C0C8` `#FFC94A` `#7FE3E8` `#B985FF` | Replican la semántica universal de medallero de videojuegos: escalan en "valor percibido" de cálido/terroso a frío/brillante, reforzando la sensación de progresión al subir de rango. |
| **Texto principal** | Blanco casi puro | `#F5F5F5` | Máximo contraste sobre el fondo oscuro (accesibilidad AA/AAA) para lectura rápida de números (peso, series, PRs) durante el entrenamiento. |

**Por qué un esquema oscuro + un solo acento cálido dominante:** en apps de
uso "en movimiento" (durante el entrenamiento, con el usuario sudando,
mirando la pantalla brevemente entre series), un sistema de color con alto
contraste y **un único acento dominante** permite escanear la pantalla en
menos de un segundo — el ojo va directo al naranja (acción/CTA) o al verde
(confirmación), sin ambigüedad.

## 4. Auditoría de componentes (listas a clonar)

Se identificaron 3 iterables representativos de la experiencia de Symmetry,
cada uno con un patrón de consumo y densidad de datos distinto:

1. **Lista de rutinas ("Mis rutinas")** — tarjetas con nombre, grupos
   musculares (chips), número de ejercicios, duración estimada y si fue
   generada por IA. Alta densidad de metadatos, baja frecuencia de scroll
   (decenas de rutinas).
2. **Catálogo de ejercicios con ranking** — lista larga (+300 ítems) con
   icono, grupo muscular, PR (récord personal), barra de progreso hacia el
   siguiente rango e insignia de rango. Requiere scroll intensivo y
   filtrado/búsqueda — es el caso de estudio de la Fase C.
3. **Historial de entrenamientos** — feed cronológico de sesiones
   completadas, con fecha relativa, duración, volumen total (kg), calorías
   e indicador de nuevo PR. Alta frecuencia de scroll vertical, patrón tipo
   "feed".

Estas 3 listas se implementan en la Fase B con `ListView.builder` /
`CustomScrollView` + `SliverList`, ver `T_Clase09/app`.
