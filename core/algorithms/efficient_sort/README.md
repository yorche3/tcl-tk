# Efficient Sort — Tcl/Tk

Implementación de la especificación [08_Efficient_Sort](../../../../docs/core/algorithms/08_Efficient_Sort.md) en **Tcl/Tk**, con un enfoque manual y minimalista: cuatro ordenamientos escritos a mano sobre listas de Tcl, con **Tcltest** como framework de pruebas y `pkgIndex.tcl` como registro de paquete.

**ES:** El paquete `efficient_sort` versión `1.0` implementa Quick Sort (Hoare, pivote central), Merge Sort (top-down, fusión estable), Heap Sort (max-heap plano con `sift_down` iterativo) y ordenamiento por árbol rojo-negro LLRB 2-3 con contador de duplicados. Ninguno delega el orden en el comando de biblioteca `lsort` ni el balance en bibliotecas: las comparaciones, las particiones, la fusión, el montículo, el nodo propio y las rotaciones son código del módulo.

**EN:** Package `efficient_sort 1.0` implements Quick Sort (Hoare, middle pivot), Merge Sort (top-down, stable merge), Heap Sort (flat max-heap with iterative `sift_down`), and sorting through a counted LLRB 2-3 red-black tree. No algorithm delegates sorting to `lsort` or balancing to a library: comparisons, partitions, merging, the heap, the module's own node, and the rotations are all module code.

---

## 📂 Archivos y estructura / Files & Structure

| Archivo / Directory | Propósito / Purpose |
|---|---|
| [`src/efficient_sort.tcl`](src/efficient_sort.tcl) | Namespace `EfficientSort` con las cuatro operaciones del contrato, los helpers internos del heap y del LLRB, y la clase TclOO `Node`. / `EfficientSort` namespace with the four contract operations, the internal heap and LLRB helpers, and the TclOO `Node` class. |
| [`src/pkgIndex.tcl`](src/pkgIndex.tcl) | Registro del paquete `efficient_sort 1.0` para `package require`. / Package index registration for `package require`. |
| [`test/efficient_sort.test`](test/efficient_sort.test) | Suite Tcltest con 74 pruebas: casos de ordenamiento, ausencia, invariantes del heap e invariantes del LLRB. / Tcltest suite with 74 tests: sorting cases, absence, heap invariants, and LLRB invariants. |
| [`.gitignore`](.gitignore) | Ignora los `.log` que genera Tcltest. / Ignores the `.log` files Tcltest produces. |

**Estructura de directorios / Directory structure:**

```text
efficient_sort/
├── src/
│   ├── efficient_sort.tcl
│   └── pkgIndex.tcl
├── test/
│   └── efficient_sort.test
├── .gitignore
└── README.md
```

**ES — Nota aclaratoria de ubicación / EN — Location clarifying note:** la especificación propone `test/efficient_sort_test.ext` más `test/run_tests.ext`. Este módulo usa `test/efficient_sort.test` y no tiene runner aparte, porque en Tcl la extensión estándar de una suite es `.test` y Tcltest es su propio runner: `cleanupTests` emite el resumen y el estado de la suite. La desviación está justificada en _Adaptaciones idiomáticas_.

**ES:** la especificación propone `test/efficient_sort_test.ext` más `test/run_tests.ext`.
**EN:** the specification proposes `test/efficient_sort_test.ext` plus `test/run_tests.ext`; the actual layout is `test/efficient_sort.test` with no separate runner.

---

## 🛠️ Enfoque y construcción / Approach & Build

**ES:** El módulo se escribió a mano, sin generadores ni andamiaje, como una librería Tcl con separación `src/` / `test/`:

1. `src/efficient_sort.tcl` declara la dependencia de Tcl 8.6 o superior y la de TclOO, define `namespace eval EfficientSort`, exporta exactamente las cuatro operaciones del contrato y publica el paquete `efficient_sort` versión `1.0`.
2. `src/pkgIndex.tcl` asocia el paquete con el `source` del archivo cuando `TCLLIBPATH` incluye `src/`.
3. `test/efficient_sort.test` requiere `tcltest` y el paquete `efficient_sort` 1.0, agrupa los casos en `namespace eval EfficientSortTests` y cierra con `cleanupTests`.

**EN:** The module was written by hand, with no generators or scaffolding, as a Tcl library split into `src/` and `test/`:

1. `src/efficient_sort.tcl` declares the Tcl 8.6-or-newer dependency and the TclOO one, defines `namespace eval EfficientSort`, exports exactly the four contract operations, and publishes package `efficient_sort` version `1.0`.
2. `src/pkgIndex.tcl` binds the package to sourcing the file whenever `TCLLIBPATH` includes `src/`.
3. `test/efficient_sort.test` requires `tcltest` and package `efficient_sort` 1.0, groups the cases inside `namespace eval EfficientSortTests`, and closes with `cleanupTests`.

**ES:** La convención de familias (F2, V1 dinámico) permite almacenamiento verificado sobre listas, siempre que la mutación compartida se compruebe. Aquí Quick y Heap reciben el **nombre** de la variable del llamador por `upvar 1`, mutan esa variable y devuelven la secuencia; Merge y rojo-negro reciben el valor y devuelven una secuencia nueva. No se usaron comandos de inicialización del lenguaje porque Tcl no genera proyectos: el árbol de archivos se creó a mano.

**EN:** The family convention (F2, V1 dynamic) allows verified storage over lists as long as shared mutation is proven. Here Quick and Heap take the **caller's variable name** through `upvar 1`, mutate that variable, and return the sequence; Merge and red-black take the value and return a new sequence. No language initialisation commands were used because Tcl does not scaffold projects: the file tree was created by hand.

---

## 📄 Configuración clave / Key Configuration

### `src/pkgIndex.tcl`

```tcl
package ifneeded efficient_sort 1.0 [list source [file join $dir efficient_sort.tcl]]
```

Carga el paquete con `package require efficient_sort 1.0` cuando `TCLLIBPATH` apunta a `src/`. / Loads the package with `package require efficient_sort 1.0` when `TCLLIBPATH` points at `src/`.

### Dependencias y exports / Dependencies and exports

| Elemento / Item | Valor verificado / Verified value |
|---|---|
| Versión mínima de Tcl / Minimum Tcl version | `8.6-` (`package require Tcl 8.6-`) |
| Paquete del núcleo / Core package | `TclOO` (clase `Node` del árbol) / `TclOO` (tree `Node` class) |
| Paquete publicado / Published package | `efficient_sort 1.0` |
| Exportaciones / Exports | `quick_sort merge_sort heap_sort red_black_tree_sort` |
| Framework de pruebas / Test framework | `tcltest` (incluido en Tcl / bundled with Tcl) |

