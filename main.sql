anonim funcsiyalar 
anonim bu nomsiz funcsiyalar bir martalik amallar uchun 

DO $$ 
    DECLARE 
        celsi NUMERIC := 25 ; 
        fahrenheit NUMERIC := 0 ; 

    BEGIN 
    fahrenheit = celsi * 9/5 + 32 ; 
    RAISE NOTICE 'fahranheit % ' , fahrenheit; 
END $$ ;
-----------------------------------------------------------------------------------------------------------------

funcsiya yaratish : 

CREATE OR REPLACE FUNCTION foo(paramtr1 turi , paramatr2 turi) RETURNS qaytish_turi AS $$

    DECLARE 
        variable 
    BEGIN 
        RETURN natija ; 
END ; 
$$ LANGUAGE plpgsql ; 
------------------------------------------------------------------------------------------------------------------------

presreduralar  yaratish :


CREATE OR REPLACE PROCEDURE foo(param1 tur , param2 tur) AS$$
DECLARE 
    \\ ozgaruvchilar 
    BEGIN 

    END ; 
$$ LANGUAGE plpgsql ; 


CREATE TABLE profiles (
    id SERIAL PRIMARY KEY , 
    first_name VARCHAR , 
    last_name VARCHAR , 
    work_phone VARCHAR 
); 

INSERT INTO profiles (first_name , last_name , work_phone) VALUES ('Kamron' , 'Normengniyev' , '+998959822061');

-----------------------------------------------------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION get_contact(u_id INT ) RETURNS TEXT AS $$
    DECLARE 
        v_profiles profiles%ROWTYPE;
    
    BEGIN 
        SELECT * INTO v_profiles FROM profiles WHERE u_id = id ; 

    RETURN v_profiles.first_name || ' ' || v_profiles.last_name || ' ' || v_profiles.work_phone || '>'; 
END ; 
$$ LANGUAGE plpgsql; 



CREATE OR REPLACE FUNCTION get_firstname(p_id INT) RETURNS VARCHAR AS $$
    DECLARE 
        p_firstname VARCHAR ; 

    BEGIN 
        SELECT first_name INTO p_firstname FROM profiles WHERE id = p_id; 

    RETURN p_firstname;
END ; 
$$ LANGUAGE plpgsql ; 
 ____________________________________________________________________________________________________________________________________________

// Shart operatorlari 

CREATE OR REPLACE FUNCTION foo(age INT) RETURNS VOID  AS $$
    
    BEGIN 
        IF age > 18 THEN 
            RAISE NOTICE 'kirishga ruhsat bor' ;
        ELSIF age < 18 THEN   
            RAISE NOTICE 'kirishga ruhsat yoq';
        ELSE 
            RAISE NOTICE 'kirishga ruhsat keyingi yil boladi '; 
        END IF ; 
    END ; 
$$ LANGUAGE plpgsql; 



// FOR 

CREATE OR REPLACE FUNCTION  cut_down(n INTEGER) RETURNS VOID AS $$
    DECLARE 
        counter INTEGER = n ; 

    BEGIN 
        IF n <= 0 THEN 
            RETURN;
        END IF ;

    LOOP
        RAISE NOTICE '%' , counter;
        counter = counter -1 ;
        IF counter = 0 THEN 
            EXIT ;
            END IF ;
        END LOOP ;
END ; 
$$ LANGUAGE plpgsql; 
