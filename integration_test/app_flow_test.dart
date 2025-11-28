import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart' hide find;
import 'package:patrol/patrol.dart';
import 'package:pinapp_challenge/main.dart' as app;
import 'package:pinapp_challenge/presentation/widgets/post_list_item.dart';

void main() {
  patrolTest('Flow principal: listado -> búsqueda -> detalle -> like sincronizado', ($) async {
    // 1) Lanzar app
    app.main();
    await $.pumpAndSettle();

    // 2) Esperar a que cargue el listado de posts
    await $(const Key("postsListView")).waitUntilVisible(timeout: const Duration(seconds: 15));

    // 3) Usar el buscador para filtrar resultados
    await $(const Key("searchTextField")).tap();
    await $(const Key("searchTextField")).enterText('qui');
    await $.pumpAndSettle(duration: const Duration(seconds: 1));

    // 4) Cerrar teclado nativo si está abierto
    await $.native.pressBack();

    // 5) Verificamos que haya al menos algún ítem filtrado
    expect($(PostListItem).exists, true);

    // 6) Navegar al detalle tocando el primer item filtrado
    await $(PostListItem).first.tap();
    await $.pumpAndSettle(duration: const Duration(seconds: 3));

    // 7) Esperar a que carguen los comentarios desde nativo
    await $(const Key("commentsListView")).waitUntilVisible(timeout: const Duration(seconds: 15));

    // 8) Dar like en detalle
    await $(const Key("detailLikeButton")).tap();
    await $.pumpAndSettle(duration: const Duration(seconds: 1));

    // 9) Volver al listado
    await $.tester.pageBack(); // usamos el WidgetTester que envuelve Patrol
    await $.pumpAndSettle();

    // 10) Verificar que haya al menos un corazón lleno en el listado
    // (puede ser cualquier post, no asumimos que al inicio no había likes)
    await $(Icon)
        .which<Icon>((icon) => icon.icon == Icons.favorite)
        .waitUntilVisible(timeout: const Duration(seconds: 5));
  });
}