**ES:** Solo se listan dependencias verificadas al cargar el paquete. No hay manifiesto de dependencias externas, ni gestor de paquetes, ni archivo de build: Tcl interpreta el `.tcl` directamente.

**EN:** Only dependencies verified while loading the package are listed. There is no external dependency manifest, package manager, or build file: Tcl interprets the `.tcl` directly.

---

## 🚀 Compilación y ejecución / Build & Run

### Requisitos / Requirements

- **Tcl 9.0.4** (`tclsh9.0`); el código declara `8.6-` y la suite también pasa en **Tcl 8.6.14**.
- **TclOO**, integrado en el núcleo desde Tcl 8.6.
- **Tcltest 2.5.11**, incluido en la distribución.

```bash
# Verificación de entorno / Environment check
tclsh9.0 <<< 'puts [info patchlevel]'
tclsh9.0 <<< 'puts [package require tcltest]'
```

### Cargar el paquete y ejecutar la suite / Load the package and run the suite

```bash
cd tcl-tk/core/algorithms/efficient_sort/test

# Carga y exportaciones / Package load and exports
TCLLIBPATH="$(cd ../src && pwd)" tclsh9.0 <<< 'puts [package require efficient_sort]; puts [namespace eval ::EfficientSort {namespace export}]'

# Suite Tcltest / Tcltest suite
TCLLIBPATH="$(cd ../src && pwd)" tclsh9.0 efficient_sort.test
```

**Salida real / Actual output:**

```text
$ tclsh9.0 <<< 'puts [info patchlevel]'
9.0.4
$ tclsh9.0 <<< 'puts [package require tcltest]'
2.5.11
```

```text
$ TCLLIBPATH="$(cd ../src && pwd)" tclsh9.0 <<< 'puts [package require efficient_sort]; puts [namespace eval ::EfficientSort {namespace export}]'
1.0
quick_sort merge_sort heap_sort red_black_tree_sort
```

```text
$ TCLLIBPATH="$(cd ../src && pwd)" tclsh9.0 efficient_sort.test
efficient_sort.test:	Total	74	Passed	74	Skipped	0	Failed	0
```

**ES:** La última línea es la de la última ejecución real y coincide con el acta de evidencia [`docs/evidence/algorithms/efficient_sort/tcl-tk.md`](../../../../docs/evidence/algorithms/efficient_sort/tcl-tk.md) (`test_exit=0`, veredicto verde). Las ejecuciones reverificadas en este sprint también terminan en `0` con Tcl 8.6.14.

**EN:** The last line is from the last real run and matches the evidence record [`docs/evidence/algorithms/efficient_sort/tcl-tk.md`](../../../../docs/evidence/algorithms/efficient_sort/tcl-tk.md) (`test_exit=0`, green verdict). Re-verification runs in this sprint also end in `0` under Tcl 8.6.14.

---

## 🧠 Algoritmos y operaciones / Algorithms & Operations

**ES:** Una secuencia presente se representa como la lista etiquetada `{1 valores}`; `{}` (longitud 0) es la ausencia. Las cuatro operaciones devuelven `{1 valores ordenados}` conservando todas las repeticiones, o `{}` si la entrada es ausente. `[present {}]` produce `1 {}`, una salida vacía **presente**, distinguible de `{}`.

**EN:** A present sequence is the tagged list `{1 values}`; `{}` (length 0) is absence. All four operations return `{1 sorted_values}` keeping every duplicate, or `{}` for absent input. `[present {}]` yields `1 {}`, a **present** empty output, distinguishable from `{}`.

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `quick_sort arrVar` | `{1 values}` → `{1 values}` | $O(n \log n)$ promedio, $O(n^2)$ peor / average, worst | In-place sobre la variable del llamador (`upvar`); devuelve la misma secuencia. Hoare con pivote en el índice central, recursión sobre la partición menor e iteración de la mayor. No estable. Pila $O(\log n)$. |
| `merge_sort sequence` | `{1 values}` → `{1 values}` | $O(n \log n)$ siempre / always | Nueva secuencia; no toca la entrada. Top-down con `lrange`, fusión manual estable (empate gana la izquierda). Memoria auxiliar $O(n)$. |
| `heap_sort arrVar` | `{1 values}` → `{1 values}` | $O(n \log n)$ peor / worst | In-place sobre la variable del llamador. Max-heap plano en una lista de Tcl; `heap_build` bottom-up $O(n)$ y extracciones con `sift_down` iterativo. No estable. Memoria auxiliar $O(1)$. |
| `red_black_tree_sort sequence` | `{1 values}` → `{1 values}` | $O(n \log(d+1))$ construcción, $\Theta(n)$ emisión / build, emission | Nueva secuencia; no toca la entrada. Inserta cada valor en un LLRB 2-3 con nodo propio y contador; emite in-order repitiendo cada clave `count` veces. Memoria $O(d)$ nodos. |

**ES:** `d` es el número de claves distintas y `n` el de valores: con duplicados hay $O(d)$ nodos, no $O(n)$.

**EN:** `d` is the number of distinct keys and `n` the number of values: with duplicates the tree holds $O(d)$ nodes, not $O(n)$.

### Quick Sort: separar antes de ordenar / separate before sorting

**ES:** La idea es dividir sin fusionar. El pivote no conoce la posición de cada elemento: solo permite separar menores y mayores. `quick_sort_range` mantiene una región izquierda con valores `<= pivot`, una derecha con valores `>= pivot` y una zona pendiente; los dos índices avanzan incluso en igualdad, así que los duplicados no detienen el proceso. Cuando se cruzan, la frontera `p` no es la posición final del pivote: es un corte que deja ambos lados mutuamente ordenados, y por eso no hay paso de fusión. Los subproblemas son estrictamente menores, garantía de terminación. El pivote se toma de `low + (high - low) / 2` en cada subproblema, no una vez.

**EN:** The idea is to divide without merging. The pivot does not know each item's place: it only separates smaller from larger. `quick_sort_range` keeps a left region of `<= pivot`, a right region of `>= pivot`, and a pending zone; both indices advance even on equality, so duplicates cannot stall it. When they cross, the boundary `p` is not the pivot's final slot: it is a cut leaving both sides mutually ordered, which is why no merge step follows. Subproblems are strictly smaller, guaranteeing termination. The pivot is taken from `low + (high - low) / 2` in each subproblem, not once.

**ES:** Coste real: una partición recorre el rango una vez, $O(n)$; con divisiones comparables hay $\log_2 n$ niveles y $O(n \log n)$ comparaciones. Una entrada que deje repetidamente una parte de tamaño $n-1$ acumula $O(n^2)$. Elegir el índice medio no elige la mediana de los valores. La recursión se aplica solo a la partición menor y la mayor se resuelve iterando (`while low < high`), de modo que la pila queda acotada por $O(\log n)$ aunque Tcl no garantice optimización de llamada final. Cada intercambio pasa por `swap_items`, que muta la lista en sitio con `lset`.

