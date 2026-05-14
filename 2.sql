DO $$
    DECLARE 
        radius FLOAT := 10 ;
        yuza FLOAT := 0;
        uzunlik FLOAT:=0 ;
        PI FLOAT := 3.14; 
    BEGIN 
        uzunlik =  PI * 2 * radius ; 
        yuza = radius * radius * PI; 
        RAISE NOTICE  'aylana uzunligi %' , uzunlik ; 
        RAISE NOTICE 'aylana yuzasi %' , yuza ; 
END $$; 
        