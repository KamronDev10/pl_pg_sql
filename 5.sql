DO $$ 
    DECLARE
        son INTEGER := 12 ; 
        birlar INTEGER := 0 ;
        onlar INTEGER := 0 ; 
        result INTEGER := 0 ;
    BEGIN 
        birlar  := son % 10 ;
        onlar  := son / 10 ; 
        result  := birlar + onlar; 
        RAISE NOTICE 'result % ' , result; 

END $$ ; 