**EN:** Actual cost: one partition scans the range once, $O(n)$; comparable splits give $\log_2 n$ levels and $O(n \log n)$ comparisons. Input repeatedly leaving an $n-1$ part accumulates $O(n^2)$. Choosing the middle index is not choosing the median value. Recursion applies only to the smaller partition and the larger one is handled by iterating (`while low < high`), so the stack stays bounded by $O(\log n)$ even though Tcl guarantees no tail-call optimisation. Every exchange goes through `swap_items`, which mutates the list in place with `lset`.

### Merge Sort: ordenar antes de unir / sort before joining

**ES:** Merge no adivina un pivote: divide por tamaño hasta piezas trivialmente ordenadas y resuelve el problema de unir dos secuencias ya ordenadas. La cabeza menor de las dos es el mínimo pendiente global, porque cada cabeza es el mínimo de su propia parte; la invariante de fusión dice que la salida escrita está ordenada y contiene exactamente los elementos consumidos. Tomar la menor cabeza conserva ambas propiedades y agotar las dos partes prueba orden y multiplicidad.

**EN:** Merge guesses no pivot: it splits by size down to trivially sorted pieces and solves joining two already sorted sequences. The smaller head is the global remaining minimum, since each head is its own part's minimum; the merge invariant says written output is ordered and holds exactly the consumed items. Choosing the smaller head preserves both properties, and exhausting both parts proves order and multiplicity.

**ES:** Coste real: cada nivel consume $O(n)$ valores y la división por mitades da $O(\log n)$ niveles con independencia del orden de entrada, así que el peor y el mejor caso coinciden. Usar `lrange` para dividir y una lista acumulada con `lappend` para fusionar evita desplazamientos repetidos, a cambio de $O(n)$ memoria auxiliar. La comparación usa `<=`, de modo que en empate gana la izquierda: eso es estabilidad. Con enteros iguales la salida no lo revela, pero el orden relativo de apariciones se conserva.

**EN:** Actual cost: each level consumes $O(n)$ values and halving gives $O(\log n)$ levels regardless of input order, so worst and best case coincide. Using `lrange` to split and an accumulated list with `lappend` to merge avoids repeated shifting at the price of $O(n)$ auxiliary memory. The comparison uses `<=`, so ties go left: that is stability. Identical integers hide it in the output, but the relative order of equal occurrences is preserved.

### Heap Sort: conservar solo el orden necesario / retain only the needed order

**ES:** Una cola FIFO atiende por llegada; una cola de prioridad atiende por prioridad, y el heap es su base. El max-heap no ordena todos los valores entre sí: garantiza que cada padre sea `>=` sus hijos, y por transitividad la raíz es un máximo global. Los hermanos no tienen orden obligatorio. El árbol es **completo**, y esa forma permite guardarlo implícitamente en la lista con hijos `2i+1` y `2i+2`, sin objetos `Node`. `sift_down` recibe subárboles hijos que ya son heaps: si el padre es pequeño, intercambiarlo con el **mayor** hijo arregla el nivel y deja el posible defecto solo más abajo; elegir el menor no lo arreglaría. Construir de abajo arriba empieza en los últimos padres para que sus hijos estén listos, y cuesta $O(n)$ porque cerca de la mitad de los nodos son hojas. Al ordenar, la raíz máxima se intercambia con el último elemento activo y el heap se encoge: la invariante es «prefijo heap, sufijo ordenado y todo valor del prefijo `<=` todo valor del sufijo».

**EN:** A FIFO queue serves by arrival; a priority queue serves by priority, and the heap underpins it. A max-heap does not order all values against one another: it guarantees each parent `>=` its children, and by transitivity the root is a global maximum. Siblings need no order. The tree is **complete**, and that shape allows storing it implicitly in the list with children `2i+1` and `2i+2`, without `Node` objects. `sift_down` receives child subtrees that are already heaps: if the parent is too small, swapping it with the **larger** child repairs the level and leaves any defect only below; choosing the smaller one would not. Bottom-up construction starts at the last parents so their children are ready, and costs $O(n)$ because roughly half the nodes are leaves. While sorting, the maximum root is swapped with the last active item and the heap shrinks: the invariant is "heap prefix, sorted suffix, and every prefix value `<=` every suffix value".

**ES:** Coste real: `heap_build` es $O(n)$; hay $O(n)$ extracciones y cada `sift_down` desciende $O(\log n)$, en total $O(n \log n)$ en el peor caso. La implementación no usa in-order (el heap 3, 1, 2 daría 1, 3, 2). No garantiza estabilidad.

**EN:** Actual cost: `heap_build` is $O(n)$; there are $O(n)$ extractions and each `sift_down` descends $O(\log n)$, so $O(n \log n)$ worst case. The implementation does not use in-order (heap 3, 1, 2 would yield 1, 3, 2). Stability is not guaranteed.

### Árbol rojo-negro LLRB: ordenar enlaces sin formar una cadena / order links without forming a chain

**ES:** Un ABB sí impone orden entre subárboles, pero insertar una secuencia creciente forma una cadena y cuesta $O(n^2)$. Un rojo-negro añade reglas que acotan la altura: caminos con igual altura negra y sin dos rojos seguidos, de modo que un camino tiene como máximo el doble de pasos que su altura negra y la altura es $O(\log(d+1))$. LLRB 2-3 interpreta un enlace rojo izquierdo como la unión de dos nodos binarios en un nodo lógico de dos claves, como en un árbol 2-3; los enlaces negros separan esos nodos lógicos. Insertar en rojo conserva la altura negra aunque cree temporalmente un enlace derecho rojo o dos rojos seguidos; rotar izquierda normaliza el enlace derecho, rotar derecha reorganiza dos rojos izquierdos y cambiar colores divide el nodo lógico temporal y propaga la reparación hacia arriba. `llrb_insert` cierra pintando negra la raíz, y `red_black_tree_sort` la pinta tras cada inserción igualmente porque `is_red` y las rotaciones leen el color como enlace entrante.

**EN:** A BST does order subtrees, but inserting an increasing sequence builds a chain costing $O(n^2)$. Red-black rules bound height: paths share equal black height and never chain two reds, so a path has at most twice its black height in steps and height is $O(\log(d+1))$. LLRB 2-3 reads a red left link as joining two binary nodes into a logical two-key node, as in a 2-3 tree; black links separate those logical nodes. Inserting red preserves black height although it may temporarily create a red right link or consecutive reds; left rotation normalises the right link, right rotation reorganises two consecutive left reds, and colour flipping splits the temporary logical node and propagates repair upward. `llrb_insert` finishes by blackening the root, and `red_black_tree_sort` likewise does it after every insertion because `is_red` and rotations read colour as the incoming link.

