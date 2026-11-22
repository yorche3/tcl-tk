# Data Structures Advanced — Tcl/Tk

Implementación de la especificación [07_Data_Structures_Advanced](https://yorche3.github.io/programming_languages/core/algorithms/07_Data_Structures_Advanced/) en **Tcl/Tk**, usando una estructura modular tipo librería con `src/` y `test/`, y **Tcltest** como framework de pruebas unitarias.

**ES:** Cinco clases de TclOO bajo el namespace `DataStructuresAdvanced`: `Node` (base portadora del valor sin enlaces ni validaciones), `TreeNode` (nodo de ABB que hereda de `Node` y añade enlaces izquierdo/derecho), `BinaryTree` (árbol binario de búsqueda sin capacidad prefijada), `GraphNode` (vértice interno que hereda de `Node` con lista de adyacencia ordenada e inserción manual) y `Graph` (grafo dirigido con registro canónico de vértices implementado manualmente como lista enlazada).

**EN:** Five TclOO classes under the `DataStructuresAdvanced` namespace: `Node` (value-bearing base without links or validations), `TreeNode` (BST node inheriting from `Node` and adding left/right links), `BinaryTree` (binary search tree without preallocated capacity), `GraphNode` (internal vertex inheriting from `Node` with manually managed ascending adjacency), and `Graph` (directed graph with a manually implemented linked list vertex registry).

---

## 📂 Archivos y estructura / Files & Structure

| Archivo / Directory | Propósito / Purpose |
|---|---|
| [`src/data_structures_advanced.tcl`](src/data_structures_advanced.tcl) | Implementación de las clases TclOO `Node`, `TreeNode`, `BinaryTree`, `GraphNode` y `Graph`. / Implementation of TclOO classes `Node`, `TreeNode`, `BinaryTree`, `GraphNode`, and `Graph`. |
| [`src/pkgIndex.tcl`](src/pkgIndex.tcl) | Registro del paquete `data_structures_advanced 1.0`. / Package index registration for `data_structures_advanced 1.0`. |
| [`test/data_structures_advanced.test`](test/data_structures_advanced.test) | Suite de pruebas unitarias con Tcltest cubriendo todos los casos de la especificación. / Unit test suite using Tcltest covering all specification test cases. |
| [`.gitignore`](.gitignore) | Exclusiones locales de Git (archivos temporales y de registro). / Local Git exclusions (temporary and log files). |
| [`README.md`](README.md) | Documentación del módulo de Nivel 3. / Level 3 module documentation. |

**Estructura de directorios / Directory structure:**

```text
data_structures_advanced/
├── src/
│   ├── data_structures_advanced.tcl
│   └── pkgIndex.tcl
├── test/
│   └── data_structures_advanced.test
├── .gitignore
└── README.md
```

**ES:** **Desviación respecto a la ubicación esperada:** se emplea `test/data_structures_advanced.test` en lugar de `test/data_structures_advanced_test.ext` y `run_tests.ext`, siguiendo la convención idiomática de Tcltest donde el archivo `.test` es autoejecutable directamente con `tclsh` y reporta el resumen final mediante `cleanupTests`.

**EN:** **Deviation from expected location:** `test/data_structures_advanced.test` is used instead of `test/data_structures_advanced_test.ext` and `run_tests.ext`, following the idiomatic Tcltest convention where the `.test` file is self-executable via `tclsh` and prints the final summary through `cleanupTests`.

---

## 🛠️ Enfoque y construcción / Approach & Build

**ES:** El proyecto se construyó manualmente como un paquete de Tcl siguiendo el patrón modular `src/` y `test/`:
1. `src/data_structures_advanced.tcl` declara los requisitos mínimos (`package require Tcl 8.6-` y `package require TclOO`), define el namespace `DataStructuresAdvanced` exportando `Node`, `TreeNode`, `BinaryTree` y `Graph` (`GraphNode` es de uso interno a `Graph`), y provee el paquete `data_structures_advanced 1.0`.
2. `src/pkgIndex.tcl` asocia la provisión del paquete `data_structures_advanced 1.0` con la carga diferida de `data_structures_advanced.tcl`.
3. `test/data_structures_advanced.test` utiliza el framework nativo **Tcltest** para verificar el comportamiento de cada estructura de forma aislada, limpiando las instancias creadas tras cada prueba.

**EN:** The project was built manually as a Tcl package following the modular `src/` and `test/` pattern:
1. `src/data_structures_advanced.tcl` declares requirements (`package require Tcl 8.6-` and `package require TclOO`), defines namespace `DataStructuresAdvanced` exporting `Node`, `TreeNode`, `BinaryTree`, and `Graph` (`GraphNode` is internal to `Graph`), and provides package `data_structures_advanced 1.0`.
2. `src/pkgIndex.tcl` registers providing package `data_structures_advanced 1.0` by sourcing `data_structures_advanced.tcl`.
3. `test/data_structures_advanced.test` uses the native **Tcltest** framework to verify the behavior of each structure in isolation, destroying created instances after each test.

---

## 📄 Configuración clave / Key Configuration

### `src/pkgIndex.tcl`

```tcl
package ifneeded data_structures_advanced 1.0 [list source [file join $dir data_structures_advanced.tcl]]
```

Permite cargar el paquete mediante `package require data_structures_advanced 1.0` configurando la variable de entorno `TCLLIBPATH` para incluir el directorio `src/`.

---

## 🚀 Compilación y ejecución / Build & Run

### Requisitos / Requirements

- **Tcl 8.6+** o **Tcl 9.0.4** (`tclsh` / `tclsh9.0`).
- **TclOO** (integrado en el núcleo de Tcl desde 8.6).
- **Tcltest 2.5+** (incluido en la distribución estándar de Tcl).

```bash
# Verificación de entorno / Environment check
tclsh9.0 <<< 'puts [info patchlevel]'
tclsh9.0 <<< 'puts [package require tcltest]'
```

### Cargar el paquete y ejecutar las pruebas / Load package & run tests

```bash
cd test

# Verificación de carga y exportación / Verification of package loading and exports
TCLLIBPATH="$(cd ../src && pwd)" tclsh9.0 <<< 'package require data_structures_advanced 1.0; puts [info commands ::DataStructuresAdvanced::*]'

# Ejecución de la suite Tcltest / Run Tcltest suite
TCLLIBPATH="$(cd ../src && pwd)" tclsh9.0 data_structures_advanced.test
```

**Salida real / Actual output:**

```text
$ TCLLIBPATH="$(cd ../src && pwd)" tclsh9.0 <<< 'package require data_structures_advanced 1.0; puts [info commands ::DataStructuresAdvanced::*]'
::DataStructuresAdvanced::GraphNode ::DataStructuresAdvanced::BinaryTree ::DataStructuresAdvanced::Graph ::DataStructuresAdvanced::TreeNode ::DataStructuresAdvanced::Node
```

```text
$ TCLLIBPATH="$(cd ../src && pwd)" tclsh9.0 data_structures_advanced.test
data_structures_advanced.test:	Total	23	Passed	23	Skipped	0	Failed	0
```

---

## 🧠 Algoritmos y operaciones / Algorithms & Operations

### `Node`

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `[Node new $value]` | `value → Node` | $O(1)$ | Constructor (`init`); almacena el valor en la variable de instancia. / Constructor (`init`); stores value in instance variable. |
| `$node get_value` | `void → value` | $O(1)$ | Retorna el valor contenido en la celda. / Returns the value contained in the cell. |

### `TreeNode`

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `[TreeNode new $value]` | `value → TreeNode` | $O(1)$ | Constructor (`init`); invoca `next $value`, inicializa `left` y `right` ausentes (`{}`). / Constructor (`init`); calls `next $value`, initializes absent `left` and `right` (`{}`). |
| `$node get_value` | `void → value` | $O(1)$ | Heredado de `Node`; retorna el valor de la celda. / Inherited from `Node`; returns cell value. |
| `$node get_left` | `void → TreeNode \| {}` | $O(1)$ | Retorna el enlace izquierdo o `{}` si está ausente. / Returns left link or `{}` if absent. |
| `$node get_right` | `void → TreeNode \| {}` | $O(1)$ | Retorna el enlace derecho o `{}` si está ausente. / Returns right link or `{}` if absent. |
| `$node set_left $n` | `TreeNode \| {} → TreeNode` | $O(1)$ | Actualiza el enlace izquierdo y retorna `[self]`. / Updates left link and returns `[self]`. |
| `$node set_right $n` | `TreeNode \| {} → TreeNode` | $O(1)$ | Actualiza el enlace derecho y retorna `[self]`. / Updates right link and returns `[self]`. |

### `BinaryTree`

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `[BinaryTree new]` | `void → BinaryTree` | $O(1)$ | Constructor (`init`); raíz ausente (`{}`) y contador en `0`. / Constructor (`init`); root absent (`{}`) and count `0`. |
| `$tree is_empty` | `void → 0 \| 1` | $O(1)$ | Retorna `1` si el árbol no tiene nodos (`count == 0`), `0` si contiene elementos. / Returns `1` if tree has no nodes (`count == 0`), `0` if not empty. |
| `$tree size` | `void → int` | $O(1)$ | Retorna el número de elementos únicos almacenados. / Returns number of unique elements stored. |
| `$tree insert $value` | `value → 1` | $O(h)$ | Inserta `value` preservando la invariante del ABB; duplicados retornan éxito (`1`) sin alterar tamaño. / Inserts `value` preserving BST invariant; duplicates return success (`1`) without changing size. |
| `$tree contains $value` | `value → 0 \| 1` | $O(h)$ | Búsqueda siguiendo la invariante del ABB; retorna `1` si existe, `0` si está ausente. / Search following BST invariant; returns `1` if present, `0` if absent. |

### `Graph`

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `[Graph new]` | `void → Graph` | $O(1)$ | Constructor (`init`); registro `vertices` ausente (`{}`), `vertex_count` `0` y `edge_count` `0`. / Constructor (`init`); linked registry `vertices` absent (`{}`), `vertex_count` `0`, `edge_count` `0`. |
| `$graph is_empty` | `void → 0 \| 1` | $O(1)$ | Retorna `1` si no hay vértices (`vertex_count == 0`), `0` en caso contrario. / Returns `1` if no vertices (`vertex_count == 0`), `0` otherwise. |
| `$graph vertex_count` | `void → int` | $O(1)$ | Retorna el número total de vértices registrados. / Returns total number of registered vertices. |
| `$graph edge_count` | `void → int` | $O(1)$ | Retorna el número total de aristas dirigidas registradas. / Returns total number of registered directed edges. |
| `$graph add_vertex $label` | `label → 1` | $O(V)$ | Registra el vértice; duplicados retornan `1` conservando adyacencias y contadores. / Registers vertex; duplicates return `1` preserving adjacencies and counts. |
| `$graph add_edge $u $v` | `label, label → 0 \| 1` | $O(V + d(u))$ | Añade la arista dirigida `u → v`; retorna `0` si falta `u` o `v` sin mutar; duplicados retornan `1` sin sumar aristas. / Adds directed edge `u → v`; returns `0` without mutating if `u` or `v` is missing; duplicate edges return `1` without incrementing count. |
| `$graph has_edge $u $v` | `label, label → 0 \| 1` | $O(V + d(u))$ | Retorna `1` si existe la arista `u → v`; `0` si no existe o falta algún extremo. / Returns `1` if edge `u → v` exists; `0` if absent or either endpoint missing. |
| `$graph get_neighbors $u` | `label → list \| -1` | $O(V + d(u))$ | Retorna la lista de vecinos de `u` en orden ascendente (vacía `{}` para vértice aislado); retorna `-1` si `u` no existe. / Returns list of neighbours of `u` in ascending order (empty `{}` for isolated vertex); returns `-1` if `u` does not exist. |

---

## 🧩 Decisiones de diseño / Design decisions

| Decisión / Decision | Alternativa considerada / Alternative | Razón / Reason |
|---|---|---|
| Reutilización de `Node` por herencia en TclOO (`superclass Node`) | Composición por valor embebido | TclOO soporta herencia directa de forma nativa. `Node` encapsula exclusivamente `value`, y las subclases `TreeNode` y `GraphNode` llaman a `next $v` para inicializar el valor base delegando la gestión de enlaces y adyacencias en cada subclase, conforme al contrato. / TclOO natively supports class inheritance. `Node` encapsulates only `value`, and subclasses `TreeNode` and `GraphNode` invoke `next $v` to initialize the base value, delegating link and adjacency handling to each subclass according to the contract. |
| Registro canónico de vértices en `Graph` como lista enlazada manual (`next_vertex`) | Diccionarios nativos de Tcl (`dict`) o arrays asociativos | Cumple estrictamente el requisito de implementación manual obligatoria del contrato: el registro de vértices y la búsqueda por etiqueta se ejecutan en $O(V)$ mediante punteros enlazados entre objetos `GraphNode`, sin delegar en tablas hash ni índices. / Strictly fulfills the mandatory manual implementation requirement: the vertex registry and label search execute in $O(V)$ via linked pointers between `GraphNode` objects, without delegating to hash tables or indexes. |
| Inserción ordenada manual en la adyacencia de `GraphNode` | Delegar en `lsort` o `lsearch` de la biblioteca estándar | Garantiza la invariante de orden creciente y detección de duplicados en $O(d(u))$ recorriendo manualmente la lista de vecinos e insertando con `linsert` en la posición calculada, sin ordenar a posteriori. / Guarantees ascending order and duplicate detection in $O(d(u))$ by manually traversing the neighbour list and inserting via `linsert` at the calculated position, avoiding post-sort operations. |
| Centinela entero `-1` para vértice inexistente en `get_neighbors` | Retornar lista vacía `{}` o lanzar error con `error` | Tcl carece de `null`/`nil`. Dado que un vértice aislado existente devuelve legítimamente una lista vacía `{}`, el indicador `-1` permite distinguir de forma no ambigua la ausencia del vértice en el dominio de pruebas de enteros positivos sin interrumpir el flujo con excepciones. / Tcl lacks `null`/`nil`. Because an existing isolated vertex legitimately returns an empty list `{}`, the `-1` indicator unambiguously distinguishes a missing vertex in the positive integer test domain without interrupting execution with exceptions. |

---

## 🔀 Adaptaciones idiomáticas / Idiomatic adaptations

| Especificación / Specification | Adaptación / Adaptation | Justificación / Justification |
|---|---|---|
| `init` de `Node`, `TreeNode`, `BinaryTree`, `GraphNode`, `Graph` | `constructor` de TclOO invocado con `[Class new ...]` | En TclOO la instanciación e inicialización se asocian directamente al constructor de la clase mediante `[Class new]`. / In TclOO instantiation and initialization are bound to the class constructor via `[Class new]`. |
| Ausencia de enlaces (`absent`) | Lista/cadena vacía nativa `{}` | Tcl no dispone de `null` ni `nil`; `{}` es la representación nativa de enlace o referencia ausente sin introducir tipos centinela artificiales. / Tcl does not have `null` or `nil`; `{}` is the native representation of absent link or reference without artificial sentinel types. |
| Indicadores booleanos `success` / `failure` | Enteros `1` / `0` | En Tcl las expresiones lógicas y de control de flujo se representan y evalúan numéricamente como `1` y `0`. / In Tcl logical and control expressions evaluate numerically as `1` and `0`. |
| Indicador de fallo al consultar vecinos de vértice inexistente | Entero centinela `-1` | Permite distinguir inequívocamente la ausencia del vértice frente a la lista vacía `{}` de un vértice aislado existente. / Allows unambiguous distinction between missing vertex failure and the empty list `{}` of an existing isolated vertex. |
| Ubicación esperada: `test/data_structures_advanced_test.ext` y `run_tests.ext` | `test/data_structures_advanced.test` | Extensión estándar `.test` de Tcltest, que funge como suite y ejecutable reportando el estado final con `cleanupTests`. / Standard `.test` extension for Tcltest, serving as both test suite and executable reporting final status with `cleanupTests`. |
| Adaptación inmutable de `TreeNode` (`set_left` inmutable) | Omitido / Omitted | TclOO utiliza un modelo orientado a objetos mutable con actualización de referencias en sitio; el caso inmutable no aplica al modelo del lenguaje. / TclOO uses a mutable object model with in-place reference updates; the immutable case does not apply to the language's model. |

---

## 🚨 Indicadores de fallo / Failure indicators

| Operación / Operation | Situación de fallo / Failure situation | Indicador / Indicator | Ejemplo / Example |
|---|---|---|---|
| `TreeNode get_left` / `get_right` | Enlace ausente | `{}` | `[$node get_left]` → `{}` |
| `BinaryTree contains` | Valor ausente en el árbol | `0` | `[$tree contains 99]` → `0` |
| `Graph add_edge` | Extremo `u` o `v` inexistente | `0` | `[$graph add_edge 10 99]` → `0` |
| `Graph has_edge` | Extremo inexistente o arista ausente | `0` | `[$graph has_edge 10 99]` → `0` |
| `Graph get_neighbors` | Vértice `u` inexistente | `-1` | `[$graph get_neighbors 99]` → `-1` |

---

## ✅ Cobertura de pruebas / Test coverage

### `TreeNode`

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Crear un nodo de árbol<br>Create a tree node | Sí | `test/data_structures_advanced.test:83-89` (`data-structures-advanced-tree-node-create-1`) | Comprueba creación y `get_value == 10`. / Verifies creation and `get_value == 10`. |
| Enlaces iniciales ausentes<br>Absent initial links | Sí | `test/data_structures_advanced.test:91-98` (`data-structures-advanced-tree-node-initial-links-1`) | Comprueba `get_left == {}` y `get_right == {}`. / Verifies `get_left == {}` and `get_right == {}`. |
| Enlazar dos hijos<br>Link two children | Sí | `test/data_structures_advanced.test:100-113` (`data-structures-advanced-tree-node-link-children-1`) | Enlaza hijos 20 y 30; verifica `get_value` en cada hijo. / Links children 20 and 30; checks `get_value` on each. |
| Recorrer cada enlace<br>Traverse each link | Sí | `test/data_structures_advanced.test:115-135` (`data-structures-advanced-tree-node-traverse-links-1`) | Sigue enlaces a hijos y verifica que sus enlaces son ausentes (`{}`). / Follows links to children and checks their links are absent (`{}`). |
| Desenlazar hijos<br>Unlink children | Sí | `test/data_structures_advanced.test:137-160` (`data-structures-advanced-tree-node-unlink-children-1`) | Desenlaza izquierdo y derecho independientemente verificando conservación de valores. / Clears left and right independently checking value preservation. |
| Adaptación inmutable (si aplica)<br>Immutable adaptation (if applicable) | Omitido | `N/A` | TclOO implementa un modelo mutable con actualización en sitio; la variante inmutable no aplica. / TclOO uses a mutable in-place update model; immutable variant does not apply. |

### `BinaryTree`

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Crear vacío<br>Create empty | Sí | `test/data_structures_advanced.test:164-172` (`data-structures-advanced-binary-tree-create-empty-1`) | Comprueba `is_empty == 1`, `size == 0`, `contains(50) == 0`. / Checks `is_empty == 1`, `size == 0`, `contains(50) == 0`. |
| Insertar la raíz<br>Insert the root | Sí | `test/data_structures_advanced.test:174-183` (`data-structures-advanced-binary-tree-insert-root-1`) | `insert(50)` retorna 1; `size == 1`, `is_empty == 0`, `contains(50) == 1`. / `insert(50)` returns 1; `size == 1`, `is_empty == 0`, `contains(50) == 1`. |
| Insertar menor y mayor<br>Insert lower and higher | Sí | `test/data_structures_advanced.test:185-194` (`data-structures-advanced-binary-tree-insert-lower-higher-1`) | Inserta 50, 30, 70; verifica `size == 3` y pertenencia de los tres valores. / Inserts 50, 30, 70; checks `size == 3` and presence of all three values. |
| Ramas de varios niveles<br>Multilevel branches | Sí | `test/data_structures_advanced.test:196-206` (`data-structures-advanced-binary-tree-multilevel-branches-1`) | Inserta 50, 30, 70, 20, 40; verifica `size == 5` y pertenencia de todos los valores. / Inserts 50, 30, 70, 20, 40; checks `size == 5` and presence of all values. |
| Valor ausente en árbol no vacío<br>Missing value in nonempty tree | Sí | `test/data_structures_advanced.test:208-218` (`data-structures-advanced-binary-tree-missing-value-1`) | `contains(99)` retorna 0; `size == 1`, `contains(50) == 1`. / `contains(99)` returns 0; `size == 1`, `contains(50) == 1`. |
| Duplicado idempotente<br>Idempotent duplicate | Sí | `test/data_structures_advanced.test:220-228` (`data-structures-advanced-binary-tree-idempotent-duplicate-1`) | Inserta duplicado 30; verifica `size == 3` y presencia inalterada. / Inserts duplicate 30; checks `size == 3` and unchanged values. |
| Inserciones ordenadas<br>Ordered insertions | Sí | `test/data_structures_advanced.test:230-239` (`data-structures-advanced-binary-tree-ordered-insertions-1`) | Inserta 20, 30, 40, 50, 70; verifica `size == 5`, pertenencia y `contains(99) == 0`. / Inserts 20, 30, 40, 50, 70; checks `size == 5`, presence, and `contains(99) == 0`. |

### `Graph`

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Crear vacío<br>Create empty | Sí | `test/data_structures_advanced.test:243-253` (`data-structures-advanced-graph-create-empty-1`) | Comprueba `is_empty == 1`, `vertex_count == 0`, `edge_count == 0`, `has_edge == 0`, `get_neighbors == -1`. / Checks `is_empty == 1`, counts 0, `has_edge == 0`, `get_neighbors == -1`. |
| Vértice aislado<br>Isolated vertex | Sí | `test/data_structures_advanced.test:255-264` (`data-structures-advanced-graph-isolated-vertex-1`) | `add_vertex(10)`; `is_empty == 0`, 1 vértice, 0 aristas, vecinos `{}`. / `add_vertex(10)`; `is_empty == 0`, 1 vertex, 0 edges, neighbours `{}`. |
| Etiquetas no consecutivas y arista dirigida<br>Nonconsecutive labels and directed edge | Sí | `test/data_structures_advanced.test:266-276` (`data-structures-advanced-graph-directed-edge-1`) | Vértices 10, 70; `add_edge(10,70)`; `has_edge(10,70) == 1`, `has_edge(70,10) == 0`. / Vertices 10, 70; `add_edge(10,70)`; forward 1, reverse 0. |
| Vértice duplicado conserva adyacencia<br>Duplicate vertex preserves adjacency | Sí | `test/data_structures_advanced.test:278-287` (`data-structures-advanced-graph-duplicate-vertex-1`) | Re-inserta vértice 10 tras arista; conserva 2 vértices, 1 arista y vecinos `[30]`. / Re-registers vertex 10 after edge; preserves 2 vertices, 1 edge, neighbours `[30]`. |
| Arista duplicada<br>Duplicate edge | Sí | `test/data_structures_advanced.test:289-298` (`data-structures-advanced-graph-duplicate-edge-1`) | Inserta `(10,30)` dos veces; ambas retornan 1; `edge_count == 1`, vecinos `[30]`. / Adds `(10,30)` twice; both return 1; `edge_count == 1`, neighbours `[30]`. |
| Extremo inexistente sin mutación<br>Missing endpoint without mutation | Sí | `test/data_structures_advanced.test:300-325` (`data-structures-advanced-graph-missing-endpoint-1`) | Aristas con 98 y 99 fallan (`0`); contadores y adyacencias permanecen inmutados. / Edges with 98 and 99 fail (`0`); counts and adjacencies unchanged. |
| Vecinos ordenados y contadores<br>Sorted neighbours and counts | Sí | `test/data_structures_advanced.test:327-343` (`data-structures-advanced-graph-sorted-neighbors-1`) | Inserta aristas desordenadas en 10; verifica vecinos ordenados `[30, 50, 70]`. / Inserts unsorted edges on 10; verifies sorted neighbours `[30, 50, 70]`. |
| Consulta de arista ausente<br>Missing-edge query | Sí | `test/data_structures_advanced.test:345-353` (`data-structures-advanced-graph-missing-edge-query-1`) | `has_edge(10,30)` en grafo sin aristas retorna `0`; `edge_count == 0`. / `has_edge(10,30)` on edgeless graph returns `0`; `edge_count == 0`. |
| Vecinos de vértice inexistente<br>Neighbours of missing vertex | Sí | `test/data_structures_advanced.test:355-368` (`data-structures-advanced-graph-missing-vertex-neighbors-1`) | `get_neighbors(99)` retorna `-1`, distinto de los vecinos vacíos `{}` de 10. / `get_neighbors(99)` returns `-1`, distinct from empty neighbours `{}` of 10. |
| Bucle y duplicado<br>Self-loop and duplicate | Sí | `test/data_structures_advanced.test:370-380` (`data-structures-advanced-graph-self-loop-duplicate-1`) | `add_edge(10,10)` dos veces; `has_edge == 1`, vecinos `[10]`, 1 vértice, 1 arista. / `add_edge(10,10)` twice; `has_edge == 1`, neighbours `[10]`, 1 vertex, 1 edge. |
| Aislamiento del resultado de vecinos<br>Neighbour-result isolation | Sí | `test/data_structures_advanced.test:382-401` (`data-structures-advanced-graph-neighbour-isolation-1`) | Mutar copia local devuelta no altera el grafo; adyacencias previas inalteradas por altas. / Mutating returned copy does not affect graph; previous queries unaltered by new insertions. |

---

## ⚠️ Limitaciones conocidas / Known limitations

Ninguna / None

**ES:** Las estructuras no imponen límites artificiales de capacidad ni restricciones preasignadas, operando dentro de los límites de memoria del proceso de Tcl y cumpliendo las cotas de complejidad temporal exigidas ($O(h)$ para el ABB, $O(V)$ para vértices y $O(V + d(u))$ para aristas).

**EN:** The structures impose no artificial capacity limits or preallocated restrictions, operating within the Tcl process memory limits and fulfilling all required time complexity bounds ($O(h)$ for BST, $O(V)$ for vertices, and $O(V + d(u))$ for edges).

---

## 📝 Notas de implementación / Implementation Notes

- **ES:** `Node` es la base local portadora de `value` y carece de enlaces o validaciones; `TreeNode` y `GraphNode` heredan de ella mediante `superclass Node` e inicializan la base con `next $value`, validando cada subclase sus propios enlaces (`left`/`right` y lista de adyacencia `neighbors` respectivamente).
- **EN:** `Node` is the local base carrying `value` without links or validations; `TreeNode` and `GraphNode` inherit from it via `superclass Node` and initialize the base with `next $value`, each subclass validating its own links (`left`/`right` and adjacency list `neighbors` respectively).
- **ES:** En TclOO, las llamadas a métodos ejecutan dentro del namespace de cada objeto (`::oo::ObjNN`), por lo que la instanciación interna de nodos utiliza rutas cualificadas como `::DataStructuresAdvanced::TreeNode new $v` para garantizar la resolución de comandos sin ambigüedad.
- **EN:** In TclOO, method calls execute inside the object's own namespace (`::oo::ObjNN`), so internal node instantiation uses fully qualified paths such as `::DataStructuresAdvanced::TreeNode new $v` to ensure unambiguous command resolution.
- **ES:** El grafo implementa manualmente tanto el registro canónico de vértices (`next_vertex` enlazado en `GraphNode` con recorrido $O(V)$ en `find_vertex`) como la adyacencia ordenada (inserción en $O(d(u))$ sin invocar `lsort` ni `lsearch`).
- **EN:** The graph manually implements both the canonical vertex registry (`next_vertex` linked in `GraphNode` with $O(V)$ traversal in `find_vertex`) and sorted adjacency ($O(d(u))$ insertion without invoking `lsort` or `lsearch`).
- **ES:** Los casos nulos o ausentes se representan con la lista/cadena vacía nativa `{}`; la consulta de vecinos sobre un vértice inexistente retorna `-1` para diferenciarlo con certeza de un vértice aislado.
- **EN:** Null or absent cases are represented with Tcl's native empty string/list `{}`; querying neighbours of a missing vertex returns `-1` to reliably distinguish it from an existing isolated vertex.

**ES:** Este proyecto también está implementado en otros lenguajes. Explora el repositorio principal para consultar las demás versiones.

**EN:** This project is also implemented in other languages. Explore the main repository to see the other versions.

---

## 🔍 Checklist de validación / Validation checklist

- [x] La suite nativa se ejecutó y su salida real está copiada en este README.
- [x] Cada caso de la especificación tiene su fila en _Cobertura de pruebas_ (o `Omitido` con razón).
- [x] Cada desviación del pseudocódigo o de la ubicación esperada está en _Adaptaciones idiomáticas_.
- [x] Cada operación con fallo posible está en _Indicadores de fallo_.
- [x] No hay rutas absolutas del autor, credenciales ni salidas inventadas.
- [x] Los enlaces relativos resuelven dentro del repositorio y el documento es bilingüe.
- [x] Ninguna sección repite lo que ya dice la especificación.

---

## 📚 Referencias / References

| Tipo / Kind | Referencia / Reference |
|---|---|
| Especificación / Specification | [`07_Data_Structures_Advanced.md`](https://yorche3.github.io/programming_languages/core/algorithms/07_Data_Structures_Advanced/) |
| Primera base del lenguaje / First language reference | `data_structures_basics` — [`../data_structures_basics/`](../data_structures_basics/) |
| Segunda base del lenguaje / Second language reference | `numbers` — [`../../foundations/numbers/`](../../foundations/numbers/) |
| Guía de inicialización / Initialisation guide | [`core/00_Project_Initialization_Guide.md`](https://yorche3.github.io/programming_languages/core/00_Project_Initialization_Guide/) |
| Adaptaciones idiomáticas / Idiomatic adaptations | [`AGENT_Template.md`](https://yorche3.github.io/programming_languages/docs/AGENT_Template/) |
| Validación de la documentación / Documentation validation | [`WORKFLOW.md`](https://yorche3.github.io/programming_languages/docs/WORKFLOW/) |
| Documentación oficial del lenguaje / Language official docs | [TclOO Package Documentation](https://www.tcl-lang.org/man/tcl/TclCmd/class.htm) · [Tcltest Package Documentation](https://www.tcl-lang.org/man/tcl/TclCmd/tcltest.htm) |

---

*[← Volver a 06_Data_Structures_Basics](../data_structures_basics/) | [↑ Volver a inicio / Back to home](https://yorche3.github.io/programming_languages/)*
