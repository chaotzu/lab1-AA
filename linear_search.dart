/// Algoritmos de búsqueda lineal.
///
/// La búsqueda lineal recorre la lista elemento por elemento hasta
/// encontrar el objetivo o agotar todos los elementos.
///
/// Complejidad esperada:
///   - Tiempo:  O(n) en el peor caso
///   - Espacio: O(1)
library;

/// Busca [target] en [list] y retorna su índice.
///
/// Retorna el índice de la primera ocurrencia de [target],
/// o -1 si no se encuentra.
///
/// Ejemplo:
/// ```dart
/// linearSearch([3, 1, 4, 1, 5], 4); // → 2
/// linearSearch([3, 1, 4, 1, 5], 9); // → -1
/// ```
int linearSearch(List<int> list, int target) {
  // TODO (1/3): Recorre la lista con un ciclo.
  // TODO (2/3): Compara cada elemento con target.
  // TODO (3/3): Retorna el índice si lo encuentras, -1 si terminas sin éxito.

  throw UnimplementedError('Implementa linearSearch');
}

/// Busca [target] en [list] y retorna TODOS los índices donde aparece.
///
/// Retorna una lista vacía si no se encuentra ninguna ocurrencia.
///
/// Ejemplo:
/// ```dart
/// linearSearchAll([3, 1, 4, 1, 5], 1); // → [1, 3]
/// linearSearchAll([3, 1, 4, 1, 5], 9); // → []
/// ```
List<int> linearSearchAll(List<int> list, int target) {
  // TODO: Extiende la búsqueda para recolectar TODOS los índices.

  throw UnimplementedError('Implementa linearSearchAll');
}

/// Busca [target] en [list] usando una condición arbitraria [predicate].
///
/// Retorna el primer elemento que satisface [predicate],
/// o null si ninguno lo satisface.
///
/// Ejemplo:
/// ```dart
/// linearSearchWhere([3, 1, 4, 1, 5], (x) => x > 3); // → 4
/// linearSearchWhere([1, 2, 3], (x) => x > 10);      // → null
/// ```
int? linearSearchWhere(List<int> list, bool Function(int) predicate) {
  // TODO: Aplica el predicate a cada elemento en lugar de comparar con ==

  throw UnimplementedError('Implementa linearSearchWhere');
}