**ES:** Duplicados: cada clave distinta crea un nodo y una repetición solo incrementa `count`; el recorrido in-order emite la clave tantas veces como se insertó. Emitir cuesta $\Theta(n)$, **no** $O(\log n)$, gracias a `lappend` amortizado $O(1)$; la construcción cuesta $O(n \log(d+1))$. `rotate_left`, `rotate_right` y `flip_colors` preservan el orden porque las claves mantienen la misma secuencia in-order aunque cambien de padre.

**EN:** Duplicates: each distinct key creates a node and a repeat only increments `count`; in-order traversal emits the key as many times as inserted. Emission costs $\Theta(n)$, **not** $O(\log n)$, thanks to amortised $O(1)$ `lappend`; construction costs $O(n \log(d+1))$. `rotate_left`, `rotate_right`, and `flip_colors` preserve order because keys keep the same in-order sequence even when parents change.

### Ejemplo razonado / Worked example

**ES:** Las tres trazas siguientes se obtuvieron ejecutando el paquete real; el contrato es `{1 valores}`.

**EN:** The three traces below were produced by running the real package; the contract is `{1 values}`.

**Heap** — con `[2, 1, 3]`, `heap_build` coloca el máximo en la raíz (`3 1 2`). La primera extracción intercambia la raíz con el último elemento activo y deja `2 1 | 3`; `sift_down(list, 2, 0)` actúa solo sobre el prefijo de tamaño 2 y no mueve nada porque `2 >= 1`. El sufijo `3` ya está ordenado y todo el prefijo es `<=` él.

**Heap** — with `[2, 1, 3]`, `heap_build` puts the maximum at the root (`3 1 2`). The first extraction swaps the root with the last active item, leaving `2 1 | 3`; `sift_down(list, 2, 0)` acts only on the size-2 prefix and moves nothing because `2 >= 1`. The `3` suffix is already sorted and the whole prefix is `<=` it.

```text
heap_build {2 1 3}         -> 3 1 2
swap(0, 2)                 -> 2 1 3
sift_down(list, 2, 0)      -> 2 1 3
```

**Quick** — `[2, 3, 1]` toma `3` como pivote central y separa en `[2, 1 | 3]`; luego ordena `[2, 1]` y no necesita fusionar nada.

**Quick** — `[2, 3, 1]` takes `3` as middle pivot and separates into `[2, 1 | 3]`; it then sorts `[2, 1]` and needs no merging.

```text
quick_sort {1 {2 3 1}}     -> 1 {1 2 3}
merge_sort {1 {4 1 3 2}}   -> 1 {1 2 3 4}
```

**LLRB** — insertar `1` y `2` produce la rotación izquierda de referencia: raíz `2` negra con hijo izquierdo `1` rojo. Insertar `3` termina con raíz `2` negra y dos hijos negros. Insertar `2, 2, 1, 3, 2` crea tres nodos (claves `1`, `2`, `3`) con `count = 3` en la clave `2`, y el in-order emite `2` tres veces.

**LLRB** — inserting `1` then `2` produces the reference left rotation: black root `2` with red left child `1`. Inserting `3` ends with black root `2` and two black children. Inserting `2, 2, 1, 3, 2` creates three nodes (keys `1`, `2`, `3`) with `count = 3` on key `2`, and in-order emits `2` three times.

```text
insert 1,2          root: key=2 color=black in-order=1 2
                      left: key=1 color=red   count=1
insert 1,2,3        root: key=2 color=black in-order=1 2 3
                      left: key=1 color=black count=1
                      right: key=3 color=black count=1
insert 2,2,1,3,2    root: key=2 color=black in-order=1 2 2 2 3
                      left: key=1 color=black count=1
                      right: key=3 color=black count=1
```

**ES:** Propiedad, verificada con el paquete: `merge_sort` y `red_black_tree_sort` dejan la entrada intacta (`unchanged=1`) y devuelven otra secuencia; `quick_sort` y `heap_sort` devuelven exactamente la variable mutada (`identical=1`).

**EN:** Ownership, verified against the package: `merge_sort` and `red_black_tree_sort` leave the input untouched (`unchanged=1`) and return another sequence; `quick_sort` and `heap_sort` return exactly the mutated variable (`identical=1`).

```text
merge output=1 {1 2 3} input=1 {3 1 2} unchanged=1
rbt   output=1 {1 2 3} input=1 {3 1 2} unchanged=1
quick returned=1 {1 2 3} var=1 {1 2 3} identical=1
heap  returned=1 {1 2 3} var=1 {1 2 3} identical=1
```

---

## 🧩 Decisiones de diseño / Design decisions

| Decisión / Decision | Alternativa considerada / Alternative | Razón / Reason |
|---|---|---|
| Quick y Heap reciben el **nombre** de la variable (`upvar 1`) y mutan ahí / Quick and Heap take the **variable name** (`upvar 1`) and mutate it | Recibir la lista por valor y devolver una copia / Take the list by value and return a copy | La especificación prefiere in-place para Quick y Heap, y en Tcl pasar el nombre es la única forma de que el llamador observe la mutación de la variable original conservando la identidad que la suite comprueba. / The specification prefers in-place for Quick and Heap, and in Tcl passing the name is the only way the caller observes mutation of the original variable while preserving the identity the suite checks. |
| Heap plano sobre una lista de Tcl con `lset` / Flat heap over a Tcl list using `lset` | Árbol enlazado con nodos explícitos / Linked tree with explicit nodes | Mantiene la forma completa implícita con hijos `2i+1`/`2i+2` y evita degradar a `O(n² log n)`. `lset` sobre la lista única que guarda el `proc` muta en sitio (verificado con `tcl::unsupported::representation`), así que intercambiar es $O(1)$ amortizado. / It keeps the implicit complete shape with children `2i+1`/`2i+2` and avoids degrading to `O(n² log n)`. `lset` on the single list held by the `proc` mutates in place (checked with `tcl::unsupported::representation`), so swapping is amortised $O(1)$. |
| Nodo del árbol como `oo::class Node` con accesores en el namespace / Tree node as `oo::class Node` with namespace accessors | Lista o `dict` con posiciones fijas / A list or `dict` with fixed positions | La clase es propia del módulo y expresa los campos del contrato (`key`, `count`, `color`, `left`, `right`) sin centinelas; los accesores permiten que la suite lea el nodo sin depender del orden de almacenamiento. / The class is the module's own and expresses the contract fields (`key`, `count`, `color`, `left`, `right`) without sentinels; accessors let the suite read a node without depending on storage order. |
| Un único archivo de suite con cuatro grupos lógicos / A single suite file with four logical groups | Una suite por algoritmo / One suite per algorithm | Los casos de ordenamiento son el mismo contrato para las cuatro operaciones y solo cambia la mutación; agruparlos en bucles sobre `sortCases` evita duplicarlos. Los grupos de invariantes sí son propios del heap y del LLRB. / Sorting cases are the same contract for all four operations and only mutation differs; looping over `sortCases` avoids duplicating them. The invariant groups genuinely belong to the heap and the LLRB. |
| Recursión solo sobre la partición menor en Quick / Recurse only on the smaller partition in Quick | Recursión doble sobre ambas particiones / Double recursion on both partitions | Tcl no garantiza optimización de llamada final: iterar la partición mayor es lo que mantiene la pila en $O(\log n)$. / Tcl guarantees no tail-call optimisation: iterating the larger partition is what keeps the stack at $O(\log n)$. |

