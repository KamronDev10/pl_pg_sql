CREATE OR REPLACE changingNum(nums INTEGER ) RETURNS INTEGER AS $$ 
    DECLARE
        birlar INTEGER := 0 ; 
        onlar INTEGER:=  0 ; 
        yuzlar INTEGER := 0 ;
        result INTEGER := 0 ;
    BEGIN 
        birlar = nums % 10 ;
        onlar = nums / 10 % 10 ;
        yuzlar = nums/ 100;
        result = birlar + onlar + yuzlar; 

        RETURN result;
END ;
$$ LANGUAGE plpgsql ; 