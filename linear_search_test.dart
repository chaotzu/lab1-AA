import 'package:test/test.dart';
import 'package:lab_busqueda/lab_busqueda.dart';

void main() {
  // ─── linearSearch ────────────────────────────────────────────────────────

  group('linearSearch', () {
    test('encuentra un elemento en el medio', () {
      expect(linearSearch([3, 1, 4, 1, 5], 4), equals(2));
    });

    test('encuentra el primer elemento', () {
      expect(linearSearch([7, 2, 9], 7), equals(0));
    });

    test('encuentra el último elemento', () {
      expect(linearSearch([7, 2, 9], 9), equals(2));
    });

    test('retorna -1 si el elemento no existe', () {
      expect(linearSearch([3, 1, 4, 1, 5], 99), equals(-1));
    });

    test('retorna -1 en lista vacía', () {
      expect(linearSearch([], 1), equals(-1));
    });

    test('retorna -1 en lista de un elemento distinto', () {
      expect(linearSearch([5], 3), equals(-1));
    });

    test('encuentra en lista de un elemento igual', () {
      expect(linearSearch([5], 5), equals(0));
    });

    test('retorna el PRIMER índice cuando hay duplicados', () {
      expect(linearSearch([1, 2, 1, 3], 1), equals(0));
    });

    test('funciona con números negativos', () {
      expect(linearSearch([-3, 0, -1, 5], -1), equals(2));
    });
  });

  // ─── linearSearchAll ─────────────────────────────────────────────────────

  group('linearSearchAll', () {
    test('retorna todos los índices de un elemento repetido', () {
      expect(linearSearchAll([3, 1, 4, 1, 5], 1), equals([1, 3]));
    });

    test('retorna lista vacía si el elemento no existe', () {
      expect(linearSearchAll([3, 1, 4], 9), equals([]));
    });

    test('retorna lista vacía para lista vacía', () {
      expect(linearSearchAll([], 1), equals([]));
    });

    test('encuentra todas las ocurrencias en una lista uniforme', () {
      expect(linearSearchAll([2, 2, 2], 2), equals([0, 1, 2]));
    });

    test('retorna índice único si el elemento aparece una sola vez', () {
      expect(linearSearchAll([1, 2, 3], 2), equals([1]));
    });
  });

  // ─── linearSearchWhere ───────────────────────────────────────────────────

  group('linearSearchWhere', () {
    test('retorna el primer elemento que cumple la condición', () {
      expect(
        linearSearchWhere([3, 1, 4, 1, 5], (x) => x > 3),
        equals(4),
      );
    });

    test('retorna null si ninguno cumple la condición', () {
      expect(
        linearSearchWhere([1, 2, 3], (x) => x > 10),
        isNull,
      );
    });

    test('retorna null en lista vacía', () {
      expect(
        linearSearchWhere([], (x) => x > 0),
        isNull,
      );
    });

    test('funciona con predicado de paridad', () {
      expect(
        linearSearchWhere([1, 3, 5, 4, 7], (x) => x.isEven),
        equals(4),
      );
    });

    test('retorna el primer elemento si todos cumplen', () {
      expect(
        linearSearchWhere([2, 4, 6], (x) => x.isEven),
        equals(2),
      );
    });
  });
}
