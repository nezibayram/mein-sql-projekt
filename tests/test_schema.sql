DELIMITER //

CREATE PROCEDURE run_assertions()
BEGIN
    DECLARE v_alice_revenue DECIMAL(10, 2);
    DECLARE v_clara_revenue DECIMAL(10, 2);

    SELECT total_revenue INTO v_alice_revenue
    FROM v_customer_revenue
    WHERE username = 'alice';

    IF v_alice_revenue <> 309.49 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Assertion failed: expected Alice revenue to be 309.49';
    END IF;

    SELECT total_revenue INTO v_clara_revenue
    FROM v_customer_revenue
    WHERE username = 'clara';

    IF v_clara_revenue <> 0.00 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Assertion failed: pending orders must not count as revenue';
    END IF;
END //

DELIMITER ;

CALL run_assertions();
DROP PROCEDURE run_assertions;
