DO $$
    DECLARE 
        L FLOAT := 140 ; 
        metr FLOAT := 0 ;
    BEGIN 
        metr = L / 100 ; 
        RAISE NOTICE 'metr %' , metr;
END $$ ; 
