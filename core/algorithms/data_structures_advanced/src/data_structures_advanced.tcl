# data_structures_advanced — Node, TreeNode, BinaryTree, GraphNode y Graph.
#
# Especificación: 07_Data_Structures_Advanced
#
# Contrato y esqueletos del paso 4b. El contrato vive en la API pública del
# paquete (`src/pkgIndex.tcl` publica `data_structures_advanced 1.0`), con
# clases TclOO en el namespace `DataStructuresAdvanced` y los nombres
# `snake_case` de la especificación, como en la base homologada
# `data_structures_basics` (`namespace DataStructuresBasics`).
#
# API: `Node` — `get_value`; `TreeNode` — `get_value`, `get_left`,
# `get_right`, `set_left`, `set_right`; `BinaryTree` — `insert`, `contains`,
# `is_empty`, `size`; `Graph` — `add_vertex`, `add_edge`, `has_edge`,
# `get_neighbors`, `is_empty`, `vertex_count`, `edge_count`. `GraphNode` es
# interno a `Graph`: no se exporta.
#
# `init` de la especificación: en TclOO la inicialización es el `constructor`,
# así que `[::DataStructuresAdvanced::TreeNode new $valor]` deja el nodo con su
# valor y los dos enlaces ausentes, y `[BinaryTree new]` —igual `Graph`— deja la
# estructura vacía y utilizable, sin parámetro de capacidad.
#
# Indicadores de fallo (valores representables, sin excepciones, con las mismas
# familias que declara la base del lenguaje):
#   - **bool → 0/1**: `insert`, `contains`, `add_vertex`, `add_edge`,
#     `has_edge`, `is_empty`. Un alta duplicada o una arista repetida devuelven
#     1: son éxito y no suman al contador.
#   - **int → -1**: `get_neighbors` cuando el vértice no existe, igual que
#     `get_head`, `peek` y `pop` de la base cuando no hay nada que leer. Es el
#     indicador entero que la casa ya usa para «no hay resultado», no un
#     centinela nuevo, y la especificación reserva los valores de prueba para
#     que no colisionen con los indicadores del lenguaje (punto 4 del contrato:
#     `-1` no es etiqueta).
#   - **Ausencia nativa `{}`**: los enlaces ausentes de `TreeNode`/`GraphNode`
#     y la lista de vecinos de un vértice aislado. Tcl no tiene `null`/`nil`:
#     `{}` es su representación nativa.
#
# Distinción exigida por la especificación: `get_neighbors` devuelve la lista
# de vecinos —`{}` cuando el vértice está aislado— y `-1` cuando el vértice no
# existe. Los dos resultados se distinguen comparando con `-1`; sin un indicador
# entero, `{}` los confundiría.
#
# Mutabilidad: las estructuras mutan en sitio, como en la base, así que cada
# escenario trabaja con una instancia. `Node` fija el valor al construir y no
# tiene enlaces propios: `TreeNode` y `GraphNode` lo reutilizan por **herencia**
# (`superclass Node`) y cada hijo valida sus enlaces.
#
# Namespaces: los métodos de TclOO no ven los nombres sin cualificar, así que
# las clases crean sus nodos con el nombre cualificado
# `::DataStructuresAdvanced::…`, como documenta la base.

package require Tcl 8.6-
package require TclOO

namespace eval DataStructuresAdvanced {
    namespace export Node TreeNode BinaryTree Graph

    # -----------------------------------------------------------------------
    # Node — base local del módulo: solo el valor. Sin enlaces, sin
    # validaciones y sin instancias propias.
    # -----------------------------------------------------------------------

    oo::class create Node {
        variable value

        # `init(value)` de la especificación: guarda el valor. Queda
        # implementado: es el estado inicial del contrato.
        constructor {v} {
            set value $v
        }

        # Valor de la celda.
        method get_value {} {
            return $value
        }
    }

    # -----------------------------------------------------------------------
    # TreeNode — nodo propio del ABB; valor heredado y dos enlaces.
    # -----------------------------------------------------------------------

