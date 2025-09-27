--CREATE TABLE
CREATE TABLE FRUITS (
  fruit_id integer PRIMARY KEY,
  fruit_name TEXT NOT NULL,
  price numeric(10, 2)
);

CREATE TABLE FRUITS_log(
  log_id SERIAL PRIMARY KEY,
  action_time TIMESTAMP DEFAULT now(),
  action text,
  FRUITS_name TEXT
  );

-- TRIGGER FUNCTION
CREATE OR REPLACE FUNCTION log_fruits_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
Begin
  INSERT INTO FRUITS_log(action,FRUITS_name) VALUES ('INSERT', NEW.fruit_name);
  RETURN NEW;
END;
$$;

CREATE TRIGGER after_insert
AFTER INSERT ON FRUITS
FOR EACH row
EXECUTE FUNCTION log_fruits_insert();

-- STORE PROCEDURE
CREATE PROCEDURE insert_fruits(
fruit_id  integer,
fruit_name TEXT,
price numeric(10, 2)
)

LANGUAGE plpgsql
AS $$
Declare
    var1 text := 'abcd'; 
Begin
    RAISE NOTICE 'FRUITS created %', var1;
    Insert into FRUITS VALUES (fruit_id, fruit_name, price);
END;
$$;


-- FUNCTION
CREATE OR REPLACE FUNCTION convert_to_peso(a numeric(10, 2))
RETURNS numeric (10,2)
LANGUAGE plpgsql
AS $$
Begin
  RETURN a * 58;
END;
$$;

-- CALL
CALL insert_fruits(10, 'apple', 25);
CALL insert_fruits(20, 'Orange', 35);

-- FETCH
Select * FROM FRUITS
select fruit_name, convert_to_peso(price) FROM FRUITS;
select * from FRUITS_log