---

## 🔀 Adaptaciones idiomáticas / Idiomatic adaptations

| Especificación / Specification | Adaptación / Adaptation | Justificación / Justification |
|---|---|---|
| `absent` como ausencia conceptual distinta de `[]` | Representación etiquetada: una secuencia presente es `{1 valores}`; `{}` es la ausencia / Tagged representation: a present sequence is `{1 values}`; `{}` is absence | Tcl no tiene `null` ni `nil` y `{}` es a la vez lista vacía y cadena vacía, así que una secuencia vacía presente y una ausente colisionarían. La etiqueta `{1 …}` es la representación etiquetada que la especificación autoriza por restricción del lenguaje, y permite distinguir `absent` de la secuencia vacía presente, de la que contiene cero y de la que contiene un negativo. / Tcl has no `null` or `nil` and `{}` is both the empty list and the empty string, so a present empty sequence and an absent one would collide. The `{1 …}` tag is the tagged representation the specification allows by language restriction, and it distinguishes `absent` from the present empty sequence, from a present zero, and from a present negative. |
| Contenedores V1 pasados por referencia / V1 containers passed by reference | Quick y Heap reciben el nombre de la variable y usan `upvar 1` / Quick and Heap take the variable name and use `upvar 1` | Las listas de Tcl son valores: mutar el parámetro no muta el argumento. Pasar el nombre reproduce la semántica por referencia que pide la variante V1 para los algoritmos in-place. / Tcl lists are values: mutating the parameter does not mutate the argument. Passing the name reproduces the by-reference semantics variant V1 requires for in-place algorithms. |
| `NIL` como hoja negra conceptual y `is_red(NIL)` falso / `NIL` as a conceptual black leaf, `is_red(NIL)` false | `NIL` es la lista vacía `{}`; `is_red` usa el cortocircuito de `expr` (`$node ne {} && …`) para no leer campos de `{}` / `NIL` is the empty list `{}`; `is_red` relies on `expr` short-circuiting (`$node ne {} && …`) so no fields of `{}` are read | Es la forma de expresar el centinela conceptual sin crear un objeto especial, y el cortocircuito evita acceder a un namespace de objeto inexistente. / It expresses the conceptual sentinel without a special object, and short-circuiting avoids accessing a non-existent object namespace. |
| `Node.init(value)` del árbol / the tree's `Node.init(value)` | Clase TclOO `Node` con `constructor {value}`; lectura y escritura mediante accesores del namespace / TclOO `Node` class with `constructor {value}`; reads and writes through namespace accessors | TclOO no expone campos públicos; el estado vive en el namespace del objeto (`::oo::ObjNN::…`) y los accesores `node_key`, `node_count`, `node_color`, `node_left`, `node_right` y sus `set_node_*` son la vía verificada de inspección sin abrir el objeto a la suite. / TclOO exposes no public fields; state lives in the object namespace (`::oo::ObjNN::…`) and the `node_key`, `node_count`, `node_color`, `node_left`, `node_right` accessors plus their `set_node_*` counterparts are the verified inspection path without opening the object to the suite. |
| Ubicación esperada `test/efficient_sort_test.ext` y `run_tests.ext` / Expected location | `test/efficient_sort.test`, sin runner separado / with no separate runner | La extensión estándar de una suite Tcltest es `.test` y Tcltest actúa como su propio runner: `cleanupTests` emite el resumen y fija el estado de la suite, de modo que un `run_tests` adicional duplicaría la responsabilidad. / The standard extension for a Tcltest suite is `.test` and Tcltest is its own runner: `cleanupTests` prints the summary and sets the suite's status, so an extra `run_tests` would duplicate that responsibility. |
| Helpers de paso e inspección bajo Vía B / Step and inspection helpers under Path B | Vía A: los helpers ya son procs del namespace y la suite los llama directamente / Path A: the helpers are plain namespace procs and the suite calls them directly | El código y las pruebas viven en el mismo intérprete y paquete, así que `heap_build`, `sift_down`, `llrb_insert` y `append_in_order` son visibles sin declarar una superficie adicional; la lógica de invariantes (`isHeap`, `checkNode`, `treeValid`) vive en `test/`. / Code and tests share one interpreter and package, so `heap_build`, `sift_down`, `llrb_insert`, and `append_in_order` are visible without declaring an extra surface; the invariant logic (`isHeap`, `checkNode`, `treeValid`) lives in `test/`. |
| Desbordamiento del pivote / pivot overflow | El pivote se toma del índice medio y solo se comparan claves con `<`, `>` e igualdad / the pivot comes from the middle index and keys are only compared with `<`, `>`, and equality | No hay resta de claves que pueda desbordar; el índice se calcula con `low + (high - low) / 2`. / No key subtraction can overflow; the index is computed as `low + (high - low) / 2`. |

---

## 🚨 Indicadores de fallo / Failure indicators

| Operación / Operation | Situación de fallo / Failure situation | Indicador / Indicator | Ejemplo / Example |
|---|---|---|---|
| `quick_sort arrVar` | Entrada ausente / Absent input | `{}` | `set a {}; quick_sort a` → `{}` (la variable sigue `{}`) |
| `merge_sort sequence` | Entrada ausente / Absent input | `{}` | `merge_sort {}` → `{}` |
| `heap_sort arrVar` | Entrada ausente / Absent input | `{}` | `set a {}; heap_sort a` → `{}` |
| `red_black_tree_sort sequence` | Entrada ausente / Absent input | `{}` | `red_black_tree_sort {}` → `{}` |
| `sift_down arrVar n root` | Límites inválidos (`n > llength`, `root < 0`, `root >= n`) / invalid bounds | Devuelve la lista sin mutar / returns the list unmutated | `sift_down b 4 0` sobre `{3 1 2}` → `3 1 2` |
| Todo el módulo / Whole module | Entrada vacía **presente** / **present** empty input | `1 {}`, presente, no ausente / present, not absent | `merge_sort {1 {}}` → `1 {}` |
| Todo el módulo / Whole module | Éxito / Success | La colección ordenada, nunca `1`/`0` / the sorted collection, never `1`/`0` | `quick_sort q` sobre `{1 {2 3 1}}` → `1 {1 2 3}` |

