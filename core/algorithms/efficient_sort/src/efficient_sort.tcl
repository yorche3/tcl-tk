package require Tcl 8.6-
package require TclOO

# efficient_sort — Quick, Merge, Heap y árbol rojo-negro LLRB 2-3.
#
# Especificación: docs/core/algorithms/08_Efficient_Sort.md
# Guía por familias: docs/implementations/08_Efficient_Sort.md
#
# Contrato: una secuencia es `{1 valores}` y `{}` es la ausencia. Las cuatro
# funciones devuelven `{1 valores ordenados}` (conservando todas las
# repeticiones) o `{}` si la entrada es ausente. `[present {}]` = `1 {}` es una
# salida presente, distinguible de `{}`. No se ordena con `lsort`.
#
# Propiedad y mutación (V1 OO, familia F1):
#   `quick_sort` y `heap_sort` reciben el NOMBRE de la variable del llamador
#   (`upvar`), ordenan ahí in-place y devuelven la secuencia;
#   `merge_sort` y `red_black_tree_sort` reciben la secuencia por valor (las
#   listas de Tcl son valores) y devuelven una nueva sin tocar la de entrada.
#
# Superficie de prueba (Vía A): `heap_build`, `sift_down`, `llrb_insert` y
# `append_in_order` son procs del namespace, visibles a la suite.

namespace eval EfficientSort {
    namespace export quick_sort merge_sort heap_sort red_black_tree_sort

    # --- utilidades internas -------------------------------------------------

    # Una secuencia presente es una lista de dos elementos `{1 valores}`; `{}`
    # (longitud 0) es la ausencia.
    proc is_present {sequence} {
        return [expr {[llength $sequence] == 2}]
    }

    proc swap_items {listVar i j} {
        upvar 1 $listVar data
        set temp [lindex $data $i]
        lset data $i [lindex $data $j]
        lset data $j $temp
    }

    # --- Quick Sort ----------------------------------------------------------

    # Hoare con pivote en el índice central. Recurre solo sobre la partición
    # menor e itera la mayor (no hay TCO en Tcl: la pila queda igualmente
    # acotada por O(log n)).
    proc quick_sort {arrVar} {
        upvar 1 $arrVar sequence
        if {![is_present $sequence]} {
            return {}
        }
        set values [lindex $sequence 1]
        set high [expr {[llength $values] - 1}]
        if {$high > 0} {
            quick_sort_range values 0 $high
        }
        set sequence [list 1 $values]
        return $sequence
    }

    proc quick_sort_range {valuesVar low high} {
        upvar 1 $valuesVar data
        while {$low < $high} {
            set pivot [lindex $data [expr {$low + ($high - $low) / 2}]]
            set i $low
            set j $high
            while {1} {
                while {$i < $high && [lindex $data $i] < $pivot} {
                    incr i
                }
                while {$j > $low && [lindex $data $j] > $pivot} {
                    incr j -1
                }
                if {$i >= $j} {
                    break
                }
                swap_items data $i $j
                incr i
                incr j -1
            }
            set p $j
            if {$p - $low < $high - $p - 1} {
                quick_sort_range data $low $p
                set low [expr {$p + 1}]
            } else {
                quick_sort_range data [expr {$p + 1}] $high
                set high $p
            }
        }
    }

    # --- Merge Sort ----------------------------------------------------------

    proc merge_sort {sequence} {
        if {![is_present $sequence]} {
            return {}
        }
        return [list 1 [merge_sort_values [lindex $sequence 1]]]
    }

    proc merge_sort_values {values} {
        set n [llength $values]
        if {$n <= 1} {
            return $values
        }
        set mid [expr {$n / 2}]
        set left [merge_sort_values [lrange $values 0 [expr {$mid - 1}]]]
        set right [merge_sort_values [lrange $values $mid end]]
        return [merge_lists $left $right]
    }

    # Fusión manual estable: en caso de empate gana la izquierda.
    proc merge_lists {left right} {
        set result {}
        set i 0
        set j 0
        set nl [llength $left]
        set nr [llength $right]
        while {$i < $nl && $j < $nr} {
            if {[lindex $left $i] <= [lindex $right $j]} {
                lappend result [lindex $left $i]
                incr i
            } else {
                lappend result [lindex $right $j]
                incr j
            }
        }
        while {$i < $nl} {
            lappend result [lindex $left $i]
            incr i
        }
        while {$j < $nr} {
            lappend result [lindex $right $j]
            incr j
        }
        return $result
    }

    # --- Heap Sort -----------------------------------------------------------

    proc heap_sort {arrVar} {
        upvar 1 $arrVar sequence
        if {![is_present $sequence]} {
            return {}
        }
        set values [lindex $sequence 1]
        set n [llength $values]
        if {$n > 1} {
            heap_build values
            for {set last [expr {$n - 1}]} {$last > 0} {incr last -1} {
                swap_items values 0 $last
                sift_down values $last 0
            }
        }
        set sequence [list 1 $values]
        return $sequence
    }

    # Construcción bottom-up del max-heap plano: O(n).
    proc heap_build {arrVar} {
        upvar 1 $arrVar data
        set n [llength $data]
        for {set i [expr {$n / 2}]} {$i > 0} {incr i -1} {
            sift_down data $n [expr {$i - 1}]
        }
        return $data
    }

