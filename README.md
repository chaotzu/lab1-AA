# Lab 01 — Búsqueda Lineal y Binaria

![CI](https://github.com/<TU_ORG>/<TU_REPO>/actions/workflows/lab.yml/badge.svg)

> **Curso:** Análisis de Algoritmos  
> **Duración estimada:** 2 clases (≈ 4 horas)  
> **Lenguaje:** Dart 3.x

---

## Objetivo

Implementar y comparar los algoritmos de **búsqueda lineal** y **búsqueda binaria**, comprender su complejidad mediante la notación O(·) y observar empíricamente cómo el tiempo de ejecución crece con el tamaño de la entrada.

---

## Archivos que debes modificar

| Archivo | Qué implementar |
|---|---|
| `lib/src/linear_search.dart` | `linearSearch`, `linearSearchAll`, `linearSearchWhere` |
| `lib/src/binary_search.dart` | `binarySearch`, `binarySearchRecursive`, `binarySearchFirst` |

> ⚠️ **No modifiques** los archivos en `test/` ni en `.github/`. El autograder los usa tal cual.

---

## Cómo empezar

```bash
# 1. Clona tu repositorio (el link te lo da el profesor via GitHub Classroom)
git clone https://github.com/<TU_ORG>/lab01-busqueda-<TU_USUARIO>
cd lab01-busqueda-<TU_USUARIO>

# 2. Instala las dependencias
dart pub get

# 3. Corre los tests (deben fallar al inicio — eso es normal)
dart test

# 4. Implementa los algoritmos en lib/src/ hasta que los tests pasen

# 5. Visualiza las tablas de complejidad
dart run bin/main.dart
```

---

## Complejidades esperadas

| Función | Complejidad tiempo | Complejidad espacio | Requisito |
|---|---|---|---|
| `linearSearch` | O(n) | O(1) | Lista no ordenada |
| `linearSearchAll` | O(n) | O(k) | k = ocurrencias |
| `linearSearchWhere` | O(n) | O(1) | Lista no ordenada |
| `binarySearch` | O(log n) | O(1) | **Lista ordenada** |
| `binarySearchRecursive` | O(log n) | O(log n) | **Lista ordenada** |
| `binarySearchFirst` | O(log n) | O(1) | **Lista ordenada** |

---

## Evaluación automática

Cada `push` activa el pipeline de CI que ejecuta:

1. **`dart analyze`** — sin errores ni warnings de análisis estático.
2. **Tests de corrección** — todos los casos en `linear_search_test.dart` y `binary_search_test.dart` deben pasar.
3. **Benchmark de complejidad** — verifica empíricamente que el crecimiento del tiempo corresponde a O(n) y O(log n).

Puedes ver el resultado en la pestaña **Actions** de tu repositorio en GitHub.

---

## Preguntas de reflexión

Responde estas preguntas en un comentario de tu Pull Request:

1. ¿En qué situaciones preferirías búsqueda lineal sobre búsqueda binaria, a pesar de ser más lenta en promedio?
2. ¿Qué ratio observaste en la tabla de tiempos para `linearSearch` al duplicar `n`? ¿Coincide con la teoría?
3. ¿Por qué `binarySearchRecursive` usa O(log n) de espacio mientras que la versión iterativa usa O(1)?
4. ¿Qué estructura de datos necesitas para poder aplicar búsqueda binaria? ¿Qué costo tiene mantenerla?

---

## Entrega

1. Implementa todos los métodos marcados con `TODO`.
2. Asegúrate de que el badge de CI esté en verde ✅.
3. Abre un **Pull Request** en tu repositorio con el título `Lab 01 — <Tu Nombre>`.
4. Responde las preguntas de reflexión en la descripción del PR.