**ES:** `absent` no se escribe como la cadena `"absent"` ni como `-1`; el indicador es ausencia real de valor (`{}`) frente al resultado válido, que es `present([0])` = `1 0` y `present([-1])` = `1 -1`. La representación etiquetada `{1 valores}` es la que permite distinguir `absent` de `present([])` y está justificada en _Adaptaciones idiomáticas_. Ninguna operación lanza errores de validación.

**EN:** `absent` is not the string `"absent"` nor `-1`; the indicator is real absence of value (`{}`) as opposed to the valid result, which is `present([0])` = `1 0` and `present([-1])` = `1 -1`. The tagged `{1 values}` representation is what makes `absent` distinguishable from `present([])` and is justified under _Idiomatic adaptations_. No operation raises validation errors.

---

## ✅ Cobertura de pruebas / Test coverage

**ES:** Agrupamiento real: unidad/variante → casos aplicables → grupo lógico → archivo/suite → runner.

- `quick_sort`, `heap_sort` (variante in-place) → los 14 casos de `sortCases` + ausencia + ausencia distinguida → bucle `foreach algorithm {quick_sort heap_sort}` → [`test/efficient_sort.test:93-120`](test/efficient_sort.test) → `cleanupTests`.
- `merge_sort`, `red_black_tree_sort` (variante que preserva la entrada) → los mismos 14 casos + ausencia + ausencia distinguida → bucle `foreach algorithm {merge_sort red_black_tree_sort}` → [`test/efficient_sort.test:122-146`](test/efficient_sort.test) → `cleanupTests`.
- `heap_build` + `sift_down` (Vía A) → 3 tamaños → `es-heap-invariants-*` → [`test/efficient_sort.test:148-170`](test/efficient_sort.test) → `cleanupTests`.
- `llrb_insert` + `append_in_order` (Vía A) → 6 trazas de inserción → `es-llrb-invariants-*` y `es-llrb-single-root-black` → [`test/efficient_sort.test:172-194`](test/efficient_sort.test) → `cleanupTests`.

**EN:** Actual grouping: unit/variant → applicable cases → logical group → file/suite → runner.

- `quick_sort`, `heap_sort` (in-place variant) → the 14 `sortCases` entries + absence + distinguished absence → `foreach algorithm {quick_sort heap_sort}` loop → [`test/efficient_sort.test:93-120`](test/efficient_sort.test) → `cleanupTests`.
- `merge_sort`, `red_black_tree_sort` (input-preserving variant) → the same 14 cases + absence + distinguished absence → `foreach algorithm {merge_sort red_black_tree_sort}` loop → [`test/efficient_sort.test:122-146`](test/efficient_sort.test) → `cleanupTests`.
- `heap_build` + `sift_down` (Path A) → 3 sizes → `es-heap-invariants-*` → [`test/efficient_sort.test:148-170`](test/efficient_sort.test) → `cleanupTests`.
- `llrb_insert` + `append_in_order` (Path A) → 6 insertion traces → `es-llrb-invariants-*` and `es-llrb-single-root-black` → [`test/efficient_sort.test:172-194`](test/efficient_sort.test) → `cleanupTests`.

**ES:** Las 74 pruebas del framework salen de 14 casos × 4 algoritmos (56) más 2 casos de ausencia × 4 algoritmos (8), 3 de invariantes del heap, 6 de invariantes del LLRB y 1 de raíz negra. Los contadores de la especificación (filas de su tabla de casos) y los del framework (pruebas generadas por bucle) no tienen por qué coincidir: la tabla siguiente traza cada caso a las pruebas que lo cubren.

**EN:** The 74 framework tests come from 14 cases × 4 algorithms (56) plus 2 absence cases × 4 algorithms (8), 3 heap-invariant tests, 6 LLRB-invariant tests, and 1 black-root test. Specification counters (rows of its case table) and framework counters (loop-generated tests) need not match: the table below traces every case to the tests covering it.

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Secuencia desordenada / Unordered sequence | Sí / Yes | `es-quick_sort-unordered`, `es-heap_sort-unordered`, `es-merge_sort-unordered`, `es-red_black_tree_sort-unordered` | `{12 11 13 5 6 7}` → `{5 6 7 11 12 13}`; se comprueba orden, longitud y frecuencias. / order, length, and frequencies are checked. |
| Secuencia con duplicados / Sequence with duplicates | Sí / Yes | `es-<algoritmo>-duplicates` | `{4 10 3 5 1 4}` → `{1 3 4 4 5 10}`; la multiplicidad sobrevive. / multiplicity survives. |
| Todos iguales / All equal | Sí / Yes | `es-<algoritmo>-all-equal` | `{5 5 5}` → `{5 5 5}`. |
| Ascendente / Ascending | Sí / Yes | `es-<algoritmo>-ascending` | `{1 2 3 4 5}` se conserva. |
| Secuencia ordenada inversamente / Reverse-ordered | Sí / Yes | `es-<algoritmo>-reverse` | `{9 8 7 6 5 4}` → `{4 5 6 7 8 9}`. |
| Secuencia de tamaño impar y par / Odd and even sized | Sí / Yes | `es-<algoritmo>-odd-size`, `es-<algoritmo>-even-size` | `{3 1 2}` y `{4 2 1 3}`; el mismo par de tamaños se repite en las invariantes del heap. / the same size pair recurs in the heap invariants. |
| Secuencia con negativos / Sequence with negatives | Sí / Yes | `es-<algoritmo>-negatives` | `{0 -5 7 -2 3}` → `{-5 -2 0 3 7}`. |
| Dos elementos / Two elements | Sí / Yes | `es-<algoritmo>-two-unordered`, `es-<algoritmo>-two-ordered`, `es-<algoritmo>-two-equal` | `{2 1}`, `{1 2}` y `{1 1}`. |
| Negativos repetidos / Repeated negatives | Sí / Yes | `es-<algoritmo>-repeated-negs` | `{-1 0 -1}` → `{-1 -1 0}`. |
| Un solo elemento y vacía / Single element and empty | Sí / Yes | `es-<algoritmo>-single`, `es-<algoritmo>-empty` | `1 1` y `1 {}`; en Tcl la secuencia vacía presente conserva la etiqueta. / in Tcl the present empty sequence keeps the tag. |
| Entrada ausente / Absent input | Sí / Yes | `es-<algoritmo>-absent`, `es-<algoritmo>-absent-distinct` | Devuelve `{}`, distinto de una secuencia vacía presente, de cero y de un negativo. / returns `{}`, distinct from a present empty sequence, from zero, and from a negative value. |
| Heap: `padre >= hijos` tras construir y tras cada extracción / `parent >= children` after build and each extraction | Sí / Yes | `es-heap-invariants-even-size`, `es-heap-invariants-odd-size`, `es-heap-invariants-duplicates` | Además sufijo ordenado y prefijo `<=` sufijo en cada paso. / plus sorted suffix and prefix `<=` suffix at every step. |
| Árbol: 1, 2 — rotación izquierda / left rotation | Sí / Yes | `es-llrb-invariants-left-rotation` | Orden ABB, raíz negra, sin rojo-rojo, altura negra igual, contadores, sin enlace rojo derecho. / BST order, black root, no red-red, equal black height, counts, no right red link. |
| Árbol: 3, 2, 1 — rotación derecha y colores / right rotation and colours | Sí / Yes | `es-llrb-invariants-right-colors` | Mismas invariantes tras cada inserción. / same invariants after each insertion. |
| Árbol: 3, 1, 2 — rotaciones combinadas / combined rotations | Sí / Yes | `es-llrb-invariants-combined` | Mismas invariantes. / same invariants. |
| Árbol: 1 a 7 — propagación / propagation | Sí / Yes | `es-llrb-invariants-ascending-7` | Mismas invariantes. / same invariants. |
| Árbol: 7 a 1 — inversa / reverse | Sí / Yes | `es-llrb-invariants-descending-7` | Mismas invariantes. / same invariants. |
| Árbol: 2, 2, 1, 3, 2 — contadores / counts | Sí / Yes | `es-llrb-invariants-counts` | La suma de `count` coincide con las inserciones. / `count` sum matches insertions. |
| Árbol: raíz negra tras la primera inserción / black root after first insertion | Sí / Yes | `es-llrb-single-root-black` | `treeValid` sobre el árbol de un nodo. / `treeValid` on the one-node tree. |

