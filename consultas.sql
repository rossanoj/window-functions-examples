/* 
    Ejercicio 1
    Obtener el promedio de ventas por fecha
*/


Select 
    v.fecha, v.precio * v.cantidad as total,
    round(avg(v.precio * v.cantidad) over (PARTITION BY v.fecha),2) as promedio
    from venta v

/*
    Ejercicio 2
    -- rank()
    -- over()
    -- partition by fecha
*/

Select 
    v.fecha, v.precio * v.cantidad as total,
    RANK() over (PARTITION BY v.fecha order by v.precio * v.cantidad) as ranking
    from venta v

Select * From (Select 
    v.fecha, v.precio * v.cantidad as total,
    RANK() over (PARTITION BY v.fecha order by v.precio * v.cantidad) as ranking
    from venta v) where ranking = 1;


/*
    Ejercicio 3

    top 3 de ventas por periodo (fecha)


*/

Select * 
From (
    Select 
        v.fecha, 
        v.idcliente, 
        v.precio * v.cantidad as total,
        dense_rank() over (partition by v.fecha order by v.precio * v.cantidad desc) as ranking
    From venta v
) 
Where ranking <= 3;



/*
    Ejercicio 4 - enumerar clientes jpor localidad

    --row_number()
    --over()
    --partition by localidad
    --nombre y apellido
*/

Select *,
    row_number() over (partition by localidad) as rn
    from clientes


/*
    Ejercicio 5 - 
*/