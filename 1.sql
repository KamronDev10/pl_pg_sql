DO $$
    DECLARE 
        a INTEGER := 5;
        b INTEGER := 7; 
        peremetr INTEGER := 0;
        yuza INTEGER := 0;
    BEGIN 
        peremetr = a * b ;
        RAISE NOTICE 'peremetri  %' , peremetr;
        yuza = (a+b) * 2 ;
        REASE NOTICE 'yuzasi %' , yuza;
END $$;  


