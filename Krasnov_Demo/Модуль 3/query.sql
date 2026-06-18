SELECT 
    co.order_id                              AS 'Номер заказа',
    co.order_date                            AS 'Дата заказа',
    c.name                                   AS 'Заказчик',
    e.name                                   AS 'Исполнитель',
    
    SUM(oi.quantity)                         AS 'Количество продукции (шт)',
    
    co.total_amount                          AS 'Стоимость заказа (руб.)',
    
    SUM(
        COALESCE(oi.quantity * sm.quantity * m.current_price, 0)
    )                                        AS 'Стоимость материалов (руб.)',
    
    co.total_amount + 
    SUM(
        COALESCE(oi.quantity * sm.quantity * m.current_price, 0)
    )                                        AS 'Полная стоимость (руб.)'

FROM CustomerOrder co

JOIN Customer c 
    ON co.customer_id = c.customer_id

JOIN Customer e 
    ON co.executor_id = e.customer_id

LEFT JOIN OrderItem oi 
    ON co.order_id = oi.order_id

LEFT JOIN Specification s 
    ON oi.product_id = s.product_id

LEFT JOIN SpecificationMaterial sm 
    ON s.specification_id = sm.specification_id

LEFT JOIN Material m 
    ON sm.material_id = m.material_id

WHERE co.order_id = 'ORD-000002'

GROUP BY 
    co.order_id, co.order_date, c.name, e.name, co.total_amount;