    # Restaura el max-heap sobre el prefijo [0, n) descendiendo desde `root`.
    # Precondición: 0 <= root < n <= longitud; si no se cumple no muta la lista.
    proc sift_down {arrVar n root} {
        upvar 1 $arrVar data
        if {$n > [llength $data] || $root < 0 || $root >= $n} {
            return $data
        }
        set half [expr {$n / 2}]
        set current $root
        while {$current < $half} {
            set largest $current
            set left [expr {2 * $current + 1}]
            set right [expr {$left + 1}]
            if {[lindex $data $left] > [lindex $data $largest]} {
                set largest $left
            }
            if {$right < $n && [lindex $data $right] > [lindex $data $largest]} {
                set largest $right
            }
            if {$largest == $current} {
                break
            }
            swap_items data $current $largest
            set current $largest
        }
        return $data
    }

    # --- Árbol rojo-negro LLRB (2-3) -----------------------------------------

    # Nodo propio del módulo: clave, multiplicidad positiva, color del enlace
    # entrante y los dos hijos. El objeto TclOO guarda las variables en su
    # namespace, que es lo que leen los accesores de abajo y la suite.
    oo::class create Node {
        variable key count color left right

        constructor {value} {
            set key $value
            set count 1
            set color red
            set left {}
            set right {}
        }
    }

    proc node_key {node} {
        return [set [info object namespace $node]::key]
    }

    proc node_count {node} {
        return [set [info object namespace $node]::count]
    }

    proc node_color {node} {
        return [set [info object namespace $node]::color]
    }

    proc node_left {node} {
        return [set [info object namespace $node]::left]
    }

    proc node_right {node} {
        return [set [info object namespace $node]::right]
    }

    proc set_node_count {node value} {
        set [info object namespace $node]::count $value
    }

    proc set_node_color {node value} {
        set [info object namespace $node]::color $value
    }

    proc set_node_left {node value} {
        set [info object namespace $node]::left $value
    }

    proc set_node_right {node value} {
        set [info object namespace $node]::right $value
    }

    proc opposite_color {color} {
        return [expr {$color eq "red" ? "black" : "red"}]
    }

    # `is_red({})` es falso: el `&&` del expr no evalúa el segundo operando.
    proc is_red {node} {
        return [expr {$node ne {} && [node_color $node] eq "red"}]
    }

    proc rotate_left {node} {
        set child [node_right $node]
        if {$child eq {}} {
            return $node
        }
        set_node_right $node [node_left $child]
        set_node_left $child $node
        set_node_color $child [node_color $node]
        set_node_color $node red
        return $child
    }

    proc rotate_right {node} {
        set child [node_left $node]
        if {$child eq {}} {
            return $node
        }
        set_node_left $node [node_right $child]
        set_node_right $child $node
        set_node_color $child [node_color $node]
        set_node_color $node red
        return $child
    }

    proc flip_colors {node} {
        set_node_color $node [opposite_color [node_color $node]]
        if {[node_left $node] ne {}} {
            set_node_color [node_left $node] \
                [opposite_color [node_color [node_left $node]]]
        }
        if {[node_right $node] ne {}} {
            set_node_color [node_right $node] \
                [opposite_color [node_color [node_right $node]]]
        }
    }

    # Inserción completa: inserta, repara el camino y pinta la raíz de negro
    # (la suite comprueba la raíz negra tras cada inserción).
    proc llrb_insert {node value} {
        set root [llrb_insert_recursive $node $value]
        set_node_color $root black
        return $root
    }

    proc llrb_insert_recursive {node value} {
        if {$node eq {}} {
            return [Node new $value]
        }
        set key [node_key $node]
        if {$value < $key} {
            set_node_left $node [llrb_insert_recursive [node_left $node] $value]
        } elseif {$value > $key} {
            set_node_right $node [llrb_insert_recursive [node_right $node] $value]
        } else {
            set_node_count $node [expr {[node_count $node] + 1}]
        }
        set root $node
        if {[is_red [node_right $root]] && ![is_red [node_left $root]]} {
            set root [rotate_left $root]
        }
        if {[is_red [node_left $root]] \
                && [is_red [node_left [node_left $root]]]} {
            set root [rotate_right $root]
        }
        if {[is_red [node_left $root]] && [is_red [node_right $root]]} {
            flip_colors $root
        }
        return $root
    }

    proc red_black_tree_sort {sequence} {
        if {![is_present $sequence]} {
            return {}
        }
        set root {}
        foreach value [lindex $sequence 1] {
            set root [llrb_insert $root $value]
        }
        set result {}
        append_in_order $root result
        return [list 1 $result]
    }

    # Emisión in-order: O(n), porque `lappend` es O(1) amortizado y cada clave
    # se escribe `count` veces.
    proc append_in_order {node resultVar} {
        upvar 1 $resultVar result
        if {$node eq {}} {
            return
        }
        append_in_order [node_left $node] result
        set count [node_count $node]
        for {set i 0} {$i < $count} {incr i} {
            lappend result [node_key $node]
        }
        append_in_order [node_right $node] result
    }
}

package provide efficient_sort 1.0
