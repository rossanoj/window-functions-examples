select * from venta

/*

Ejercicio 1 - Obtener el promedio de ventas por fecha
              ordenado de mayor a menor

*/


select v.fecha
    ,v.precio * v.cantidad as total_por_venta
    , round(avg(v.precio * v.cantidad) over (partition by v.fecha),2) as promedio_venta_por_fecha
    from venta v
    order by v.fecha, v.precio * v.cantidad desc;

    
/*

Ejercicio 2 - Rankear ventas por periodo y traer la venta mayor de cada periodo

*/

select * from ( 
    select v.fecha
        ,v.idcliente
        ,v.precio * v.cantidad as total_por_venta
        , rank () over (partition by v.fecha order by v.precio * v.cantidad desc) as rank_venta
        from venta v
) rank_ventas where rank_ventas.rank_venta = 1

/*

Ejercicio 3 

Top 3 ventas por periodo (fecha)

*/

select *
from (
	select 
		v.fecha
		,v.precio * v.cantidad as total_por_venta
		, dense_rank() over (partition by v.fecha order by v.precio * v.cantidad desc) as rk_venta
		from venta v
        ) as rk
where rk.rk_venta < 4

select * from cliente

/*

Ejercicio 4 - enumerar clientes por localidad

*/

select *,
    row_number() over (partition by idlocalidad) as rn
    from cliente

/*

 Ejercicio 5
   Se requiere ver un listado con el detalle de las 
    ventas para cada cliente, que contenga la 
    cantidad de días transcurridos entre operación y 
    operación de venta. 
    
*/

select 
    v.idcliente
    ,v.precio * v.cantidad as venta
    ,v.fecha
    ,LEAD(v.fecha) over (partition by v.idcliente order by v.fecha) as fecha_siguiente
    ,LAG(v.fecha) over (partition by v.idcliente order by v.fecha) as fecha_anterior
    ,v.fecha - LEAD(v.fecha) over (partition by v.idcliente order by v.fecha) as dias_diferencia
    from venta v;