---

## ⚠️ Limitaciones conocidas / Known limitations

| Limitación / Limitation | Impacto / Impact | Alternativa o plan / Workaround or plan |
|---|---|---|
| Tcl no garantiza optimización de llamada final / Tcl guarantees no tail-call optimisation | `quick_sort_range` y `treeValid`/`append_in_order` son recursivos / `quick_sort_range` and `treeValid`/`append_in_order` are recursive | Quick ya itera la partición mayor, así que la pila queda en $O(\log n)$; el LLRB está acotado por su altura $O(\log(d+1))$. / Quick already iterates the larger partition, so the stack stays at $O(\log n)$; the LLRB is bounded by its $O(\log(d+1))$ height. |
| La suite no propaga el fallo por el código de salida del proceso al invocarla directamente / the suite does not propagate failure through the process exit code when invoked directly | Un `tclsh9.0 efficient_sort.test` con pruebas fallidas termina en `0` (comprobado con una suite de prueba) / a failing `tclsh9.0 efficient_sort.test` still exits `0` (checked with a throwaway suite) | El arnés de evidencia del monorepo envuelve la suite con un gancho de `cleanupTests` que fija el estado a partir de `Failed`, y con él se registró `test_exit=0`. / the monorepo evidence harness wraps the suite with a `cleanupTests` hook that derives the status from `Failed`, and that is how `test_exit=0` was recorded. |
| El árbol gasta un objeto TclOO por clave distinta / the tree spends one TclOO object per distinct key | Constante alta: construir es más caro que Merge o Heap en tiempo real / high constant: construction is slower in wall-clock time than Merge or Heap | Es el precio de tener el nodo propio con campos del contrato; la cota asintótica $O(n \log(d+1))$ no cambia. / it is the price of the module's own node with contract fields; the $O(n \log(d+1))$ bound is unchanged. |
| Un objeto huérfano permanece vivo hasta que su namespace se destruye / an orphaned object stays alive until its namespace is destroyed | Tras `red_black_tree_sort`, los nodos reemplazados por rotaciones no se liberan explícitamente / after `red_black_tree_sort`, nodes replaced by rotations are not explicitly freed | Tcl no ofrece liberación manual y los nombres de objeto se reciclan: no hay fuga observable entre llamadas, solo memoria retenida hasta el recolector del intérprete. / Tcl offers no manual release and object names are recycled: no observable leak between calls, only memory retained until the interpreter reclaims it. |

---

## 📝 Notas de implementación / Implementation Notes

