CREATE OR REPLACE FUNCTION foo(nums INTEGER) RETURNS INTEGER AS $$
    DECLARE
        birlar INTEGER;
        onlar INTEGER;
        yuzlar INTEGER;
        minglar INTEGER ;
        result INTEGER  ; 
    BEGIN 
        minglar = nums / 1000 ;
        yuzlar = nums / 100 % 10 ;
        onlar  = nums / 10 % 10 ;
        birlar = nums % 10 ;
        result = birlar* 1000 + onlar * 100 + yuzlar * 10 + minglar;

        RETURN result;
END;
$$ LANGUAGE plpgsql; 
