# Posts App – Flutter (Clean Architecture + MobX + MethodChannel)

Aplicación ejemplo desarrollada en Flutter 3.38.0, que muestra un listado de posts con búsqueda, paginado local, detalle con comentarios obtenidos nativamente y persistencia de likes.

## Funcionalidad
- Listado de posts desde `https://jsonplaceholder.typicode.com/posts`.
- Buscador que filtra por `title` y/o `body`.
- **Paginado local**:
  - Se descarga la lista completa una sola vez.
  - Se mantiene una lista completa en memoria.
  - Se filtra sobre la lista original según el texto de búsqueda.
  - Se pagina sobre la lista filtrada de a 10 ítems (`infinite scroll`).
- Pantalla de detalle:
  - Muestra título y cuerpo del post.
  - Muestra la lista de comentarios del post.
  - Permite dar / quitar like a ese post.
- Likes:
  - Se reflejan como corazón lleno/vacío tanto en el listado como en el detalle.
  - Se guardan localmente para persistir al reiniciar la app.


## Arquitectura
Se aplica **Clean Architecture** con 3 capas principales:

- `data/`
  - `datasources/`: remoto (Dio) y local (SharedPreferences).
  - `models/`: que extienden `entities`.
  - `repositories/`: implementación de los repositorios de dominio.
- `domain/`
  - `entities/`: modelos de negocio (`PostEntity`, `CommentEntity`).
  - `repositories/`: contratos de repositorios.
  - `usecases/`: casos de uso unitarios (`GetPostsUseCase`, etc).
- `presentation/`
  - `pages/`: pantallas de UI (lista y detalle).
  - `presenters/`: **MobX** stores (`PostListStore`, `PostDetailStore`).
  - `widgets/`: componentes reutilizables.


### Inyección de dependencias con `get_it`
Para evitar inicializar manualmente datasources, repositorios y casos de uso dentro de `main.dart`, la aplicación utiliza `get_it`.

Esto permite:
  - Centralización -> Todas las dependencias se registran una sola vez en `core/di/service_locator.dart`.
  - Escalabilidad -> Agregar nuevas capas (analytics, auth, cache, etc.) sin modificar el `main.dart`.
  - Testeabilidad -> Los stores siguen construyéndose con `sl()` en producción, pero en tests pueden ser instanciados con mocks sin tocar el locator.
  

### Navegación con `go_router`
La app utiliza [`go_router`](https://pub.dev/packages/go_router) como solución de navegación en lugar de usar directamente `Navigator`.


## Gestión de estado – MobX
Se utilizan stores separados por responsabilidad:

- `PostListStore`
  - Carga de posts.
  - Mantenimiento de `allPosts` (lista completa).
  - Búsqueda: `searchQuery` + `filteredPosts`.
  - Paginación local: `visiblePosts` en base a `filteredPosts` y `currentMaxItems`.
  - Sincronización de likes (`likedPostIds`).
- `PostDetailStore`
  - Carga de comentarios para un post específico.
  - Estado de like de ese post.
  - Manejo de errores y loading.

## Obtención de datos
### Posts (Flutter / Dart)
- Se usa `dio` inyectado vía `PostRemoteDataSourceImpl`.
- `PostRepositoryImpl` llama a la datasource y devuelve `List<PostEntity>`.
- `GetPostsUseCase` encapsula la operación para la capa de presentación.

### Comentarios (capa nativa + MethodChannel)
Se obtienen comentarios desde código nativo en cada plataforma y se exponen a Flutter con `MethodChannel`.
- Canal: `comments_channel`.
- Método: `getComments` con parámetro `postId`.


## Persistencia local de likes
Se utiliza `shared_preferences` a través de `LikedPostsLocalDataSourceImpl`:

- Los IDs de posts con like se guardan como lista de strings.
- Métodos:
  - `getLikedPostIds()`: devuelve `Set<int>`.
  - `saveLikedPostIds(Set<int>)`: persiste el set.
- `LikedPostsRepositoryImpl` expone:
  - `getLikedPostIds()`.
  - `likePost(int)` / `unlikePost(int)`.
  
  
## Tests de integración con Patrol
Para los tests de UI se utiliza Patrol, una librería que permite realizar pruebas end-to-end reales ejecutándose en un dispositivo/emulador.
El test se encuentra en:
  integration_test/
  └── like_sync_patrol_test.dart
  
Cómo ejecutar los tests de integración:
  - Instalar Patrol según lo indicado en https://patrol.leancode.pl/getting-started
  - Ejecutar mediante el comando `patrol test --t integration_test/app_flow_test.dart`



## Dependencias
### Paquetes de `pub.dev`

```yaml
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8 
  dio: ^5.9.0
  shared_preferences: ^2.5.3
  flutter_mobx: ^2.3.0
  mobx: ^2.5.0
  mobx_codegen: ^2.7.4
  mocktail: ^1.0.4
  get_it: ^9.1.1
  go_router: ^17.0.0
  patrol: ^3.15.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  mocktail: ^1.0.0
  build_runner: ^2.4.0
