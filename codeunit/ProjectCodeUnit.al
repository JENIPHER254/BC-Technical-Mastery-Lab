codeunit 50128 ProjectCodeUnit   
{
  
    trigger OnRun()
    begin
        num1 := 10;
        num2 := 20;

        add(num1, num2);
    end;
    procedure add(a: Integer; b: Integer)
    var
        total: Integer;
    begin
        total := a + b;
        message('The sum of %1 and %2 is %3', a, b, total);
    end;

    var 
        num1: Integer;
        num2: Integer;
}