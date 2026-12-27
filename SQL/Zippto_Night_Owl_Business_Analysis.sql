-- QUESTION 1

SELECT
    COUNT(*) AS total_delivered_orders
FROM delivered_orders;

-- QUESTION 2

WITH refund_summary AS (
    SELECT
        order_id,
        SUM(gmv) AS refund_gmv
    FROM refunds
    GROUP BY order_id
)

SELECT
    d.city,
    ROUND(SUM(d.gmv), 2) AS total_gmv,
    ROUND(SUM(COALESCE(r.refund_gmv, 0)), 2) AS refund_gmv,
    ROUND(
        SUM(d.gmv) + SUM(COALESCE(r.refund_gmv, 0)),
        2
    ) AS net_gmv
FROM delivered_orders d
LEFT JOIN refund_summary r
    ON d.order_id = r.order_id
WHERE d.created_at_ist >= '2026-09-28 00:00:00'
GROUP BY d.city
ORDER BY net_gmv DESC;

-- QUESTION 3

SELECT
    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN order_type = 'Night' THEN 1
            ELSE 0
        END
    ) AS night_orders,

    ROUND(
        SUM(
            CASE
                WHEN order_type = 'Night' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS night_order_percentage

FROM delivered_orders

WHERE created_at_ist >= '2026-09-28 00:00:00';

-- QUESTION 4

SELECT
    order_type,

    COUNT(*) AS total_orders,

    ROUND(AVG(gmv), 2) AS average_order_value

FROM delivered_orders

WHERE created_at_ist >= '2026-09-28 00:00:00'

GROUP BY order_type;

-- QUESTION 5

SELECT
    order_type,

    COUNT(*) AS total_orders,

    SUM(
        CASE
            WHEN delivered_minutes <= promised_minutes
            THEN 1
            ELSE 0
        END
    ) AS on_time_orders,

    ROUND(
        SUM(
            CASE
                WHEN delivered_minutes <= promised_minutes
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS on_time_percentage

FROM delivered_orders

WHERE created_at_ist >= '2026-09-28 00:00:00'

GROUP BY order_type;

-- QUESTION 6

WITH RECURSIVE dates AS (

    SELECT DATE('2026-09-28') AS night_date

    UNION ALL

    SELECT DATE_ADD(night_date, INTERVAL 1 DAY)
    FROM dates
    WHERE night_date < (
        SELECT MAX(DATE(created_at_ist))
        FROM delivered_orders
    )

),

store_night_costs AS (

    SELECT
        SUM(2300) AS total_night_store_cost

    FROM stores s
    CROSS JOIN dates d

    WHERE s.night_enabled = 1

),

order_contribution AS (

    SELECT
        d.order_type,

        (
            0.22 * (d.gmv - d.discount)
            + d.delivery_fee
            - COALESCE(c.rider_cost_per_order, 0)
            - 7
        ) AS contribution_before_store_cost

    FROM delivered_orders d

    LEFT JOIN rider_hourly_cost c
        ON d.order_hour = c.hour

    WHERE d.created_at_ist >= '2026-09-28 00:00:00'

),

summary AS (

    SELECT
        order_type,
        COUNT(*) AS total_orders,
        SUM(contribution_before_store_cost) AS total_contribution

    FROM order_contribution

    GROUP BY order_type

)

SELECT
    s.order_type,

    s.total_orders,

    ROUND(
        CASE
            WHEN s.order_type = 'Night'
            THEN (
                s.total_contribution
                - COALESCE(n.total_night_store_cost, 0)
            ) / s.total_orders

            ELSE s.total_contribution / s.total_orders
        END,
        2
    ) AS contribution_margin_per_order

FROM summary s

CROSS JOIN store_night_costs n;

-- QUESTION 7

WITH RECURSIVE dates AS (

    SELECT DATE('2026-09-28') AS night_date

    UNION ALL

    SELECT DATE_ADD(night_date, INTERVAL 1 DAY)
    FROM dates
    WHERE night_date < (
        SELECT MAX(DATE(created_at_ist))
        FROM delivered_orders
    )

),

city_store_cost AS (

    SELECT
        s.city,
        SUM(2300) AS total_store_cost

    FROM stores s
    CROSS JOIN dates d

    WHERE s.night_enabled = 1

    GROUP BY s.city

),

city_night_margin AS (

    SELECT
        d.city,

        COUNT(*) AS night_orders,

        SUM(
            0.22 * (d.gmv - d.discount)
            + d.delivery_fee
            - COALESCE(c.rider_cost_per_order, 0)
            - 7
        ) AS contribution_before_store_cost

    FROM delivered_orders d

    LEFT JOIN rider_hourly_cost c
        ON d.order_hour = c.hour

    WHERE d.order_type = 'Night'
      AND d.created_at_ist >= '2026-09-28 00:00:00'

    GROUP BY d.city

)

SELECT
    n.city,

    n.night_orders,

    ROUND(
        (
            n.contribution_before_store_cost
            - COALESCE(s.total_store_cost, 0)
        ) / n.night_orders,
        2
    ) AS contribution_margin_per_night_order

FROM city_night_margin n

LEFT JOIN city_store_cost s
    ON n.city = s.city

ORDER BY contribution_margin_per_night_order ASC;

-- QUESTION 8

WITH customer_night_orders AS (

    SELECT
        customer_id,
        COUNT(*) AS night_orders

    FROM delivered_orders

    WHERE order_type = 'Night'
      AND created_at_ist >= '2026-09-28 00:00:00'

    GROUP BY customer_id

)

SELECT

    COUNT(*) AS total_night_customers,

    SUM(
        CASE
            WHEN night_orders >= 2 THEN 1
            ELSE 0
        END
    ) AS repeat_customers,

    ROUND(
        SUM(
            CASE
                WHEN night_orders >= 2 THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS night_repeat_rate

FROM customer_night_orders;

-- QUESTION 9

WITH refund_summary AS (

    SELECT
        order_id,
        SUM(gmv) AS refund_gmv

    FROM refunds

    GROUP BY order_id

)

SELECT

    d.order_type,

    ROUND(SUM(d.gmv), 2) AS total_gmv,

    ROUND(
        ABS(SUM(COALESCE(r.refund_gmv, 0))),
        2
    ) AS refunded_gmv,

    ROUND(
        ABS(SUM(COALESCE(r.refund_gmv, 0)))
        * 100.0 / NULLIF(SUM(d.gmv), 0),
        2
    ) AS refund_rate_percentage

FROM delivered_orders d

LEFT JOIN refund_summary r
    ON d.order_id = r.order_id

WHERE d.created_at_ist >= '2026-09-28 00:00:00'

GROUP BY d.order_type;

-- QUESTION 10

SELECT
    SUM(duplicate_count - 1) AS exact_duplicate_rows
FROM (

    SELECT
        COUNT(*) AS duplicate_count

    FROM raw_orders

    GROUP BY
        order_id,
        customer_id,
        store_id,
        rider_id,
        city,
        created_at,
        source_system,
        status,
        gmv,
        discount,
        delivery_fee,
        promo_code,
        promised_minutes,
        delivered_minutes,
        is_test

    HAVING COUNT(*) > 1

) AS duplicates;

-- QUESTION 11

SELECT

    COUNT(*) AS total_raw_orders,

    SUM(
        CASE
            WHEN source_system = 'legacy_pos'
            THEN 1
            ELSE 0
        END
    ) AS utc_timestamp_rows

FROM raw_orders;

-- QUESTION 12

WITH experiment_results AS (

    SELECT

        e.experiment_group,

        COUNT(DISTINCT e.customer_id) AS assigned_users,

        COUNT(d.order_id) AS night_orders

    FROM experiment_assignment e

    LEFT JOIN delivered_orders d

        ON e.customer_id = d.customer_id

        AND d.order_type = 'Night'

        AND d.created_at_ist >= '2026-09-28 00:00:00'

    GROUP BY e.experiment_group

),

rates AS (

    SELECT

        experiment_group,

        assigned_users,

        night_orders,

        ROUND(
            night_orders * 1.0 / NULLIF(assigned_users, 0),
            4
        ) AS night_orders_per_user

    FROM experiment_results

)

SELECT

    experiment_group,

    assigned_users,

    night_orders,

    night_orders_per_user,

    ROUND(

        (

            MAX(
                CASE
                    WHEN experiment_group = 'free_delivery'
                    THEN night_orders_per_user
                END
            )

            /

            NULLIF(
                MAX(
                    CASE
                        WHEN experiment_group = 'control'
                        THEN night_orders_per_user
                    END
                ),
                0
            )

            - 1

        ) * 100,

        2

    ) AS free_delivery_lift_percentage

FROM rates

GROUP BY
    experiment_group,
    assigned_users,
    night_orders,
    night_orders_per_user;