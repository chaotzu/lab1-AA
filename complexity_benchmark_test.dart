/// Benchmark de complejidad empírica.
///
/// Este test verifica que el tiempo de ejecución crece acorde a la
/// complejidad teórica de cada algoritmo:
///   - linearSearch   → O(n):     duplicar n ≈ 2× el tiempo
///   - binarySearch   → O(log n): duplicar n ≈ 1 paso extra (crece muy poco)
import 'dart:math';
import 'package:test/test.dart';
import 'package:lab_busqueda/lab_busqueda.dart';

// Mide el tiempo (µs) de un algoritmo de búsqueda en peor caso para tamaño n.
double _measure(int n, int Function(List<int>, int) fn, {int runs = 80}) {
  final rng = Random(42);
  var total = 0;
  for (var i = 0; i < runs; i++) {
    final data = List.generate(n, (i) => i * 2); // lista ordenada de pares
    final target = n * 2 + 1; // peor caso: target no existe
    final sw = Stopwatch()..start();
    fn(data, target);
    sw.stop();
    total += sw.elapsedMicroseconds;
  }
  return total / runs;
}

void main() {
  group('Complejidad empírica — linearSearch O(n)', () {
    test('el tiempo se duplica al duplicar n', () {
      final t1 = _measure(5000, linearSearch);
      final t2 = _measure(10000, linearSearch);
      final ratio = t2 / t1;

      // Para O(n), duplicar n debe aproximar un ratio de 2×.
      // Permitimos [1.4, 3.5] para absorber varianza del sistema.
      expect(ratio, greaterThan(1.4),
          reason:
              'linearSearch creció menos de lo esperado para O(n) (ratio=$ratio). '
              '¿Tu implementación hace menos comparaciones de las necesarias?');
      expect(ratio, lessThan(3.5),
          reason:
              'linearSearch creció más de lo esperado para O(n) (ratio=$ratio). '
              '¿Tu implementación tiene trabajo extra innecesario dentro del ciclo?');
    });
  });

  group('Complejidad empírica — binarySearch O(log n)', () {
    test('el tiempo crece muy poco al duplicar n', () {
      final t1 = _measure(50000, binarySearch);
      final t2 = _measure(100000, binarySearch);
      final ratio = t2 / t1;

      // Para O(log n), duplicar n solo agrega 1 paso → ratio muy cercano a 1.
      // Permitimos hasta 2.0 para absorber ruido del sistema.
      expect(ratio, lessThan(2.0),
          reason:
              'binarySearch creció demasiado al duplicar n (ratio=$ratio). '
              'Para O(log n) el ratio debe estar cerca de 1.0. '
              '¿Tu implementación tiene un ciclo extra o trabajo O(n)?');
    });

    test('binarySearch es significativamente más rápido que linearSearch en n grande', () {
      const n = 100000;
      final tLinear = _measure(n, linearSearch);
      final tBinary = _measure(n, binarySearch);

      expect(tBinary, lessThan(tLinear),
          reason:
              'binarySearch debería ser más rápido que linearSearch para n=$n. '
              'Verifica que ambas implementaciones sean correctas.');
    });
  });
}
