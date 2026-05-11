{% test valid_order_dates(model) %}

SELECT *
FROM {{ model }}
WHERE
    order_date IS NULL
    OR ship_date IS NULL
    OR receipt_date IS NULL
    OR commit_date IS NULL

    OR ship_date < order_date
    OR commit_date < order_date
    OR receipt_date < order_date

    OR receipt_date < ship_date

{% endtest %}