for $a in distinct-values(//libro/autor)
let $num_libros := count(//libro[autor = $a])
where $num_libros > 1
return 
<resultado>{$a} - Total: {$num_libros} Libros</resultado>