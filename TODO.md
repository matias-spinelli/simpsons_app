# 🧠 TODO — Simpsons Flutter App (actualizado)

## 🚀 Etapa 1: Estructura básica y primer consumo
- [x] Crear proyecto Flutter (`flutter create simpsons_app`)
- [x] Configurar colores base (amarillo Simpsons, azul, rojo, blanco)
- [x] Crear modelo `Character` (actualizado al JSON real: id, name, gender, occupation, status, portrait_path -> image, phrases, age, birthdate)
- [x] Crear `ApiService` y consumir `https://thesimpsonsapi.com/api/characters`
- [x] Ajustado para leer `results`, `next`, `prev`, `pages`, `count`
- [x] `fetchCharacters({page = 1})` devuelve `Map<String, dynamic>` con `characters` (List<Character>) y metadatos
- [x] Mostrar grilla de personajes (`CharactersListScreen`)
- [x] `FutureBuilder<Map<String, dynamic>>` usado correctamente
- [x] Mostrar pantalla de detalle (`CharacterDetailScreen`) (básica)
- [ ] Validar que funcione bien en iOS, Android y Web
- [ ] Manejar error visual si no hay conexión o si la API falla
- [ ] Añadir loading más simpático (con imagen o animación de Homer)

---

## 🧩 Cambios implementados (reciente — ✔ hechos)
- [x] **Dependencias agregadas en `pubspec.yaml`**
  - `http: ^1.2.0`
  - `cached_network_image: ^3.3.1`
  - `flutter_spinkit: ^5.2.0`
- [x] **Assets**
  - Carpeta `assets/images/` creada en root y `donut.jpg` (placeholder) declarado en `pubspec.yaml`
- [x] **Widget `NetworkImageWithPlaceholder`**
  - `lib/widgets/network_image_with_placeholder.dart`
  - Usa `CachedNetworkImage` con `SpinKit` placeholder y `errorWidget` que muestra la rosquilla local
- [x] **Grid mejorado en `CharactersListScreen`**
  - Padding general más grande, mayor spacing entre cards
  - Cards con `borderRadius` y `clipBehavior` para evitar que la imagen sobresalga
  - Imagen uniforme usando `AspectRatio(aspectRatio: 1)` → todas las imágenes miden igual
  - Texto con `maxLines: 2` y `TextOverflow.ellipsis`
  - Texto centrado verticalmente en el espacio restante y ligeramente desplazado hacia arriba (`Alignment(0, -0.3)`)
  - Sombra sutil (`elevation: 4`) y efecto táctil (scale / feedback al presionar)
- [x] **Character model ajustado**
  - `image` construida desde `portrait_path` con la ruta correcta de la API (`.../api/character/...`) y `phrases` como `List<String>`
- [x] **Manejo defensivo del JSON**
  - Si la API devuelve formato distinto, `ApiService` puede detectar `List` vs `Map` (recomendado: robustificar)

---

## 🎨 Etapa 2: Estilo y diseño Simpsons
- [ ] Colores: Amarillo (#FFEB3B), Azul (#2196F3), Rojo (#F44336), Blanco
- [ ] Tipografía: “Simpsonfont” o fuente similar (buscar licencia/alternativas libres)
- [ ] Fondo con nubes o patrón de cielo tipo intro Simpsons
- [ ] AppBar con título amarillo y sombra azul
- [x] Card de personaje con borde redondeado, sombra y separación (hecho)

---

## 🧭 Etapa 3: Navegación y experiencia
- [ ] Navegación con transiciones suaves entre lista y detalle
- [ ] Hero animation al hacer tap en un personaje (pendiente; ideal para la imagen)
- [ ] Botón “Volver” personalizado con nube o donut 🍩
- [ ] Splash screen con logo “The Simpsons App”

---

## 🧠 Etapa 4: Features adicionales
- [ ] Búsqueda de personajes por nombre
- [ ] Filtros por género o especie
- [ ] Favoritos (localStorage / SharedPreferences)
- [ ] Detalle extendido con frases o episodios
- [ ] Modo oscuro (opcional)

---

## 🌍 Etapa 5: Multiplataforma y calidad
- [ ] Ajustes de diseño responsivo (Web, iPhone, Android)
- [ ] Revisión de layout para tablets
- [ ] Test de rendimiento y uso de `cached_network_image` para optimizar uso de red
- [ ] Build final para iOS, Android y Web

---

## ✅ Tareas prácticas recomendadas (prioridad)
- [ ] **Scroll infinito / paginación**: usar `next` de la respuesta y `ScrollController` para pedir `page+1` cuando el usuario llegue al final.
- [ ] **Detalle:** Llamar al endpoint de character detail (si existe) y parsearlo; mejorar la UI del `CharacterDetailScreen`.
- [ ] **Mejora del `ApiService`:** wrapper que soporte retry/backoff y errores de red claros para mostrar mensajes amigables.
- [ ] **Componentes reutilizables:** extraer Card/Avatar/Text styles a widgets y un tema global.
- [ ] **Clase global de estilo:** `AppTheme` con colores, tipografías y tamaños (usar `ThemeData` y `TextTheme`).
- [ ] **Agregar animaciones de entrada:** fade/slide cuando aparecen las cards (queda re lindo).
- [ ] **Tests:** unit tests para `ApiService` (mockear respuestas) y widget tests básicos para la grilla.

---

## 💡 Ideas futuras (extras)
- [ ] Animación inicial tipo “cloud intro” de Los Simpsons
- [ ] Modo trivia con preguntas sobre los personajes
- [ ] Easter eggs (frases ocultas, sonidos, donuts)
- [ ] Integrar otras APIs relacionadas (frases, episodios)
- [ ] Localización (i18n) si pensás expandir a otros idiomas

---

## 📎 Notas técnicas / recordatorios
- Asegurate de que `assets/images/donut.jpg` exista y la ruta esté bien indentada en `pubspec.yaml`.
- Después de editar `pubspec.yaml` correr: `flutter pub get`.
- Para probar paginación, usa `https://thesimpsonsapi.com/api/characters?page=2` y ver el `next` en la respuesta.
- Para evitar muchos `setState` en interacciones, considerar `Provider` / `Riverpod` / `Bloc` si el app crece.


