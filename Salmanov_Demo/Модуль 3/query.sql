SELECT 
    o.order_num                              AS 'Номер заказа',
    o.order_dt                               AS 'Дата заказа',
    b.name                                   AS 'Заказчик',
    e.name                                   AS 'Исполнитель',
    
    SUM(od.qty)                              AS 'Количество продукции (шт)',
    
    o.total_sum                              AS 'Стоимость заказа (руб.)',
    
    SUM(
        COALESCE(od.qty * sm.need_qty * m.unit_price, 0)
    )                                        AS 'Стоимость материалов (руб.)',
    
    o.total_sum + 
    SUM(
        COALESCE(od.qty * sm.need_qty * m.unit_price, 0)
    )                                        AS 'Полная стоимость (руб.)'

FROM Orders o

JOIN Customer b 
    ON o.buyer_id = b.id

JOIN Customer e 
    ON o.executor_id = e.id

LEFT JOIN OrderDetails od 
    ON o.order_num = od.order_id

LEFT JOIN Specifications s 
    ON od.prod_code = s.target_product

LEFT JOIN SpecMaterials sm 
    ON s.spec_id = sm.spec_id

LEFT JOIN Materials m 
    ON sm.mat_id = m.mat_code

WHERE o.order_num = 'ORD-0002'

GROUP BY 
    o.order_num, o.order_dt, b.name, e.name, o.total_sum;