    oo::class create TreeNode {
        superclass Node
        variable left
        variable right

        # `init(value)` de la especificación: valor heredado y enlaces
        # ausentes.
        constructor {v} {
            next $v
            set left {}
            set right {}
        }

        # Enlace izquierdo, o {} cuando está ausente.
        #
        # Esqueleto del paso 4b: devuelve la ausencia sin resolver el caso.
        method get_left {} {
            return {}
        }

        # Enlace derecho, o {} cuando está ausente.
        #
        # Esqueleto del paso 4b: devuelve la ausencia sin resolver el caso.
        method get_right {} {
            return {}
        }

        # Reemplaza el enlace izquierdo con `n`, o lo deja ausente con {}.
        #
        # Esqueleto del paso 4b: la asignación llega en el paso 5.
        method set_left {n} {
            return {}
        }

        # Reemplaza el enlace derecho con `n`, o lo deja ausente con {}.
        #
        # Esqueleto del paso 4b: la asignación llega en el paso 5.
        method set_right {n} {
            return {}
        }
    }

    # -----------------------------------------------------------------------
    # BinaryTree — ABB sin capacidad contractual.
    # -----------------------------------------------------------------------

    oo::class create BinaryTree {
        variable root
        variable count

        # `init()` de la especificación: raíz ausente y contador a cero.
        constructor {} {
            set root {}
            set count 0
        }

        # Inserta `v`; un duplicado también es éxito y no crece el tamaño.
        #
        # Esqueleto del paso 4b: devuelve el fallo sin resolver el caso.
        method insert {v} {
            return 0
        }

        # 1 si `v` pertenece al árbol y 0 si no.
        #
        # Esqueleto del paso 4b: devuelve el fallo sin resolver el caso.
        method contains {v} {
            return 0
        }

        # 1 solo si no hay nodos.
        method is_empty {} {
            return [expr {$count == 0}]
        }

        # Número de valores distintos del árbol.
        method size {} {
            return $count
        }
    }

    # -----------------------------------------------------------------------
    # GraphNode — vértice interno a Graph: etiqueta, vecinos y enlace al
    # siguiente vértice del registro canónico.
    # -----------------------------------------------------------------------

    oo::class create GraphNode {
        superclass Node
        variable neighbors
        variable next_vertex

        # `init(label)` interno de la especificación: sin vecinos y sin
        # siguiente.
        constructor {label} {
            next $label
            set neighbors {}
            set next_vertex {}
        }

        # Vecinos en orden creciente, sin duplicados. Uso interno de Graph.
        method get_neighbors {} {
            return $neighbors
        }

        # Siguiente vértice del registro, o {} al final. Uso interno.
        method get_next_vertex {} {
            return $next_vertex
        }

        # Reemplaza el enlace al siguiente vértice. Uso interno.
        #
        # Esqueleto del paso 4b: la asignación llega en el paso 5.
        method set_next_vertex {n} {
            return {}
        }
    }

    # -----------------------------------------------------------------------
    # Graph — grafo dirigido con registro enlazado y contadores separados.
    # -----------------------------------------------------------------------

    oo::class create Graph {
        variable vertices
        variable vertex_count
        variable edge_count

        # `init()` de la especificación: registro ausente y contadores a cero.
        constructor {} {
            set vertices {}
            set vertex_count 0
            set edge_count 0
        }

        # Registra `label`; un duplicado también es éxito y conserva vecinos.
        #
        # Esqueleto del paso 4b: devuelve el fallo sin resolver el caso.
        method add_vertex {label} {
            return 0
        }

        # Añade la arista `u → v`; falla si falta un extremo y no muta.
        #
        # Esqueleto del paso 4b: devuelve el fallo sin resolver el caso.
        method add_edge {u v} {
            return 0
        }

        # 1 si la arista `u → v` existe; 0 si no existe o falta un extremo.
        #
        # Esqueleto del paso 4b: devuelve el fallo sin resolver el caso.
        method has_edge {u v} {
            return 0
        }

        # Vecinos de `u` en orden creciente: {} si está aislado y -1 si el
        # vértice no existe.
        #
        # Esqueleto del paso 4b: devuelve el fallo sin resolver el caso.
        method get_neighbors {u} {
            return -1
        }

        # 1 solo si no hay vértices.
        method is_empty {} {
            return [expr {$vertex_count == 0}]
        }

        # Número de vértices registrados.
        method vertex_count {} {
            return $vertex_count
        }

        # Número de aristas registradas.
        method edge_count {} {
            return $edge_count
        }
    }
}

package provide data_structures_advanced 1.0