- **ES:** Sin TCO en Tcl. `quick_sort_range` controla la pila recursando solo sobre la partición menor e iterando la mayor; `llrb_insert_recursive` y `append_in_order` están acotados por la altura del árbol, y `merge_sort_values` por $\log_2 n$ niveles.
- **EN:** No TCO in Tcl. `quick_sort_range` controls the stack by recursing only on the smaller partition and iterating the larger; `llrb_insert_recursive` and `append_in_order` are bounded by tree height, and `merge_sort_values` by $\log_2 n$ levels.
- **ES:** Copia al escribir y `lset`. Las listas de Tcl son valores con conteo de referencias. `swap_items` y `heap_build` mutan la lista local del `proc` en sitio cuando esa referencia es única y solo se copia si el valor está compartido; verificado con `tcl::unsupported::representation`, que tras `heap_build` muestra la misma variable como lista mutada (`3 1 2`) sin reconstruirla. Por eso intercambiar es $O(1)$ amortizado y el heap conserva la cota $O(n \log n)$ sin degradarse a `O(n² log n)`.
- **EN:** Copy-on-write and `lset`. Tcl lists are reference-counted values. `swap_items` and `heap_build` mutate the `proc`'s local list in place when that reference is unique and copy only when the value is shared; checked with `tcl::unsupported::representation`, which after `heap_build` shows the same variable as the mutated list (`3 1 2`) rather than a rebuild. That is why swapping is amortised $O(1)$ and the heap keeps its $O(n \log n)$ bound instead of degrading to `O(n² log n)`.
- **ES:** Propiedad. `quick_sort` y `heap_sort` reciben el nombre de la variable, la mutan y devuelven esa misma secuencia; `merge_sort` y `red_black_tree_sort` reciben el valor y devuelven otra lista. La suite verifica ambas cosas: los dos primeros comprueban valor devuelto y variable mutada con la misma salida, los dos segundos comparan la entrada con su copia (`expr {$data eq $copy}`) y exigen `1`.
- **EN:** Ownership. `quick_sort` and `heap_sort` take the variable name, mutate it, and return that same sequence; `merge_sort` and `red_black_tree_sort` take the value and return another list. The suite checks both: the first two assert the returned value and the mutated variable carry the same output, the last two compare the input with its copy (`expr {$data eq $copy}`) and require `1`.
- **ES:** Memoria del árbol. `NIL` es `{}`, la hoja negra conceptual. `is_red` nunca lee campos de `{}` porque el `&&` de `expr` cortocircuita. `count` es multiplicidad de la clave, no tamaño de subárbol, y se emite con un bucle `for` alrededor de un `lappend`.
- **EN:** Tree memory. `NIL` is `{}`, the conceptual black leaf. `is_red` never reads fields of `{}` because `expr`'s `&&` short-circuits. `count` is key multiplicity, not subtree size, and is emitted with a `for` loop around a `lappend`.
- **ES:** Helpers de paso e inspección. La superficie de prueba es la **Vía A**: `heap_build`, `sift_down`, `llrb_insert`, `append_in_order` y los accesores `node_*`/`set_node_*` son procs del namespace que la suite llama directamente. La lógica de invariantes vive en `test/` (`isHeap`, `field`, `isRed`, `checkNode`, `treeValid`) y nunca se sustituye por un booleano opaco en `src/`. Esto es superficie de prueba, no API de dominio: la API pública sigue siendo las cuatro operaciones exportadas.
- **EN:** Step and inspection helpers. The test surface is **Path A**: `heap_build`, `sift_down`, `llrb_insert`, `append_in_order`, and the `node_*`/`set_node_*` accessors are namespace procs the suite calls directly. The invariant logic lives in `test/` (`isHeap`, `field`, `isRed`, `checkNode`, `treeValid`) and is never replaced by an opaque boolean in `src/`. This is a test surface, not a domain API: the public API remains the four exported operations.
- **ES:** Límites antes de mutar. `sift_down` valida `n > llength`, `root < 0` y `root >= n` y, si falla, devuelve la lista sin tocarla; `quick_sort_range` solo se invoca con `0 <= low <= high < llength`. No se exponen particiones ni rotaciones como API pública, así que no hay llamadas inválidas que probar en ellas.
- **EN:** Bounds before mutating. `sift_down` validates `n > llength`, `root < 0`, and `root >= n` and returns the untouched list when they fail; `quick_sort_range` is only called with `0 <= low <= high < llength`. Partitions and rotations are not exposed as public API, so there are no invalid calls to test on them.
- **ES:** Organización de la suite. Un solo archivo `.test`, cuatro grupos lógicos y `cleanupTests` al final; los casos de ordenamiento se generan con bucles sobre las tablas `sortCases`, `treeCases` y `heapCases`, de modo que añadir un caso es añadir una fila, no una prueba nueva escrita a mano.
- **EN:** Suite organisation. A single `.test` file, four logical groups, and `cleanupTests` at the end; sorting cases are generated by looping over the `sortCases`, `treeCases`, and `heapCases` tables, so adding a case means adding a row, not hand-writing a new test.
- **ES:** Sin centinelas numéricos. Ningún procedimiento usa `-1` ni `0` para señalar fallo; el éxito siempre es la colección ordenada y el fallo siempre es ausencia de valor.
- **EN:** No numeric sentinels. No procedure uses `-1` or `0` to signal failure; success is always the sorted collection and failure is always absence of value.

**ES:** Este proyecto también está implementado en otros lenguajes. Explora el repositorio principal para consultar las demás versiones.

**EN:** This project is also implemented in other languages. Explore the main repository to see the other versions.

---

## 🔍 Checklist de validación / Validation checklist

- [x] **ES:** La suite nativa se ejecutó y su salida real está copiada en este README. / **EN:** The native suite ran and its real output is copied in this README.
- [x] **ES:** _Algoritmos y operaciones_ incluye explicación teórica (idea, invariantes, terminación, coste) y ejemplo razonado cuando el módulo pertenece a Core. / **EN:** _Algorithms & Operations_ includes theoretical explanation (idea, invariants, termination, cost) and a worked example for Core modules.
- [x] **ES:** Cada caso de la especificación tiene su fila en _Cobertura de pruebas_ (o `Omitido` con razón). / **EN:** Every specification case has its row in _Test coverage_ (or `Omitted` with a reason).
- [x] **ES:** Cada desviación del pseudocódigo, representación (incluyendo `Option`/`Maybe` por restricción para `absent`) o ubicación esperada está en _Adaptaciones idiomáticas_. / **EN:** Every deviation from pseudocode, representation (including `Option`/`Maybe` by restriction for `absent`), or expected location is in _Idiomatic adaptations_.
- [x] **ES:** Cada operación con fallo posible y coste real/mutabilidad está en _Indicadores de fallo_ y _Algoritmos y operaciones_. / **EN:** Every fallible operation and actual cost/mutability is in _Failure indicators_ and _Algorithms & Operations_.
- [x] **ES:** No hay rutas absolutas del autor, credenciales ni salidas inventadas. / **EN:** No author absolute paths, credentials, or invented outputs.
- [x] **ES:** Los enlaces relativos resuelven dentro del repositorio y el documento es bilingüe. / **EN:** Relative links resolve inside the repository and the document is bilingual.
- [x] **ES:** Ninguna sección repite en bloque lo que ya dice la especificación. / **EN:** No section copies the specification verbatim.

---

## 📚 Referencias / References

| Tipo / Kind | Referencia / Reference |
|---|---|
| Especificación / Specification | [`08_Efficient_Sort.md`](../../../../docs/core/algorithms/08_Efficient_Sort.md) |
| Guía por familias / Family guide | [`08_Efficient_Sort.md`](../../../../docs/implementations/08_Efficient_Sort.md) |
| Primera base del lenguaje / First language reference | `data_structures_basics` — [`README.md`](../data_structures_basics/README.md) |
| Segunda base del lenguaje / Second language reference | `numbers` — [`README.md`](../../foundations/numbers/README.md) |
| Acta de evidencia / Evidence record | [`tcl-tk.md`](../../../../docs/evidence/algorithms/efficient_sort/tcl-tk.md) |
| Guía de inicialización / Initialisation guide | [`core/00_Project_Initialization_Guide.md`](../../../../docs/core/00_Project_Initialization_Guide.md) |
| Adaptaciones idiomáticas / Idiomatic adaptations | [`AGENT_Template.md`](../../../../docs/AGENT_Template.md) |
| Validación de la documentación / Documentation validation | [`WORKFLOW.md`](../../../../docs/WORKFLOW.md) |
| Documentación oficial del lenguaje / Language official docs | [TclOO](https://www.tcl-lang.org/man/tcl9.0/TclCmd/class.html) · [Tcltest](https://www.tcl-lang.org/man/tcl9.0/TclCmd/tcltest.html) · [lset](https://www.tcl-lang.org/man/tcl9.0/TclCmd/lset.html) |

---

*[← Volver a 07_Data_Structures_Advanced](../data_structures_advanced/) | [↑ Volver a inicio / Back to home](https://yorche3.github.io/programming_languages/)*
