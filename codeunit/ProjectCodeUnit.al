codeunit 50128 ProjectCodeUnit
{


    procedure add(a: Integer; b: Integer)
    var
        total: Integer;
    begin
        total := a + b;
        message('The sum of %1 and %2 is %3', a, b, total);
    end;

    procedure calculateAnnualSalary(monthlySalary: Decimal): Decimal
    begin
        annualSalary := (monthlySalary * 12);
        exit(annualSalary);
    end;

    Procedure checkEmployeeElegibilityForPromotion(PerformanceScore: Integer; YearsOfService: Integer): Boolean
    var
        isEligible: Boolean;
    begin
        // check if the emloyee's performance score is greater than or equal to 85 and the employee has been with the company for more than 2 years
        if (PerformanceScore >= 85) and (YearsOfService > 2) then begin
            isEligible := true;
            message('The employee is eligible for promotion.');
        end else begin
            isEligible := false;
            message('The employee is not eligible for promotion.');
        end;

        exit(isEligible);

    end;



    var
        annualSalary: Decimal;
}