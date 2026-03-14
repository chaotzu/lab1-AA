/// Algoritmos de búsqueda binaria.
///
/// La búsqueda binaria divide el espacio de búsqueda a la mitad en cada
/// paso. **Requiere que la lista esté ordenada.**
///
/// Complejidad esperada:
///   - Tiempo:  O(log n)
///   - Espacio: O(1) iterativa / O(log n) recursiva
library;

/// Busca [target] en la lista **ordenada** [list] de forma iterativa.
///
/// Retorna el índice de [target], o -1 si no está en la lista.
/// La lista debe estar ordenada de menor a mayor.
///
/// Ejemplo:
/// ```dart
/// binarySearch([1, 3, 4, 5, 9], 4); // → 2
/// binarySearch([1, 3, 4, 5, 9], 7); // → -1
/// ```
int binarySearch(List<int> list, int target) {
  // TODO (1/4): Define los punteros low = 0 y high = list.length - 1
  // TODO (2/4): Mientras low <= high, calcula mid = (low + high) ~/ 2
  // TODO (3/4): Si list[mid] == target → retorna mid
  //             Si list[mid] < target  → mueve low  a mid + 1
  //             Si list[mid] > target  → mueve high a mid - 1
  // TODO (4/4): Si sales del ciclo, retorna -1

  throw UnimplementedError('Implementa binarySearch');
}

/// Busca [target] en la lista **ordenada** [list] de forma recursiva.
///
/// Retorna el índice de [target], o -1 si no está en la lista.
///
/// Ejemplo:
/// ```dart
/// binarySearchRecursive([1, 3, 4, 5, 9], 4); // → 2
/// ```
int binarySearchRecursive(List<int> list, int target,
    [int? low, int? high]) {
  // TODO: Implementa la versión recursiva.
  // Pista: los parámetros opcionales low y high delimitan la búsqueda actual.
  //        En la primera llamada se usan 0 y list.length - 1.

  throw UnimplementedError('Implementa binarySearchRecursive');
}

/// Retorna el índice de la **primera** ocurrencia de [target]
/// en la lista ordenada [list] (que puede tener duplicados).
///
/// Retorna -1 si no se encuentra.
///
/// Ejemplo:
/// ```dart
/// binarySearchFirst([1, 2, 2, 2, 3], 2); // → 1  (no 2 ni 3)
/// ```
int binarySearchFirst(List<int> list, int target) {
  // TODO: Adapta binarySearch para que, al encontrar target,
  //       siga buscando hacia la izquierda en lugar de retornar de inmediato.

  throw UnimplementedError('Implementa binarySearchFirst');
}
