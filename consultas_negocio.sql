---------------VENTAS Y UTILIDAD TOTAL POR CATEGORÍA-----------
--ver la columnas, categoria sumar las ventas y la suma de utilidades ok, recuerda los parentesis igual que python para accionar las cosas y luego de eso renombrar
-- recuerda rambien luego de esto renombrar con un AS para que sea un nombre mas bonito o mas practico.
SELECT categoria, SUM(ventas_cop) AS ventas_sumadas, SUM(utilidad_cop) AS utilidad_sumada
  --aqui pues lo que hay en mi mente es selecciona o deseo ver la categoria, sumar ventas cop y la suma de utilidad, recuerda que nunuca se pone espacio siempre (_)
  -- selecciona categoria (,) separamos y luego suma ventas y renombralas como ventas sumadas luego (,) para separar
FROM ventas_limpias --del dataset ventas limpias que creamos en python 
GROUP BY categoria --juntar filas iguales por palabra/categoría para luego agrupar en orden mayor a menor (aqui se agrupan todas las categorias en una sola fila)
ORDER BY ventas_sumadas DESC; --ordena por orden descendente las (ventas sumadas) y recuerda que siempre el DESC lleva (;) al final.
--porque ventas sumadas porque es el dinero vendido, la categoría que más vendió salga de primera arriba.

---------CUANTO VENDEMOS Y CUANTO GANAMOS POR CIUDAD?.---------
 --seleccionamos la ciudad y la llave primaria de los pedidos para saber cuantas ordenes fueron, recuerda que como el id de las ordenes no se puede sumar con SUM
--debido a que no se pueden sumar porque no son numeros debemos contarlas con un COUNT, y luego sumamos el total de ventas y ya sabes lo renombras
SELECT ciudad, COUNT(order_id) AS total_pedidos, SUM(ventas_cop) AS total_ventas --recuerda poner la coma (,) cada vez que hagamos una consulta diferente 
FROM ventas_limpias --seleccionamos el dataset que creamos en python
GROUP BY ciudad --igual que el anterior agrupamos por ciudad para luego ordenar de mayor a menor las ventas totales 
ORDER BY total_ventas DESC; --lo ordenamos con los datos numericos del total de ventas, acuerdate del (;) al final del orden DESC de mayor a menor.

---------CUANTOS CLIENTES SIGUEN ACTIVOS Y CUANTOS YA NO?-----------
--mirar cuantos pedidos pertenecen a los clientes activos y cuantos clientes perdidos 
--seleccionamos la dimension de cliente activo y la suma de los pedidos con count porque no se puede sum porque no son numeros recuerda order_id
SELECT cliente_activo, COUNT(order_id) AS cantidad_clientes
FROM ventas_limpias --del dataset que creamos en python
GROUP BY cliente_activo; --de una vez que muestre los clientes activos para que de una vez aparezcan los inactivos de manera automatica, recuerda que toda consulta cierra con ;

------DONDE PERDIMOS DINERO-----------
--ver donde utilidad quedo < 0, entonces necesitamos el order id del pedido, ubicacion y que producto WHERE, luego ver cuanto entro, cuanto costo y cuanto se perdio
SELECT order_id, ciudad, categoria, ventas_cop, costo_cop, utilidad_cop --el id, donde fue que tipo de articulo fue y mirar las ventas cuanto se gasto y cuanto quedo en utilidad
FROM ventas_limpias --del dataset que ya sabemos
WHERE utilidad_cop <0; --aqui ahorramos tiempo sin agrupar ni ordenar de una vez que me muestre donde fueron las ganancias menores a 0, no olvides (;) al final
