DO $$ 
    DECLARE 
        a INTEGER := 2;
        b INTEGER := 5;
        c INTEGER:= 0;
        
    BEGIN 
        RAISE NOTICE 'a % , b % ' , a ,b ;
        c = a;
        a= b ;
        b = c ;
        RAISE NOTICE 'a % , b % ' , a , b ;
END $$ ; 

        
